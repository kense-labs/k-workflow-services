---- MODULE Contract ----
\* sync: 9cc488fc4a6bb0e507440edf6f38083b353f9453
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9cc488f
\* anchor accepted: verification/model.k:5@9cc488f
\* anchor post: verification/model.k:5@9cc488f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {17,18}
Observed == {17,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9cc488f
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
