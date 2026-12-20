---- MODULE Contract ----
\* sync: 9aab2bce5865ce135f2d10c534c1ebb0ffefcb79
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9aab2bc
\* anchor accepted: verification/model.k:5@9aab2bc
\* anchor post: verification/model.k:5@9aab2bc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6}
Observed == {3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9aab2bc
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
