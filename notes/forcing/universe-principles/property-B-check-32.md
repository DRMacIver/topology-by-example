# Referee report on `property-B-14.md` (1.1, 1.2, 3.1) and on the requirement added in `property-B-proof-side-12.md`, 8.2/8.3

23 December 2026. Read: file 14 in full; file 12, sections 1, 2, 4, 8.1-8.3; file 13, sections 0-4; file 4 of the proof side, section 2; check 24, section 2; check 29, sections 1-3. No build, no literature search. What is written out here is mine and has had no second reader.

## 0. Errors first
1. **File 12, 8.2, added requirement: one exclusion is missing.** "Each of these nodes excludes at most one piece of a level" is not enough. A node t_k excludes up to TWO pieces at the stage c_n (section 3). With both excluded, 8.3 stands.
2. **File 14, 1.2 does not give "not T5".** It gives a discrete set of size c. Item 0.4 of the file ("the same for every scheme") needs in addition that R is separable, which 1.1 (a) gets from (P), and (P) is not a hypothesis of 1.2.
3. *Wording:* item 0.5 must say that T forces "K is T5" **over V[U]**, as 3.1 does. I do not see that the statement over V suffices: Q may add new pairs of separated sets.

| Item | Verdict |
|---|---|
| 1.1 (a), separability | CORRECT |
| 1.1 (b), discrete set of size c | CORRECT |
| 1.1 (c), and Theorem 1.1 | CORRECT |
| 1.2, as displayed | CORRECT (words added in 2) |
| 0.4, "a T5 example needs another tree or labels" | AFTER REPAIR: for separable R |
| 3.1 | CORRECT |
| 0.5 | AFTER REPAIR (item 3 above) |
| 3.0, and "only this case is left" after 3.1 | CORRECT |
| File 12, added requirement, and 8.3 | AFTER REPAIR (section 3) |
| 2.1, 2.2, 3.2 | leads and stops; not refereed |

