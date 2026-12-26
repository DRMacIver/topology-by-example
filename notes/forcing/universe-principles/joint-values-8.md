# Joint values, eighth parcel: F together with Tr, N, K, A

23 December 2026. No second reader. Labels as in `BRIEF.md`. Entries: `values-joint-8.yaml`. Stopped early at the coordinator's request.

## 0. Limits first
1. All four implications F => ~Tr, F => ~N, F => ~K, F => ~A are **refuted on paper**, in one universe U. The strength is uneven: Tr and N are firm, A rests on a proof of mine (section 3), K on a published statement whose proof I did not read.
2. U needs a supercompact cardinal. Lean has the ground model (`exists_ctm_properTreeAxiom`, with a coherent tree W and c = 2^aleph1 = aleph2). The last step, forcing with W, and the four values in it are not in Lean.
3. Tr with F needs no large cardinal (section 2). For N with F there is a lead without one (section 4).

## 1. How F arises
F comes from diamond for stationary systems, from SE, from F+ (at least aleph2 Cohen or random reals over any model, and the definable iterations of `normality.md`, Theorem A), and after **forcing with any Souslin tree** (Larson and Tall, Fund. Math. 210 (2010), Lemma 14, statement and proof READ; `normality.md`, Theorem C). Diamond refutes Tr, N and A. Cohen or random reals over any model give LS in the recorded models, and this refutes N, K, A. A Souslin tree as last step puts no condition on the ground model, so it is the way used here.

**The universe U.** Let V satisfy the proper forcing axiom for posets keeping a coherent Souslin tree S, with c = 2^aleph1 = aleph2, and let g be generic for S. U = V[g], a model of "PFA(S)[S]".
Values: F by the lemma. Hp and ~UC by `normality-2.md`, Theorem 1 and Theorem 4 (v). E and t = aleph1 as in `axioms.md` 4.1. S adds no reals and is ccc, and V has t = c = aleph2, so b, s, cov(M) stay above aleph1 and 2^aleph1 = c = aleph2.

## 2. Tr
PW => OC is LEAN, so V satisfies OCA. Forcing with S keeps OCA (Farah, Lemma 1, as read and used in `axioms.md` 4.1). OC => Tr is LEAN. So **F and Tr hold in U**.
*Without a large cardinal:* the universes `axioms-oca-cell1-plain-tree` and `axioms-oca-cell1-plain-souslin` (`axioms.md` 4.1, checked) are obtained over L by forcing with a Souslin tree last, and have OCA and Tr. By the same lemma they have F, and Hp.

## 3. N, A, K in U
**N.** PUBLISHED: Dow and Tall, arXiv 1607.04368, Theorem 2.1 (statement and derivation READ), from their Theorem 1.1: in PFA(S)[S] each sequentially compact noncompact regular space has an uncountable free sequence.

**A.** Todorcevic's theorem is quoted there as Lemma 2.3; Tall, arXiv 1607.04370, p. 8, reports a fixable gap in its proof. I therefore argue from the proof of Theorem 1.1, which is Proposition 3.18 of Dow and Tall, arXiv 1607.04756 (section 3 READ to 3.18; the properness proof, 3.19-3.21, not read).
*Claim (PROVED HERE, relative to that section).* In U, if Y is a sequentially compact, noncompact subspace of a regular space K, then some uncountable sequence in Y is free **in K**.
*Proof.* In their construction choose the neighbourhoods U(x,n), x in Y, as traces of open sets O(x,n) of K with cl_K O(x,n+1) contained in O(x,n). Their requirements concern traces only, and in the separable case names for the O(x,n) are decided by the same dense sets. They get x_c (c in C, C uncountable) such that for each limit point c there is b < c with x_a in O(x_c,1) for b < a <= c, and x_a not in O(x_c,0) for a > c.
So cl_K{x_a : b < a <= c} lies in O(x_c,0), which is open and misses the later points; hence it is disjoint from cl_K{x_a : a > c}. By induction on c the closures in K of {x_a : a <= c} and {x_a : a > c} are disjoint: at a limit combine this with the case b; at a successor add the one point x_c. QED
*A follows.* Let K be a countably tight compactum in U. It has no uncountable free sequence, and it is sequentially compact (1607.04368, proof of 2.9, citing Dow; also `property-B-proof-side.md`, 3.1, from SA in V). Let Y be sequentially closed in K. Then Y is sequentially compact, so compact by the claim, so closed. Hence K is sequential.

**K.** Let K be a hereditarily separable compactum. It is countably tight, so sequential by A. If it is not hereditarily Lindelof it has a right-separated subspace of type omega1, which is locally countable. In PFA(S)[S] locally countable subspaces of size aleph1 of compact sequential spaces are sigma-discrete (Fischer, Tall and Todorcevic, Topology Appl. 195 (2015); PUBLISHED, statement read in 1607.04368, section 2, and 1607.04370, p. 8; proof NOT READ). So there is an uncountable discrete subspace, a contradiction. A hereditarily Lindelof compactum is perfectly normal.

## 4. Leads, not entered
* N and F without a large cardinal: Dow and Tall, 1607.04756, Theorem 4.9, end an iteration over CH and diamond(S^2_1) by forcing with a coherent Souslin tree, and get their principle GA. I read the construction in part, and did not check that it gives N for all spaces.
* `tr-random-cell6-*` (random reals last, so F+ by `normality.md`, Theorem A(1)) and the ten entries of `values-Tr.yaml` (a tree last) should have F with Tr. I had not checked their constructions when I stopped.
* The other combinations of the thirteen exact properties with F and Tr, N, K or A were not looked at.

## 5. Log (`date`, UTC)
| Work | Before | After |
|---|---|---|
| records, models with F, choice of the last step | 06:28:10 | 06:31:43 |
| literature (five papers) and sections 2, 3 | 06:31:43 | 06:35:55 |
| writing | not timed separately | 06:37:18 |

The approaches were not timed one by one. As each question has an answer, no 30 minutes a side were spent. No proof side was tried. No build, no git changes.
*What to read first:* the claim in section 3, against section 3 of arXiv 1607.04756, above all the separable case.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
