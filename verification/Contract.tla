---- MODULE Contract ----
\* sync: fe7c0da14a359d031e4599d565927d08353cff17
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@fe7c0da
\* anchor accepted: verification/model.k:5@fe7c0da
\* anchor post: verification/model.k:5@fe7c0da
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,7}
Observed == {3,5,7}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@fe7c0da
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
