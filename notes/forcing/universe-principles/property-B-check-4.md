# Report on `property-B-proof-side-3.md`, and on R1 to R5 of `property-B-check-3.md`

Object: `property-B-proof-side-3.md` ("file 3"), claims 1.3, 1.4, 1.5, 2.2, 2.3, 3.1; and, as second reader, R1, R2, R4, R5 of `property-B-check-3.md` ("check 3"), sections 3.1-3.5. Files 1 and 2 are `property-B-proof-side.md` and `-2.md`. Library paths are under `lean/TopologyByExample/`, and from section 3 on mostly under its folder `Forcing/`. "pic" is the aleph_2-properness isomorphism condition.

## 1. Verdicts, errors first

| Item | Verdict |
|---|---|
| 1.4 (iv), big families (cells 3, 4) | **the limit object is not a condition as written.** CORRECT AFTER REPAIR (2.1) |
| 1.4 (ii), Miller's partition posets (cells 11, 12) | **the argument for the limit tree is wrong as written.** CORRECT AFTER REPAIR (2.2) |
| 1.1: (G) gives proper, and no dominating real | CORRECT |
| 1.3 (a), (b), (c), conclusion | CORRECT |
| 1.4 (i); (ii) for Miller and Sacks forcing; (iii); (v) | CORRECT |
| 1.4 (vi) | nothing is claimed there, rightly |
| 1.5 (a)-(d) | CORRECT; two details to state (3.4) |
| 2.2, 2.3 (a)-(d) | CORRECT |
| 3.1 | cells 7, 8, 9, 10, 11P, 12P: CORRECT. Cells 3, 4, 11, 12: CORRECT AFTER the two repairs. All relative to the pic iteration theorem and Shapirovskii's theorem; Eisworth 2006 is not needed |
| 2.1, 2.5, 4, 5 | remarks and stops, not used in 3.1; not certified |
| R1, R2, R4, R5 with check 3, 3.1-3.5 | CORRECT |

No counterexample to a stated result was found. The two repairs are mine and have no second reader.

## 2. The two errors and their repairs

### 2.1 Big families, 1.4 (iv), third step
*The error.* The final condition is given the family of all blocks F_m, because "for each node s and each later z in F_m, s was in Sigma at move m". This is false for s and z of the same block. Let s = s' u y be a node added at move m, with y in z_0 in F_m, and let z in F_m lie entirely above y. Then s was not in Sigma at move m, and no x in z need give a node s u x. So the step property of a condition can fail.
Such pairs cannot be avoided by choosing F_m well. Let m >= 3, let no member of F_m be a singleton, and let z_0 in F_m have the least maximum p. Colour the numbers below p, the number p, and the numbers above p with three colours. The member of F_m on which this is constant does not lie below p, by the choice of z_0, and is not {p}; so it lies above z_0.

*The repair.* Keep the construction. Take the F_m strictly increasing (max of the block m below the min of the block m+1), and give the final condition the family

  Z* = { z_a u z_b : z_a in F_m, z_b in F_m', m < m' }.

*Z\* is big.* Let c be a colouring with k colours and b a bound. Take k+1 blocks above b with index at least k. Each has a member on which c is constant; two of these have the same colour, and their union is in Z*.
*Step property.* Let s be a node and z = z_a u z_b in Z* above s. If s is not the stem, its last elements are in a block l. As z_a is above s, m >= l, so m' > l, and s is in Sigma at move m'. So y_s in z_b exists, is nonempty, and s u y_s is a node. For the stem the same holds.
*Z\* refines the earlier families.* Each member of a good set's block contains a member of the current Z', and "refines" means that members contain members; tails are taken above each block. So the final family is below a tail of the family of every q_{s,y} used.

