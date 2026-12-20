---- MODULE Contract ----
\* sync: e97bde80cdb7739382bfa64fc599fb23243f076a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e97bde8
\* anchor accepted: verification/model.k:5@e97bde8
\* anchor post: verification/model.k:5@e97bde8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,7}
Observed == {3,5,7}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e97bde8
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