## 1. Theorem 1.1
**(a)** *Beginning.* The first c with Lim n c infinite is the omega-th member of Lim. The earlier R_{c'} are finite resolutions with countable fibres, so countable compacta, so metrizable; R_c is their countable inverse limit. Take a countable dense set of R_c and one extension of each point to a thread.
*Step c -> c+.* The sets (O,V) at the points (x,m) are a base of R_{c+}. (P) at (x,m), with any u and N = 1, fails for finitely many c'' only, and Lim n c is infinite, so there is c'' < c and t with A(c'',t) in the neighbourhood. A(c'',t) is not empty (each value occurs) and none of its points is over x, as t is not x(c''). So {y in O \ {x} : f_x(y) in V} is a nonempty open subset of R_c. It contains some s|c, s in S, and the whole fibre over s|c lies in the neighbourhood. *Limits, including omega1:* a basic open set comes from an earlier stage. (P) at every point of every stage is part of the construction of file 13 (3.2, 3.3, limits in section 3; check 29, 1.3). Nothing is circular: density uses (P), and (P) does not use density.
**(b)** *Threads.* As a set R_{c+} is R_c x M_c, and at limits of Lim one takes the full inverse limit. So by induction every function x on Lim n i with x(c) in M_c is a point of R_i. No compatibility of the nodes x(c) with each other is asked for. So Z has size c.
*Labels.* If x, y in Z are different, the first difference is at some D_n, as they agree (value *) elsewhere, and y(D_n) is a node of L_{D_n}. The label of a node is the node itself, and it is a restriction of q_1 or q_2. (F1) for x in R_i and the nodes q_1, q_2 of L_i gives one e. The points y with D(x,y) <= e lie in finitely many sets {(x|D_n, t)}, pulled back; each is a point of R_{D_n+}, so these sets are closed. For the rest f_x(y) is q_1 or q_2, both isolated in M_i, so V = M_i \ {q_1,q_2} is a neighbourhood of oo. The neighbourhood of (x,oo) contains (y,oo) only if f_x(y) is in V. Right. Open sets of R_{i+} pull back to R.
**(c)** The complement of cl D \ D is open, D is closed and discrete in it, and it is separable and normal. Jones's lemma gives 2^c <= c. Right, in ZFC.
*Test.* No conflict with file 13: there only countable tightness is claimed, and a ct compactum may have large discrete sets.

## 2. Proposition 1.2
*First case:* {s_c} is uncountable, so dense above some u, and for club many i each member of L_i above u has some s_c cofinally below it. *Second case:* for all but countably many c the nodes s_c, s'_c differ, and they do so below c, since c is a limit. This is what 4.3 of file 12 uses; its proof gives the pair (q_1,q_2) for a club of i, both for (a) and for (b).
*The set Z:* choose at the places different from all D_n one fixed value each (in 1.1 it is *). Then D(x,y) = D_n and the label is s_{D_n} or s'_{D_n}. "f_x converges to r(t) along the labels below t" has to be read as: for each neighbourhood V' of r(t) there is e with f_x(y) in V' when the label of y is below t and D(x,y) > e. Take the value m* at i different from r(q_1), r(q_2), and V with closure not containing them. As in 1.1 (b) the points over (x,m*) are discrete. CORRECT.
*For "not T5"* one needs a separable subspace containing such a set. This holds if R is separable; for the K = d u R' of check 24 it holds if the discrete set is in R'. Nonseparable T5 compacta may have discrete subsets of size c, so the addition is needed.

## 3. The requirement added in file 12, 8.2
Fix a limit i, x in K_i, stages c_n increasing to i, and k <= n; write t_k for t^i_k. The requirement for t_k sends the points with label s < t_k, level(s) above a bound, to r_i(e_i(s)). Let A be a compact open piece of points which leave x at the stage c_n, on which f_x is to have values in a given [w]. Two things can go wrong.
* *The label of A is below t_k.* The label map of the stage is one-to-one, so this is at most one piece. This is the exclusion in the text.
* **Not in the text:** *points with labels s < t_k of level < c_n accumulate at a point of A.* Such points, leaving x at stages cofinal in c_n (a limit), converge to (x|c_n, r_{c_n}(t_k|c_n)), because e_{c_n}(s) = t_k|c_n for s < t_k of level above some a < c_n. If A is the piece containing the value r_{c_n}(t_k|c_n), then A is a neighbourhood of a point at which the requirement for t_k is active, and f_x on A is not free. Since r_{c_n} and l_{c_n} are different functions, this is in general another piece than the first.
*Repair (PROVED HERE).* Choose at the stage c_n a piece which is neither of the two, for each k <= n. There are infinitely many pieces at each stage and at most 2(n+1) are excluded.
*It suffices.* Let k <= n. The points with labels s < t_k are of three kinds: level(s) = c_n: they are in an excluded piece; level(s) > c_n: they agree with x beyond c_n, and the closed set of all such points misses A; level(s) < c_n: those of level above a accumulate, among the points leaving x at c_n, only at the excluded value, and the others leave x at stages <= a, a closed set which misses A. So A has a clopen neighbourhood which misses the whole set of the requirement for t_k. For k > n the bound of t_k is above c_n, so only the second kind occurs. The pieces A at different c_n are disjoint and converge to x. At a successor stage c_n the points below the limit node p with one common value q play the part of the second item; at the stage just before, at most one compact piece has a label below t_k, and it does not accumulate at x. So again two exclusions suffice, or one simply takes all c_n to be limits when i is a limit of limits.
If the words "up to small neighbourhoods" were meant to handle this, they contradict the next sentence of the text ("a whole set of points which left ... and has values in [w]"), which 8.3 uses.
*File 13, 3.2, has no such gap:* there the value t and the limit value along the labels below t coincide, so one node excludes one set A(c'',t), as is said there.
**8.3 with the repair.** The induction "cl Z_c contains in K_j everything above x_c" is about every point z of K_j above x_c, not only about the path; the requirement is imposed on all f_x, so this is fine. Successor c+1: the points over (x_c,m) are near points which left at the stage c, and these are above x_c. Limit j: a neighbourhood of (z,m) contains whole pieces of points which left z at stages in (c,j), so above x_c, with values in each [w] near m. The projections of a compact set determine it at limits. CORRECT.

## 4. Proposition 3.1
* *J in V1[h].* T is countably distributive, so V1[h] has no new countable sets of members of V1, and CH holds there. So 2^{aleph1} > c there, and "X => J" is a ZFC implication, applicable in V1[h].
* *What K is there.* The compactum of the algebra C(K) may have new points. d stays dense: a nonzero function of the algebra is not zero at some d_n. The hypothesis is about this compactum, as in (B_T) of file 4. So it is separable and T5, and ct by J.
* *Failure of (H).* The set {y_v : v < a} is in V1. That b_a' and its closure are disjoint is witnessed in V1 by one function of the algebra, so it holds for the new compactum. So (y_v) is an uncountable free sequence there, and a compactum with one is not ct. Contradiction. It is not needed that the points y_v are old, though they are.
* *K ct in V1:* an uncountable free sequence of V1 with its separating functions would remain one in V1[h]. The poset needs a base of size aleph1: K is separable, so its weight is at most c = aleph1. Right.
* *What is left:* if (H) fails, the same free sequence is an uncountable discrete set in V1[h]. So "T forces an uncountable discrete subset" is indeed the remaining case; the stated form with y_t, O_t follows as in file 12, 2.1, and the clause on incomparable pairs says that V1 has no uncountable discrete subset. CORRECT.

## 5. Consequences
1.1 stands, so R of file 13 cannot refute B, in any version. The refutation of SA from CH and a Souslin tree does not depend on file 12, 8.3. No value of B changes. "CH and a Souslin tree refute B" stays undecided, with the times given in the file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