*Details the text must also state.*
1. All comparisons of families are for tails. A member of Z' in a block of index at least j contains a member of Z^j. If q <= (Z',S) has stem s u y, then q with a tail of its family is below (Z^j,S), so q_{s,y} was defined when (s,y) was treated.
2. After a move each node s of Sigma has its own tree S^s (the tree of the condition with stem s). The next move works in S^s for each s. The nodes added at a move are the s u y_s only.
3. *k_n in B_n infinitely often.* Two nodes of one block can be initial segments of each other, so "the branch passes through the cone" needs an argument. Let r <= q* have family Z_r and tree S_r, with stem t. Extending r we may suppose that t = s u y_s was added at a move n as large as we like. The part of t in block n is y_s, and s is the rest, so the move and s are determined by t, and q_{s,y_s} does not depend on the member of F_n. Put
 r' = (the part of Z_r above block n, {w in S_r : w = t, or w \ t lies above block n}).
 The step property for r' follows from that of r, since for z above block n the set w u x again lies in the tree. Every node of r' other than t was added at a later move in the tree of t, so r' <= q_{s,y_s}, and r' forces k_n in B_n. As n was arbitrarily large, q* forces that this happens for infinitely many n.

The first two steps of 1.4 (iv) are right. In the second step: if for every colour i the family Z_i were not big, a bad colouring c_i for each i, combined with c, would be a finite colouring bad for Z' above some bound.

### 2.2 Miller's partition posets, 1.4 (ii)
*The error.* The text shows that replacing one cone by a stronger condition keeps every piece nowhere dense. This does not pass to the limit: a closed piece K which is nowhere dense in every [T_n] can contain a nonempty open part of the intersection of the [T_n], for example if the successive choices shrink towards K inside one cone.

*The repair: kept branches.* Let every condition R have a chosen branch x_R (the leftmost one) and let K(x_R) be the piece which contains it. The splitting nodes of R on x_R give infinitely many cones R_0, R_1, ... of R which leave x_R at different nodes.
* x_R is kept for ever.
* Each cone R_i is treated at a move n of its own. K(x_R) is closed and nowhere dense in [R_i], so there is a cone of R_i which misses K(x_R); inside it take a condition R_i' which decides k_n. Player II answers with this one value. Then R_i is replaced by R_i', and the procedure goes on with R_i' and its own branch.

A bookkeeping treats all the cones which arise. Let T* be the set of the initial segments of all kept branches.
*T\* is a condition.* Let t be in T*; it lies on some kept x_R. Infinitely many of the R_i' lie above t, each contains a kept branch, and these branches are not in K(x_R). So T* is perfect, and no cone [T*]_t is contained in one piece: it contains x_R, and points outside K(x_R). If a piece K had interior in [T*], some cone [T*]_t would be contained in K, because K is closed. So all pieces are nowhere dense.
*The value.* A branch of T* which is not a kept branch leaves x_R, enters some R_i', leaves its kept branch, and so on; so it goes through infinitely many treated cones, at different moves. The generic branch is in no piece, hence it is no kept branch (these are in the ground model). A condition r <= T* and a bound m have an extension inside a cone treated at a move n > m, which forces k_n in B_n. So T* forces k_n in B_n infinitely often. QED

The library's fusion is of this kind: `Forcing/PartitionForcing/Fusion.lean` (rays, with steps "keep" and "leave").
The poset meant in file 3 is the one for a single partition (`thinPoset`, `PartitionForcing/Poset.lean`), of size at most c = aleph1 at its stage. The row `realised_noPartition_noTree` is realised in the library with a promise poset. So for cell 12 cite the one step lemmas and not only that row: `givesBounding_of_finitelyDecisive` (`PartitionForcing/Different/Wide.lean`) and `rowPreserving_of_finitelyDecisive` (`PartitionPromise/Rows.lean`).

## 3. Reconstruction of file 3

### 3.1 The game (1.1)
*Proper.* A winning strategy s is in N. Player I plays at move n the name of the sequence (a_0,...,a_{n-1}). Each position is in N, so each answer is a finite set in N, hence a subset of N. A final q <= p forces the value of each a_j into N.
*No dominating real.* h(n) = max B_n + 1 is computed from a run in V in which I plays g(n); q forces g(n) < h(n) infinitely often. This also shows why (G) cannot hold for the rows with b > aleph1.

