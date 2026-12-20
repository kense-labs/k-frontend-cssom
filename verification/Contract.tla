---- MODULE Contract ----
\* sync: a8109bb43c9d56853f1c1e1f64c51a5fbec8e9c2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a8109bb
\* anchor accepted: verification/model.k:5@a8109bb
\* anchor post: verification/model.k:5@a8109bb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,15,18}
Observed == {3,15,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a8109bb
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