### 3.2 Theorem 1.3
(a) The names a_0,...,a_{n-1} and C_0,...,C_{n-1} are finitely many, so they are in N together, although the enumerations are not. Replacing C_j by the empty set below the Boolean value of "C_j meets W" is done in N. For x in W the number l exists because x is in no C_j and the C_j are closed. The function x -> (k(x),B(x),K(x)) is in N since the position and s are. U is open, contains W, and is in N, so x_v is in U by (+)_N.
*The point x'.* There is x in W with x_v in [x|K(x)]. Put t = x|K(x), a finite sequence, so t is in N. N satisfies "there is x' in W with x'|K(x') = t". So x' in W n N exists, and x_v is in [t]. This uses only the finite sequence t and not x_v. The move k(x') is in N, so the next position is in N.
If B(x) contains ordinals which code no pair, put K = 0 for them. For n > j with k(x'_n) in B(x'_n): a_j has a value in the finite set of first coordinates, which is contained in N; and the true l is at most K(x'_n), so x_v is in a neighbourhood which misses C_j. Infinitely many n suffice, for each j. No property of A is used.
(b) Without new reals the closed sets of N[G] are coded in V n N[G] = N[G] n V = N for N-generic conditions, so (+)_{N[G]} is (+)_N.
(c) *Successor:* the hypothesis is applied to N[G_x]. *Limit:* choose x_n cofinal in N n x and build q|x_n which is N-generic and forces (+) for N[G_{x_n}], together with names p_n for conditions in N[G_{x_n}]. For the n-th name C of a closed set missing W, U = {x : some r <= p_n in the tail forces a basic neighbourhood of x to miss C} is open, in N[G_{x_n}], and contains W. So x_v is in U and r can be found in N[G_{x_n}] by elementarity for a basic set. The induction needs the usual strong form (q|x given, extended to q|y).
*Conclusion.* Let X have size aleph1 in the last model. It is in some V_g with CH, by the aleph2-c.c. Choose A as in 1.2: under CH there are aleph1 closed sets C with C n X uncountable, and A is chosen by recursion so that A is uncountable and each C contains some x_v, v not in A. Suppose that {x_v : v in A} is a relative F_sigma set in X, the union of closed C_k, in a later model. Take N with everything in it and v in A, v >= N n omega1. *(+)_N holds:* if C in N misses W, then C n X is countable, so it is contained in N, and x_v is not in N. The generic condition gives (+)_{N[G]}, so x_v is in no C_k, a contradiction. So no uncountable set of reals is a Q-set. This is E by `E_iff` (`OpenProblems/Resolved/UniverseProperties/Translations.lean`), and E gives J (Lean rule).

### 3.3 1.4 (i), (iii), (v)
(i) Given r <= p and m, r occurs in the list at some n > m, and r' <= r forces k_n in B_n.
(iii) The set of nodes "not good" is closed upwards along a subtree whose norms drop by at most 1; some r' <= r decides k and has a node above which norms are at least m; this node is good. Contradiction. (N) holds for the integer part of log2 and for log_{e_j}, e_j >= 2. In the fusion the norms at the levels between l_n and l_{n+1} are at least n.
(v) The limit Y of a subsequence of sets of width k has width k, as this is a closed condition on finite parts. (s', Y' u Y_j) extends (s,Y_j) when Y_j and Y agree up to the lengths of the members of s' \ s. k_n = e_i contradicts the choice of Y_j for j > i. Given (s,Y) <= p of width k and m, take n > m beyond the index of (s,k).

### 3.4 Theorem 1.5
*Detail 1, in (b).* The levels L_i come from the version of the lemma in (iii) in which every node of some level decides the value; the proof is the same with "decides" for "forces k into B". The colour of a node of level j is the sequence of the h(i), m <= i <= min(j,K), so there are at most e_j colours, and one colour costs at most 1 at each level, once. By compactness q' has norms at most 1 smaller. The number of nodes of level j is at most P_j <= u_m(j).
*Detail 2, in (c).* (b) is used only for single iterands. |S*_m(j)| <= u*_m(j): j+1 slaloms of size u_m(j), and u*_{m+1}(j) sets of size at most u_{m+1}(j)^2. The coding is possible because b_{m+1}(j) is at least the number of subsets of b_m(j). In the one step lemma |X(j)| <= (j+1)u_{m+1}(j) <= u_{m+1}(j)^2, since u_{m+1}(j) >= j+1. X is in N[G] and below b_{m+1}, so it is caught by S*_{m+1} almost everywhere; this is why m must be allowed to grow by one with each step, and why finitely many m (m <= j at the place j) suffice.
After the step any N[G]-generic condition works: a slalom of N[G][H] for a name below b_m is, by (b), a slalom S of N[G] of width u_{m+1}, which is itself a function below b_{m+1}. For limits, interpretations (p_i) over N[G_x] are carried from x to y; at a successor y = z+1 the name is interpreted over Q_z by the p_i(z) as long as p_i|z is in the generic filter. l is fixed for a name when it is first treated.
(d) From the ground model: h below b_0 is caught by S of width u*_0 < b_0, so some y with y(j) outside S(j) is eventually different from h. L satisfies CH, so aleph1 functions y suffice and cov(M) = aleph1. non(M) = aleph2 by (a), d = aleph2 by Miller forcing, s = b = aleph1 by 3.6 below.

### 3.5 Lemma 2.2 and Theorem 2.3
2.2 for one space: the points x^a are different on an uncountable set of indices, because each point leaves some A^a; so f(x^a) = f(a) is well defined there, and its domain is large.
(a) T_f meets every member of F, so cl T_f does, and cl T_f is in F by maximality. F has a separable base, so B = cl S, S countable, B in cl T_f. X is countably tight: from a countable pi-base at x in cl T, choose points of T in its members. So S is in cl S' with S' in T_f countable. A countable union of small sets is small since F is closed under countable intersections. Correct.
(b) The countable pi-base is taken at y in the subspace A^d, which is what "hereditarily" gives. cl V n A^d in O_k in f(x) follows from cl V in G_k. The sets cl V n A^c \ f(x), c < d, are closed, decreasing, with empty intersection, so one is empty by countable compactness; c < d because d has cofinality omega. One c serves a large set. Correct.
(c) *That the point needed is there:* A_{p_{n+1}} is in F n N, so it contains some A^{c'}, c' < d, and U_n meets A^d in it. After the step all new points are in V n A^c, because U's and A's decrease. For f in Phi_{p_m} and x in the large set of (b), the new points up to p_{n+1} are in f(x) as x is in Y(f,p_{n+1},p_m), and the later ones are in V n A^c, contained in f(x). So the restrictions are promises. cl [r] is in cl [p_0] u cl U_0, so a member of F misses it. r is a condition below every p_n. Correct.
(d) h fixes the countable ordinals of N_0, the points of X with their indices, the sets A^a and the countable sequences. Lemma (b) for h(f) is applied in N_1 with the same d and an open set of V, so the family of open sets U_n may treat N_0 and N_1 in turn. r is below all p_n and h(p_n), which is the pic for (N_0, N_1, h). Correct.
*Why (d) cannot be skipped.* The poset can have 2^aleph1 = aleph2 promises, so "size aleph1" does not give the pic. *For the library:* the isomorphism in `IsPicIn` fixes the order of the poset only, so take X = omega1 and code the topology and the base in the poset.
F converges to a point z of the compactum and z is in the closure of W: Dow and Eisworth, 4.4, 4.5 (read). This persists in extensions with the same omega1.

### 3.6 Theorem 3.1: the one step conditions for posets without new reals
This settles item 5 of file 3's check list. The form of each condition, compared with the library:

| Cell | Lemma for R and for the topological posets |
|---|---|
| 4 | `TotallyProper.preservesPPoints` (`FilterMiller/SouslinFree/PPoints.lean`) |
| 3, 7, 8 | `TotallyProper.rowPreserving` (`SouslinFree/Countable/ProperStep.lean`), with `RowPreservingFor.on` |
| 9 | `rowPreservingOn_intervals` (`CreatureModel/LocalTests.lean`) for T_H; `TotallyProper.rowPreserving` for the rest; (b) of 1.5 is trivial |
| 10 | `hasLaverProperty_of_totallyProper`, `TotallyProper.rowPreserving` |
| 11 | `givesBounding_of_totallyProper` (`PartitionPromise/TotallyBounding.lean`) |
| 12 | the same, and `TotallyProper.rowPreserving` |
| 11P, 12P | `preservesLines_of_totallyProper` (`PartitionTight/TotallyProper.lean`) |

*Item 6:* all iterands of cells 11 and 12 are proper and bounding, and `bounding_iteration` (`PartitionForcing/Different/Iterate.lean`) covers mixtures. The topological posets are totally proper by 2.3 (no new countable sequences) and by 2.2.1 of file 2.
*Partitions in cells 11, 12:* a partition into aleph1 closed sets is coded by aleph1 reals, so it is in some V_g. After removing the open sets covered by countably many pieces, a nonempty perfect set is left in which each piece is nowhere dense. Its generic point is in no old piece. As this applies to every partition, none is left. Correct.

*Diamond and CH, which file 3 should state.* CH holds in V_g for all g < omega2 by the pic (`csIter_ch`), and the iteration has the aleph2-c.c. (`csIter_hasAleph2CC`). The poset P_{omega2} has a dense part of size aleph2, and 2^aleph1 = aleph2 by nice names. List the names of reals in type omega2 so that the reals of V_x, x < omega2, are listed before some bound. For a club of g the reals of V_g, cf g = omega1, are those listed before g, as antichains have size at most aleph1. So diamond on the points of cofinality omega1 in L guesses F n V_g. Posets of size aleph2 do no harm, because the pic and not the size is used.

## 4. Attempts to refute

### 4.1 Rules
I closed every variant of `values-B-proof.yaml` under the rules of the notes at level "paper" with the code of `topology_by_example.universes` (222 clauses). No variant is contradictory. All 13 exact values are determined for each entry, except O in `ch-A-B`, where this is recorded.
The relevant clauses and the reason why they do not apply:
* A => not LS, not FG, not DP, not diamond; B => not LS, not FG, not diamond. The new rows get these negations. c = aleph2, so diamond is false. For DP and FG see 4.2.
* J, MA => not NT and J, NS, TC => BN: here t = aleph1 < c, MA fails, and TC is not present with NS.
* J => not NM, not UT: these become consequences. MF: no clause gives a contradiction.
* E => J; A, J => B; J, SA => B: consistent with the values claimed.

### 4.2 Why cells 10 and 12P are not the known Miller and Sacks models
In the models in which DP or the splitting diamond holds, all iterands are definable posets. For a countable part of the iteration a guess can be computed from the reals added in the next omega1 steps, and this guess stays right because the rest of the iteration is again an iteration of the same definable posets.
Here the iterands at stages of cofinality omega1 are P[X,F], and the posets which prepare them, for a guess F_g. They are not Borel, and a generic sequence for N with a lower bound depends on open sets which are not in N. So the factorisation of the iteration, on which the diamond argument rests, is not available. Between g and g + omega1 only Miller (Sacks) reals and R are added, so candidates for guesses exist there, but the proof that they remain guesses fails at the next topological poset.
This explains only why that proof does not apply. **That DP, and so the splitting diamond where it gives not A or not B, is false in our models follows from A and B themselves**, by the Lean rules. The cardinal values are the same as in the known models, so these are different universes for the same plain row. There is no contradiction.

### 4.3 Isomorphisms of countable models
A usual error is to assume that h : N_0 -> N_1 fixes names at coordinates outside N_0 n N_1. This is used nowhere. The isomorphism occurs only in the pic of a single iterand; there the common part contains omega1 n N_0 and, by the coding, all parameters, and the promises, which do move, are treated in both forms. The iterands at a and h(a) may be different; the iteration theorem allows this. Nothing about (A,W) or about slaloms uses isomorphisms.

### 4.4 Other attempts
* *1.3 with a closed set which converges to W:* C a sequence with limit in W is excluded, as C misses W and is closed. This is the example which stops Laver forcing (file 3, 4.1), and (G) fails there.
* *1.3 with a poset adding a Q-set:* by the theorem, a poset which makes the set {x_v : v in A} relative F_sigma in X cannot have (G). I found no poset of this kind among those of 1.4.
* *2.3 with X of uncountable pi-character:* (b) fails, and the hypothesis is needed. After P[X,F] the compactum K(F) need not be countably tight; nothing claims it.

## 5. Second reading of R1, R2, R4, R5
**Lemma T (check 3, 3.1): CORRECT.** In the claim only the last parts of r(x) for x >= g_N in a finite set are enlarged, so r|g_N does not change, and e(w) depends on r only. The point which needed repair is right: E is in V_x with x < g_N, so over V[G_{g_N}] the rest is a product (tail) x E, and (r',e'') is below both (r,e_0) and (q,e'). It forces a_n = v and that w misses v. The end uses (i) for the special L_b, inside N[G*h], to get d' < d. The proof works for ccc posets with finite supports and for proper posets with countable supports, and it does not matter which posets R_h stand at the earlier stages.
**Lemma S (3.2): CORRECT.** After thinning, t_n and t'_n are constant and disjoint within a condition, so the union of the two conditions is a condition as soon as a_m misses the countable set D_n.
**R1 (3.3): CORRECT.** With S(L_g) first, L_x is special for x < g. The four kinds of colours in 1.5 (b), and (c), are right. (P) passes successors and limits. 1.9 needs k = 1 only; the case |Y| = aleph1 uses that L_g is special, the case |Y| = aleph2 is by pressing down and Lemma T. MA(aleph1) and OCA(aleph1) come at successor stages. B and J are by Lean rules. No published iteration theorem is used.
**R2 (3.4): CORRECT, relative to pic.** cl D has at least 2^aleph1 = aleph2 points in V_g; they stay different after S(L_g), where c = aleph1, so a countably compact X of size aleph1 between D and cl D is not closed. An uncountable free sequence of K(F_g) in V_g[s] lifts to K(F), so countable tightness may be assumed. The poset of 1.15 applies. L_g was special before.
**R4 (3.5 (a)): CORRECT, relative to pic.** Lemmas T and S with E = S; S adds no countable sets, and the generic for the topological poset is generic over V[h], so (D) and (D_E) hold there. After S the countable set of the witness for not A is in V_g and Lemma T with E = S keeps it. SA gives B by Theorem 3.1 and 6.2 (2) of file 1.
**R5 (3.5 (b)): CORRECT.** The E_i are in V_1, S(L_g) x E_i is ccc, B(L_g,A_g) is sigma-centred. J by O1 => J; not A by 1.9; B is not known. (Not Co uses the known theorem that Co gives MA, recorded in the notes.)

## 6. Records in `values-B-proof.yaml`
*May be marked `checked: true` now:* `oca-ma-B-not-A`, `oca-ma-SA-B-not-A`, `coherent-tree-B-not-A`, `sigma-centred-oca-noTree-not-A` (source: check 3 with this file, section 5); `narrow-noTree-A-B`, `wide-noTree-A-B`, `miller-localizing-trees-noTree-A-B` (source: file 3 with this file).
*Not yet:* `big-families-cohen-noTree-A-B`, `big-families-noTree-A-B` (repair 2.1); `no-partition-wide-noTree-A-B`, `no-partition-noTree-A-B` (repair 2.2). One short reading of the repair is enough for each pair. Their values need no change.
*Sources.* 2.3 is now read, so "relative to pic and Shapirovskii's theorem" is enough; Eisworth 2006 can be named as the published source. This applies also to the entries for Miller, Sacks and Cohen forcing and to `sigma-centred-noTree-A`.

## 7. Order of lemmas for Lean
The general theorem: *a countable support iteration of length omega2 over CH, with the pic, of posets with (G) or without new reals satisfies E and J.*
1. **The pair (A,W).** Under CH: the choice of A; (+)_N for v in A, v >= N n omega1. Pure combinatorics of closed sets of `N -> Bool`.
2. **Definition `KeepsPair`** (new) of the one step property for a `ForcingPoset`, with countable elementary submodels and N-generic conditions as in `RowPreservingAt` (`ProperPreservation/Tests.lean`). Try first to express (+) as a table for `HasTests`; then steps 4 and 5 come from `RowPreservingOn` and `conditionalExtension_of_rows`.
3. **Posets without new reals:** from `TotallyProper` (`SouslinFree/Countable/ProperStep.lean`); model: `TotallyProper.rowPreserving`.
4. **Quotient lemma:** the set U of 3.2 (c) is open, is in N[G_x] and contains W.
5. **Iteration:** successor as in `extension_succ`, `conditionalExtension_of_rows` (`FixedSuccessor.lean`); limit as in `extension_limit`, `extension_of_succ` (`SouslinFree/Countable/Limit.lean`), with `ConditionalExtension`.
6. **Conclusion:** `AllPic.aleph2CC`, `exists_stage_of_subset` (`ProperIteration/Stages.lean`), `csIter_ch`; then no uncountable Q-subset, `E_iff`, and the rule E => J.
7. **(G) => KeepsPair.** Avoid a general theory of games: a strategy is a function in the model from finite positions to finite sets, and "winning" is stated for all omega-sequences of moves outside N. The lemma "x' in W n N" is a separate small lemma.
8. **(G) for the posets,** in this order: countable posets; Miller and Sacks forcing; trees with norms (one lemma for `wideSpec` and T_H); narrow sets (`hasCCC_narrow`); partition posets (`PartitionForcing/Fusion.lean`, repair 2.2); big families (`FilterMiller/Calculus.lean`; `Big.split`, `Big.finite`, `Big.above` in `FilterMiller/Finite.lean`; `Skeleton.lean`; repair 2.1).
9. **Rows with E and J, no Souslin tree:** `alternate`, `alternate_spec`, `allPic_alternate` (`ProperIteration/Alternate.lean`) with R (`totallyProper_treePoset`, `supplies_treePoset_rowPreserving`) and the lemmas behind `realised_miller_noTree`, `realised_sacks_noTree`, `realised_narrow_noTree_power`, `realised_noPartition_uniformity_noTree`, `realised_partition_uniformity_noTree`. Start with cell 8 or 10: no repair is needed. Cell 9 needs 1.5 in addition; model: `LocalizesIn`, `between_iteration`, `localizesIn_iteration` (`CreatureQSet/ClassIterate.lean`).
10. **A, SA, B,** a separate and larger piece: the poset P[X,F] on omega1; 2.2; 2.3 (a), (b); lower bounds (c), giving `TotallyProper`; (d), giving `IsPicIn`; Lemma R; the first poset; Shapirovskii's theorem on pi-character in countably tight compacta (I found only the theorem on independent families, in `Theorems/CompactHausdorffBatch4ZfcTheorems.lean`); the guessing of F by diamond in L; then A, J => B.

**Correction, added later: step 9 gives nothing new.** The library already has a model for each of these ten rows, without Souslin trees, in which every Q-set is countable (`noQSet` in `withoutTree`, by a ground model with 2^aleph1 > c and a collapse), and E => J is `UniverseProperty.E_imp_J`. Steps 1-8 are of use only together with step 10, for models which also have A, SA and B.

Steps 1-9 use no topology of compacta and give E and J for all ten cells. For E and J alone the topological posets, and diamond, are not needed.

## 8. What was read
Files 1-3, checks 2 and 3, `values-B-proof.yaml`, the definitions and the rules named in the task, the library files named above (statements and, where a proof was compared, proofs), and Dow and Eisworth, arXiv 1409.0579, sections 2-6. Not read: Eisworth 2006; Shelah VIII 2.4, 2.5; Shapirovskii. No Lean was run; library lemmas are cited from their source text.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
