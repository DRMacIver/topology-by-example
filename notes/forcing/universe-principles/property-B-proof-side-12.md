# Property B, proof side, twelfth file: rows with a Souslin tree

Labels: PROVED HERE = my proof, no second reader; READ (where); LEAN; MEMORY; LEAD = not proved. "File n" = `property-B-proof-side-n.md`; "NB" = `colouring-kept-notebook.md`, second task. T row = row with a Souslin tree. ct = countably tight. For b in [omega]^omega, b' is the set of the limit points of d|b.

## 0. Results, errors first
1. **Neither side is settled** (first round; for the second see item 7). I had no new T row with B, and no refutation of B from a Souslin tree. The clock (section 6) shows less than 30 minutes for each side, so *no row may be entered as open or refuted on the strength of this file*.
2. **"Force FP by posets Q with T x Q proper" is not a routine change of the direct poset.** The poset of NB, with T-names as promises (file 4, section 2), needs hypothesis (H): T does not destroy the countable tightness of the compactum of the guessed relation. J is not the difficulty: E and J in the plain rows come from preserved pairs, as before. So the whole question is FP or, for B alone, its T5 case.
3. **PROVED HERE (section 2): the exact shape of a failure of (H).** It is a system of points y_t, t in T, in which each branch is small and each cone is large; and a sufficient condition ("solid") under which no totally proper extension that keeps T can take an uncountable free sequence out of this system.
4. **PROVED HERE (section 3): the known counterexample to A cannot be at the place where FP is needed.** So `property-A.md` 8.1-8.3 does not carry over to SA or B by gluing copies of that space.
5. **Section 4: two attempts to build, under CH and T, a compactum without convergent subsequences of d which stays ct as long as T is Souslin.** Both stop at definite points. The second stop suggests that the answer may depend on the tree: on whether T x T is ccc off the diagonal (LEAD).
6. In the T rows B is recorded in 3 of 50, all from a Mahlo or a supercompact cardinal; ~B in 29; nothing in 19 (section 5; one row has both).

7. **Second round, section 7:** relative to a Mahlo cardinal, B, SA and J with a Souslin tree and a Q-set in one of the rows 2B Q T, 2 Q T; and why the known poset cannot serve the cells with s or b = aleph1.
8. **Third round, section 8:** under diamond there are a Souslin tree T and a ct compactum K, with d as in section 1, such that K stays ct in every extension which keeps T Souslin. This carries out the LEAD of 4.3. For full Souslin trees one step of the realisation is possible (8.4). Row 12 T stays undecided for SA.

## 1. Frame
V satisfies CH, T is a Souslin tree, normal, with countable levels; L_c is the level c, cone(u) the set of the nodes above u. K is a ct compactum, d a one-to-one sequence in K without convergent subsequence. Q is the poset of infinite subsets of omega under almost inclusion, U is Q-generic, V1 = V[U]. V1 has no new countable sets, T is Souslin in V1, and K is ct in V1 (file 4, 6.1). (b_a), a < omega1, is a decreasing base of U. *Large* = meets b' for each b in U.
**(D0)** *For each countable c in K there is b in U with b' contained in cl c, or with b' n cl c empty.* Given b_0, if some z in b_0' is outside cl c, take a neighbourhood W of z with cl W n cl c empty and b = {n in b_0 : d_n in W}. Otherwise b_0' is contained in cl c. Density. QED

## 2. What a failure of (H) looks like
**2.1 Proposition (PROVED HERE).** *The following are equivalent.* (i) *Some t_0 in T forces over V1 that a large set Y has no countable subset c with b' contained in cl c for a b in U.* (ii) *There are t_0, an uncountable set of levels with union T' in T, and points y_t of K, t in T', t >= t_0, such that, after re-indexing the base, for a = ht(t): y_t is in b_a', and some b in U has b' n cl{y_s : t_0 <= s < t, s in T'} empty.*
*Proof.* (ii) => (i): Y = {y_t : t in h}, h the generic branch. A countable part of Y is contained in {y_s : s < t} for some t in h; its closure misses some b'.
(i) => (ii): in V1[h] choose y_a by recursion. The set {y_v : v < a} is in V1, since T adds no countable sets; by (i) and (D0) the closure misses b^h' for some b^h in U. T is ccc, so countably many b^h suffice for all h, and there is one member of U, taken as b_a, almost contained in all of them and in b_v, v < a. Take y_a in Y n b_a'. There are levels e(a), strictly increasing, whose nodes decide y_v for v <= a. Let T' be their union and y_t the value which t in L_{e(a)} gives to y_a. QED
**2.2 Proposition (PROVED HERE): cones are large.** *In (ii), for each u >= t_0 there are c < omega1 and b in U with b' contained in cl{y_s : s in T' n cone(u), ht(s) < c}.*
*Proof.* Otherwise, by (D0), for each c some b in U has b' disjoint from this closure. Choose in V1 by recursion s_x in cone(u), x < omega1: let b^x in U have b^x' disjoint from cl{y_{s_v} : v < x} and be almost contained in the earlier ones; take s_x so high that its member of the base is almost contained in b^x. Then y_{s_v} is in b^x' for all v >= x. So (y_{s_x}) is an uncountable free sequence in V1, although K is ct there. QED
**2.3 Solid systems.** Let c be a limit of levels of T', B_c the intersection of the b_a', a < c, and for t in L_c let P_t be the set of the cluster points of (y_s), s < t, s in T'; that is, the intersection of the sets cl{y_s : s < t, ht(s) >= a}, a < c. P_t is closed, nonempty and contained in B_c. The system is *solid at c* if for each u >= t_0 of level < c and each choice of q_t in P_t, t in L_c n cone(u), some b in U has b' contained in cl{q_t : t}.
**Proposition (PROVED HERE).** *Let the system be solid at each c in a set S. Let W be an extension of V1 without new countable sets in which S is stationary and T is Souslin. Then in W there is no uncountable A in T' such that for each a < omega1 the closure of {y_s : s in A, ht(s) < a} misses some b', b in U.*
*Proof.* Some u has members of A above each node of cone(u) (otherwise a countable maximal antichain of nodes without members of A above them bounds A). For club many c each t in L_c n cone(u) has members of A cofinally below it: for e < c a maximal antichain of nodes of cone(u) above a member of A of level > e is countable, so bounded below c for c in a club. Take such c in S. For t in L_c n cone(u) the points y_s, s in A, s < t, have a cluster point q_t; it is in P_t and in the closure of {y_s : s in A, ht(s) < c}. By solidity this closure contains some b'. QED
So a repair which keeps T must use points which are not in the given system, or add reals. *What is missing for a proof of FP with T:* that such points can always be found; *for a refutation:* that all points of one K are in solid systems.

## 3. The space of `property-A.md` 8.1 is never at the generic point
**3.1 Proposition (PROVED HERE).** *Let X be locally compact, first countable and countably compact, Z = X u {oo}, g : K -> Z continuous with g^{-1}(oo) = {y}. Then each infinite b_0 contains an infinite b with y not in b'. So the U-limit of d is not y.*
*Proof.* Remove the n with d_n = y (at most one). If g is constant on d|b for an infinite b in b_0, with value x in X, then b' is in g^{-1}(x). Otherwise g takes infinitely many values in X on b_0; they have a cluster point x in X, and by first countability some g(d_n), n in b, converge to x. Again b' is contained in g^{-1}(x), and y is not in it. QED
The countable tightness of a compactum at y *is* protected as long as T is Souslin when K \ {y} is mapped in this way onto the space X of 8.1. But the free sequence for FP is made at the U-limit of d, and there this protection is impossible. This is the precise reason why 8.2 says nothing on SA.

## 4. Attempts at a refutation, with their stops
*Aim:* under CH and T an inverse limit K of length omega1 of compact metrizable spaces, d the isolated points, such that K is ct in each extension that keeps T Souslin. At a step a point x is replaced by {x} x M by means of a continuous f from the rest of the space to a compact metrizable M; CH lists the sequences converging to x, and f does not converge on the listed one. For a point z different from a path y = (x_a) let the *label* of z be a node of T given by the step at which z leaves the path.
**4.1 M scattered.** M = {p_t : t in L_c} u {oo}, f converging to p_t along the labels below t. *If a path takes the value oo at each step from some step on,* it is protected as in 8.1: an uncountable set of labels is dense above some u, so its closure contains points over p_t for all t in L_c n cone(u), and these are kept accumulating at the path. If the path goes to p_t, one can continue with the labels in cone(t) only. T has no uncountable branch, so a path which does so uncountably often would be harmless if the nodes t always increased along T.
**Exact stop.** Some sequence of members of d converges to p_t, so a generic path takes a value p_t infinitely often. The nodes t so chosen form a cofinal branch of T|c, c limit, and by genericity it is not one of the countably many given by L_c. Then no cone is left. A new start at c is possible, but a path may have uncountably many new starts, and then the labels since the last start prove nothing.
**4.2 M = 2^omega.** Let r_t, t in L_c, be points of M, dense in M for the t in each cone. Let f converge to r_t along the labels below t. Then *each* value m of the path is a limit of points r_t, t in cone(u), so the protection does not depend on the value, and 4.1 is avoided. The points of M \ {m} have to be divided into countably many compact open pieces, and each piece gets one label.
**Exact stop.** A piece contains many r_t. Let t_1, t_2 be in L_c, c' < c, and let the piece at c' which contains r_{t_1|c'} have a label below t_2. Then f should be near r_{t_2} on this piece, and near r_{t_1} on a part of it. Say that t_2 *interferes* with t_1 at c'. If this happens for cofinally many c' < c, f does not exist.
**4.3 Proposition (PROVED HERE): interference cannot be avoided for all pairs when T is coherent, or T x T is ccc off the diagonal.** *Let l_c : L_c -> L_c for c in a stationary set S, each l_c different from the identity. Suppose that* (a) *the product of cone(u) and cone(v) is ccc for all u, v incompatible, or* (b) *the members of T are functions on ordinals, two of the same level differ at finitely many places, and T is closed under finite changes. Then for all c in a club, L_c has members t_1, t_2, different, with l_{c'}(t_1|c') = t_2|c' for cofinally many c' < c in S.*
*Proof.* Choose s_c in L_c with l_c(s_c) different from s_c. (a) They differ below c (c limit, nodes of limit level determined by their predecessors). By pressing down there are fixed incompatible u, v of one level, below s_c and l_c(s_c), for uncountably many c. The set of these pairs is uncountable in a ccc product of trees; as in 2.3 it is dense above some pair (u',v'), and for club many c each pair in L_c above (u',v') has members of the set cofinally below it. (b) By pressing down the finite set of places, and the values there, are fixed for uncountably many c. The s_c are dense above some u. For club many c each t_1 in L_c n cone(u) has s_{c'} cofinally below it; t_2 = t_1 with the fixed finite change. QED
*What remains for the refutation:* only a sequence of nodes of L_c, infinite in each cone, *without mutual interference* is needed, not all pairs. If T is built by diamond so that its square is not ccc off the diagonal, 4.3 is no obstacle; and "for each pair the set of interferences is finite" would be a property which passes to every extension with the same omega1. **LEAD:** build T and K together in this way. It would give a compactum which refutes SA in all totally proper extensions that keep *this* T; it would not exclude a coherent T. T5 would have to be shown as well: ct at all points does not give it, and in 4.1 and 4.2 I could not show hereditary separability (an uncountable left-separated set whose traces form an Aronszajn tree is not controlled by T).
**4.4 LEAD for the other side.** For coherent T use 4.3 (b) to find, in a solid system, points outside the system which can be added for all branches at once. I have no proof of any step.
**4.5 A short cut which fails.** With h > aleph1 one member of U decides everything for all nodes of T; this is why file 4, 5.1 works. Under CH one could try to add a pseudointersection m of U by a real. But then d|m converges to the U-limit in K, so K is no longer a compactum to which FP applies, and the guessed relation is lost for FP at this stage. A later stage has the same problem for a larger relation.

## 5. The T rows
Values read by a script from the entries (work copy of the `values-*.yaml`, level paper). "Mahlo" etc.: hypothesis of the recorded model. What I add is only in the last column.

| Rows with T | B holds | B fails | What follows from this file |
|---|---|---|---|
| C, ~E | supercompact (Mahlo for B) | no entry | - |
| cell 1 plain | Mahlo | yes | - |
| cell 2B plain | Mahlo | no entry | - |
| cell 1 Q, 1 power | no entry | yes | J is needed as well in the Q row |
| CH | no entry | yes (diamond) | A is false in all of them; for B: diamond must fail; the direct poset needs (H), and there is the further iteration without reals |
| plain 5, 6, 6B, 7, 8, 9, 10, 11, 11P, 12, 12P | no entry | yes, all | FP by guessing works for each relation to which T adds no free sequence (READ, file 4, 3.1); the rest is section 2 |
| power 5, 6, 6B, 7, 8, 9, 10, 11, 11P, 12, 12P | no entry | yes, all | J is free (X => J); FP has the same stop |
| Q rows 5, 7, 8 | no entry | yes | (H), and J with a Q-set by kept pairs as in files 10, 11, for coding posets which keep T (not examined) |
| Q rows 6, 6B, 9, 10, 11, 11P, 12, 12P | no entry | no entry | the same |
| cells 2, 3, 4 (plain, power, Q), 2B Q, 2B power | no entry | no entry | cells 3, 4: (H) again (b = aleph1); 2B: h > aleph1 at the stages, so a large cardinal by the known way |

Tool: with ~O, each of the 50 rows is consistent with B, with SA and J, and with ~B under all recorded rules. So no rule decides B in a T row. J is forced in the 33 rows with E, not in the 17 with ~E.
**On the question "which hypothesis beside the tree refutes B":** none of d = aleph1, non(M) = aleph1 is known to do it. The known refutations in the T rows go through LS, FG or diamond, or through special ground models; they do not use the tree. A Souslin tree with CH refutes A by a space whose sequences behave well, and by 3.1 this space cannot be changed into one for B at the point where it is needed.

## 6. Log (`date`, UTC, 23 December 2026)
| Work | Before | After |
|---|---|---|
| Reading files 4, NB, check 10 | 04:47:18 | 04:47:37 |
| Refutation (sections 3, 4), mixed with the analysis of (H) in section 2 | 04:48:44 | 05:16:53 |
| Check 22 read, file 11 repaired | 05:16:53 | 05:17:30 |
| Realisation: coherent T (4.4) | 05:17:30 | 05:19:09 |
| Values of the T rows | 05:19:09 | 05:20:38 |

The refutation has 28 minutes on the clock, in one run which was not kept apart from the realisation; this includes an interruption of unknown length. The realisation has under two minutes of its own. **The 30 minutes asked for are not reached on either side.** No build.

**What to attack first:** 2.1 (names and levels), 2.3, 4.3 (a). **What to try next:** 4.4; then the joint construction in 4.3.

## 7. Second round: the poset of the forcing axiom at a guessed stage; large cardinals

### 7.0 Results, errors first
1. **The poset of `Wip/ProperTreeAxiom3` has no version over CH by a mere reduction in size.** It uses t > aleph1 (READ, `pfa-tree-notebook.md` section 10, item 1) at the point where (H) stands here. Over CH this point is (H) itself, and (H) can fail for a name (section 2). If h > aleph1 at the stage, the poset is available but collapses omega2, so it has no aleph2-pic there (7.1).
2. **A large cardinal does not help in the cells with s = aleph1 or b = aleph1** by any version of this poset (7.2). So 14 of the 19 undecided rows are out of reach of "supercompact + proper posets which keep W and X". Five remain: cell 2 (plain, power, Q), 2B Q, 2B power.
3. **PROVED HERE, relative to a Mahlo cardinal (7.4): a universe with a Souslin tree, an uncountable Q-set, s, b > aleph1 = cov(M), c = 2^aleph1 = aleph2, and SA, J, B.** It lies in 2B Q T or in 2 Q T. *Which of the two I have not decided* (Borel's conjecture), so no entry for one exact row can be made yet. Both rows had no value of B.
4. New lemma used: the one-sided coding posets L_Y of file 10 keep Souslin trees (7.3).

### 7.1 Between CH and h > aleph1
* *CH at the stage.* The class of the names Y treated by the poset has to satisfy: some b in U is in no point of Y, or in the closure of a countable part of Y. For Y in V1 this follows from countable tightness. For a T-name it is needed for each node, that is for aleph1 dense sets at once. By 2.1 a failure is a system (y_t). So "an aleph1-sized fragment with the pic" exists exactly for those relations to which T adds no free sequence; this is file 4, 3.1.
* *h > aleph1 at the stage.* `property-B-check-6.md` 2.3 (READ): if c = aleph2 and h > aleph1, *every* forcing which adds the free sequence after U gives omega2 the cofinality omega1. So no choice of a smaller poset helps while the generic ultrafilter U is used. CH fails at such a stage, too, so the pic theorem does not apply.
* *The strength of this method (PROVED HERE).* Let an iteration of length k give k = omega2 in the last model, and let I in V be a stationary set of l < k such that l is omega2 in V_l and is collapsed at the stage l. Then k is a Mahlo cardinal in L. *Proof.* k and each l in I are regular in the model V_k, respectively V_l, hence regular in L. The members of I are uncountable cardinals of L, and I is unbounded in k, so k is a limit cardinal of L; so are the limit points of I, and a stationary set of l in I are limit points of I. By GCH in L these l are inaccessible in L. The set of all l < k inaccessible in L is in L and meets each club of k which is in L. QED So the Mahlo cardinal of file 4, 5.6 is right for this method.
* *Integers in place of points.* I tried finite conditions in which a cut of the sequence is witnessed by integers; then every set which has to be caught is a real, decided by a node below the level of the model, and it lies in U, so the reflection needs neither (H) nor h > aleph1. **Exact stop:** this gives, for each number m, a member of the model whose cuts have m common elements with the sets of the condition, but not one with *infinitely* many. The cuts have to be infinite for the next reflection. To get one member for all m is (H) again.

### 7.2 Why s = aleph1 or b = aleph1 excludes the method (PROVED HERE)
*Let the class X of posets keep some family of size aleph1 unbounded, or splitting. Then no extension by a member of X has h > aleph1.* For then b = aleph1 or s = aleph1 in the extension (aleph1 is kept, and the family still has size at most aleph1), and h <= b, s. QED
So under the forcing axiom for X and W the poset of 7.1 is never available with (H) for all names. In particular bounding posets, and posets which keep a P-point, are excluded. The same for iterations: if h > aleph1 at stationarily many stages l, l regular, then each family of aleph1 functions, or of aleph1 sets, of the last model is in an earlier V_l and is bounded, respectively not splitting, there.
*This excludes only the known poset.* For these cells SA and B stay undecided; a poset for one K which uses more about K (section 4.4) is what is missing.

### 7.3 Lemma (PROVED HERE, uses file 10, 3.3-3.4): the posets L_Y keep Souslin trees
*Let W be a Souslin tree and (A) hold. Then W is Souslin after L_Y.*
*Proof.* Let N be countable elementary, d = N n omega1. It is enough to find q <= p, for p in N, such that for each e in W of level d and each dense open D in N of L_Y x W, q forces some (r,a) in D n N with r in the generic filter and a < e (as in `property-B-check-6.md`, 3.1).
Let h be W-generic. V[h] has the same reals, so L_Y has the same conditions there, and (A) holds there. The set D_h = {r : (r,a) in D for some a in h} is open and dense in L_Y: for each r the set of the a such that some r' <= r has (r',a) in D is dense in W. So 3.4 (a) of file 10 holds for D_h in V[h]: given p, L there are q contained in p, with the same nodes up to L and a small loss of exponents, and a length l, such that q_u is in D_h for all nodes u of length l. There are finitely many u, h is a chain, and D is open; so one a in h serves for all u.
Each e of level d is generic over N, as W is ccc. So for the pair (D,e) this can be done in N[e], for all p in N and L; the result q is a member of N. For fixed p and F the function which assigns this q to L is in N[e] and consists of reals, so it is in N, as W adds no reals. This is what 3.4 (b) needs for the threshold of an i in F \ N. Now use the fusion lemma 3.3 with a list of all pairs (D,e); there are countably many. The rule need not be in N. The limit is a condition as wanted. QED
*The same argument* serves for every fusion whose steps are made in N, for one dense set at a time, and which uses parameters that do not change when no reals are added.

### 7.4 Theorem (PROVED HERE, relative to a Mahlo cardinal and to the statements quoted)
*There is a universe with a Souslin tree W and an uncountable Q-set in which s, b, d, non(M) > aleph1 = cov(M) = t, c = 2^aleph1 = aleph2, and SA, J and B hold.*
*Proof.* Ground model as in file 4, 5.6: k Mahlo, CH, W a Souslin tree, diamond on the set I of the inaccessible l < k. Let (x_i), i < omega1, be the family of file 10, 3.1. Iterate with countable supports in length k, all iterands of size less than k:
* l in I: Q * P of file 4, 5.1, for the guessed compactum K_l, if h > aleph1 in V_l and K_l is as there; otherwise Col(omega1,c);
* stages of cofinality omega1 outside I: Mathias forcing;
* the others: by bookkeeping L_Y for all Y contained in omega1 of all stages, and Col(omega1,c) cofinally often.
*(1) (A) at all stages, cov(M) = aleph1.* The iterands localize for the class of bounds of file 10, 3.6: Mathias forcing has the Laver property; Q * P and Col add no reals; L_Y by 3.6 (b). This passes to countable supports by 3.6 (c). So the slaloms are caught by slaloms of V, (A) holds, and no real is Cohen over V. t <= cov(M).
*(2) W is Souslin:* L_Y by 7.3, using (1); Mathias forcing (LEAN, `Forcing/Mathias/Souslin`); Q and Col are countably closed; P by 5.1; limits by file 1, 5.1, as proved again in `property-B-check-6.md` 3.3, which uses no chain condition of the iterands.
*(3) h > aleph1 in V_l, l in I, and in the last model:* file 4, 5.6; the proof uses only the Mathias stages and the l-cc. So s, b, d, non(M) > aleph1.
*(4) SA:* file 4, 5.6. It uses the guess at l, (3), and that a free sequence with separations by finitely many coordinates lifts. No forcing with a tree follows.
*(5) Q-set.* Each Y in the last model is in some V_a, by the k-cc, and is treated later. By file 10, 3.2 {x_i : i in Y} is then relatively F_sigma. So the graphs of the x_i form a Q-set. Here it matters that no Souslin tree is used as a last step: that would destroy it (LEAN, `souslinTree_not_existsQSetIn`).
*(6) J:* file 7, 2.3, with CH at the stage where the pair is chosen. An omega1-tower of the last model is in some V_a; choose a later stage a' just after a collapse Col(omega1,c), where CH holds, and apply 2.1, 2.2 there. The iterands after a' keep goodness of pairs: Q * P and Col add no reals; L_Y by file 10, 3.5, with (1); Mathias forcing by file 11, 2.4, for the coideal of all infinite sets, which is selective. Limits by 1.2 of file 7, for proper posets without a chain condition.
*(7)* B by SA and J (LEAN). c = 2^aleph1 = k = aleph2. QED
**Values:** ~BN ~X ~D ~C Hu Me ~R M ~E ~Co ~O ~Pa C2 J SA B; Z not decided.

**7.5 Borel's conjecture: two attempts.** *(a)* In the library's model of 2B Q T (LEAN, `CreatureTower`) the coding posets branch along a tower of Mathias sets, and Borel's conjecture is read off. Mathias forcing relative to that tower can replace the full one everywhere except in (3). **Exact stop:** at a stage l of the tower the tower generates an ultrafilter U_l in which each aleph1 members have a lower bound. But P needs (D0) for U_l and all countable subsets of K_l, "b' in cl c, or b' disjoint from cl c", and K_l has traces which appear after the tower set concerned was chosen. Mixing full Mathias reals with the tower destroys "the later tower sets are almost contained in the earlier Mathias reals", on which the proof of Borel's conjecture rests.
*(b)* In the model of 7.4 directly: for *one* x and one name (s_n), s_n in 2^{m(n)}, a fusion for L_Y can avoid x|m(n) = s_n (two colours at each level). **Exact stop:** "x is not in [s_n] for almost all n" is not an open test, so 1.2 of file 7 does not carry it through limits. LEAD: a preservation theorem for such F_sigma tests. It would put the model into 2B Q T.

### 7.6 The 19 rows
| Rows with T without a value | "supercompact or Mahlo + iteration" |
|---|---|
| 3, 4: plain, power, Q (6 rows) | not reached: b = aleph1 (7.2) |
| Q rows 6, 6B, 9, 10, 11, 11P, 12, 12P (8 rows) | not reached: s = aleph1 (7.2). J is probably no obstacle, since 7.3 has a version for each such fusion (LEAD) |
| 2B Q, 2 Q | **one of them has a universe with B** (7.4); 2 Q had no recorded model at all |
| 2 plain | no recorded model; the method gives 2B when Borel's conjecture holds |
| 2 power, 2B power | not reached: the iteration makes k = c = 2^aleph1. Adding many subsets of omega1 at the start would need that the later posets stay proper (LEAD, not examined) |

*1 Q T* (which has ~B recorded): the same iteration with Cohen reals gives cov(M) > aleph1, but then t = aleph1 has to be kept against full Mathias forcing, and I have no proof. Without this the model may lie in the row t > aleph1, where B is known.

### 7.7 Log of the second round (`date`, UTC, 23 December 2026)
| Work | Before | After |
|---|---|---|
| Realisation 1: the guessed stage, integers, collapse (7.1, 7.2) | 05:24:16 | 05:29:05 |
| Realisation 2: Mahlo and a Q-set (7.3-7.6) | 05:29:07 | 05:34:01 |

The realisation has these times of its own in this round, **not 30 minutes**. The refutation got no time of its own in this round; it stands at the 28 mixed minutes of section 6. So neither side meets the rule, and none of the rows left without a value may be entered as open.

**What to attack first:** 7.3 (the uniform choice in N[e]); 7.4 (1) and (6) at the stages where CH fails; file 11, 2.4 for the coideal of all infinite sets.

## 8. Third round: row 12 T; which trees admit a robust counterexample

### 8.0 Results, errors first
1. **Row 12 plain T is not decided for SA**, and nothing is shown for 3 plain T. (In 12 plain T a universe with ~B, so ~SA, is recorded already.) The clock (8.6) shows far less than 30 minutes on each side.
2. **PROVED HERE, no second reader; 8.2 and 8.3 corrected later at the limit stages (8.1-8.3; `property-B-13.md` has a stronger theorem for every Souslin tree): under diamond there are a Souslin tree T and a ct compactum K with a sequence d without convergent subsequence such that K stays ct in EVERY extension with the same omega1 in which T is Souslin,** also with new reals. So for this T no poset whatever which keeps T adds an uncountable free sequence to K. This carries out the LEAD in 4.3. The question of a "different poset" has a negative answer for such T.
3. **PROVED HERE (8.4): for a *full* Souslin tree the opposite holds in one step.** For each K some totally proper poset adds the free sequence and keeps a cone of T Souslin; where (H) fails the poset is another cone of T itself. So the answer to (H) depends on the tree.
4. **Exact stop of the realisation (8.4):** the iteration of 8.4 uses up the tree. **Exact stop of the refutation (8.5):** K is a counterexample to SA in the later universe W only if every new infinite set of integers is split along each path; I can do it from CH or from the parametrized diamond for d, not from d = aleph1 alone.

### 8.1 The tree
A Souslin tree T, each node with infinitely many immediate successors. For each limit c let there be given: an enumeration (t^c_n) of L_c; a one-to-one r_c : L_c -> 2^omega with the image of each cone dense; a one-to-one l_c from the nonempty finite 0-1 sequences to L_c. For s in T of level < c let e_c(s) be the t^c_n > s with n least. [w] is the set of the x in 2^omega which extend w.
*Hit* of an ordered pair (t,t') at (c;s): s < t, c <= ht t', level(s) < c, and t'|c = l_c(w) for a w with r_c(e_c(s)) in [w].
**Lemma (PROVED HERE).** *Under diamond T and these data can be chosen so that for different t, t' in L_c, c limit, there is a < c such that no hit of (t,t') or (t',t) at a (c';s) with c' < c has level(s) > a.*
*Proof.* Along the construction keep (*): *given different p_0,...,p_n in L_a, a < a', and q_0 > p_0 in L_{a'}, there are q_i > p_i in L_{a'} such that no two of the q_i have a hit at (c;s) with a < level(s), c <= a'.* Successor steps are trivial. At a limit c take a_n increasing to c and build countably many branches at once. At step n one branch is moved into the maximal antichain guessed at c, or takes part in a task (one branch given, some nodes p_i of an earlier level); the others follow, or new branches are begun, by (*) between a_n and a_{n+1}. After two branches have both been begun and separated they get no more hits, except with s below that level. This gives the Lemma, and (*) at c for the hits below c. For the hits at c itself choose r_c, l_c and the enumeration after L_c, with infinitely many candidates for each task: the new q_i are not in the range of l_c; each new q_i leaves the finitely many branches enumerated earlier directly above p_i, so e_c(s) = q_i for a < level(s), s < q_i; and r_c(q_i) is not in [w] if q_0 = l_c(w). That is possible, as w is not empty. T is Souslin by the guessed antichains. QED
T x T is not ccc off the diagonal in any cone, by 4.3. No contradiction with 4.3 (b), either: such T is not coherent in the sense used there.

### 8.2 The space
CH holds. K_0 = omega + 1, d the isolated points; they are never changed. K_{i+1}: each other point x of K_i is replaced by {x} x 2^omega by a continuous f_x : K_i \ {x} -> 2^omega (resolution). K is the limit, i < omega1. All K_i are first countable compacta.
For a path y = (x_i) let m_i be the point of 2^omega chosen at i. A point z outside d leaves y at a stage i with a *trace* q different from m_i; its *label* is a node of L_i, given by the w with q in [w], where w is the least initial segment of q which is not one of m_i: for limit i the label is l_i(w); for successors l_{i,x}(w) with a one-to-one l_{i,x} which may depend on x. (For the finite levels start the tree at its level omega.) K \ {y} is mapped onto the space X_y of the traces and of d; the part of X_y below any stage c is locally compact, second countable and zero-dimensional. All f_x are taken locally constant and as functions on this trace space.
*Limit i.* f_x sends the points with label s to r_i(e_i(s)). Two such requirements collide only at a point (c',q) of label s' near which there are points of labels s with r_{c'}(e_{c'}(s)) = q, or at which such points arrive later; that is a hit (8.1), or the successor case below. By the Lemma, for any two members of L_i the collisions are bounded below i; at a collision the member of L_i with the larger index gives way. So each t in L_i keeps its requirement from some level < i on, the family is locally finite, and f_x exists. *A set of points whose labels are cofinal below t converges to (x, r_i(t)).*
*Successor i.* If the points with labels below a node p of limit level still converge to x, send them all to one point q and choose l_{i,x} so that all pieces containing q get labels above p. Then a collision of t, t' > p comes from s < p only, so it is harmless. The points which left at the stage before are divided so that each neighbourhood of x contains some with values in each [w].
*Added after the hand-back, when an error in 8.3 was found (at limits not all nodes occur as labels, since the l_c are not onto).* At a limit i the function f_x has to satisfy one more requirement: choose stages c_n increasing to i and at each c_n a piece whose label is not below t^i_0,...,t^i_n (each of these nodes excludes at most one piece of a level), pairwise disjoint and converging to x, and give f_x on them, up to small neighbourhoods, values such that each [w] is used infinitely often. The bound from which t^i_k keeps its own requirement is chosen above c_n for n < k, as in `property-B-13.md`, 3.2. Then each neighbourhood of x contains, for each w and each c < i, a whole set of points which left at a stage in (c,i) and has values in [w].
*The sequence d.* By CH list the infinite sets of integers as b_i. At the successor stage i, if d|b_i converges to x, divide it: finitely many members of d may be changed in each compact piece, so f_x remains locally constant. So no d|b converges at any point.

### 8.3 Theorem (PROVED HERE)
*Let W contain V, with the same omega1, and let T be Souslin in W. Then K (the compactum of the same algebra in W) is ct.*
*Proof.* Let y be in cl Z. (a) *Z leaves y below a stage v.* The trace space below v is second countable; a countable Z_0 in Z has a dense set of traces. K \ {y} -> X_y is perfect, so the complements of the preimages of compact open sets are a base at y, and y is in cl Z_0. (a') *y is replaced at countably many stages only.* This happens for new points: a point of K_i in W which is not in V is never replaced. A clopen set of a later K_j differs from the preimage of one of K_i only above finitely many replaced points, so y has countable character. (b) *Otherwise* each x_i = y|i is in V; choose points z_v in Z, v < omega1, leaving y at increasing stages. Their labels are an uncountable set in T, hence dense above some u. For club many c each t in L_c n cone(u) has cofinally many labels of Z_c = {z_v : stage < c} below it. By 8.2 the points (x_c, r_c(t)) are in cl Z_c, and they are dense in {x_c} x 2^omega. So cl Z_c contains this whole fibre, *whatever m_c is*. By induction on i > c, cl Z_c contains in K_i everything above x_c: at a successor by the division of the points which left just before; at a limit i by the additional requirement at the end of 8.2, because all points which left the path at stages in [c,i) are in the closure. Hence y is in cl Z_c. QED
*Why the stops of section 4 disappear.* The value m_c of the path does no harm (as in 4.2), and the interference is allowed but bounded for each pair, by the choice of T. By an argument with Baire's theorem, one-step schemes with pairwise disjoint label sets always have isolated values as in 4.1; so interference has to be admitted. For a coherent T, or one with ccc square, 4.3 still stands, and I have no such K.
*Consequences.* (1) FP fails, for the relation of K, in each T-preserving extension of V. In particular the poset of file 4 destroys this T. (2) In each totally proper extension with T, SA fails. (3) In a countable support iteration from such a ground model, CH holds at each intermediate stage and the tree with its data is still there (if it is kept); so at *every* intermediate stage there is a K as in 8.3. No iterand which keeps T can treat it. So realisations of SA in cells 3 and 12 with "guess K, add a free sequence" need a tree of another kind.

### 8.4 Realisation: full trees
T is *full* if for different nodes u_0,...,u_n of one level the product of their cones is ccc.
**Proposition (PROVED HERE, with file 4, 3.1).** *CH, T full, K a ct compactum, d as in section 1. There is a totally proper poset which adds an uncountable free sequence to K and keeps some cone of T Souslin.*
*Proof.* Force U. If above some v no node forces a failure of (H), the poset of file 4 works for the tree cone(v). Otherwise there are t_0 and (y_t) as in 2.1. Take incompatible u, u' above t_0. Forcing with cone(u) adds a branch h, and the recursion in 2.2 along {y_t : t in h}, each countable part of which misses some b', gives an uncountable free sequence. The product of cone(u), cone(u') is a Souslin tree, also after the countably closed Q; so cone(u') is still Souslin. No reals are added. QED
**Exact stop for the iteration.** Each such stage uses a cone, and a later K may fail (H) everywhere inside the remaining cone. The remaining cones shrink; countably many stages are harmless, but omega1 many would give a branch through the last tree. With omega2 independent trees T_a, T_a added at stage a: if a stage l which guesses K_l kills a finite set of trees of index < l, the sets are disjoint, so by Fodor's theorem this happens at a nonstationary set of l only. But this set can still use up all the trees, and if one tree is declared untouchable the argument says nothing about it. *What is missing:* a tree which survives, or a proof that for a full tree the failure of (H) for K can be repaired by points outside the system (y_t).

### 8.5 Refutation in row 12 T
Let W satisfy ~SA by a space built *in W* with the tree of 8.1 (its data remain good, as long as T is Souslin). Only the treatment of d needs CH. If d = aleph1, then s = aleph1; let (G_i) be a splitting family and (h_i) a dominating family, increasing modulo finite, i < omega1. At a stage i of x one can divide d near x by all G_j, j < i, at once, for the integers n < h_i(k) in the k-th compact piece. This splits b if b is below h_i in the pieces of x = y|i.
**Exact stop:** the function which has to be dominated depends on b *and* on y|i; there is a good index for each i, but not necessarily one <= i. The parametrized diamond for d (MEMORY: Moore, Hrusak, Dzamonja) says just that for stationarily many i the guess at i is good.
**8.5.1 (PROVED HERE relative to this principle, as I remember it).** *If the parametrized diamond for the dominating number holds in W and T of 8.1 is Souslin in W, then SA fails in W.* I have not checked the definability which the principle asks for in detail. The principle is known to me from memory for many countable support iterations with d = aleph1. So such iterations starting from the tree of 8.1 do not realise SA in 12 T.
In 3 T, s > aleph1, so no splitting family of size aleph1 exists and this method gives nothing about the last model; only consequence (3) of 8.3 applies.
**B:** T5 of K is not shown, so 8.3 says nothing on B.

### 8.6 Log of the third round (`date`, UTC, 23 December 2026)
| Work | Before | After |
|---|---|---|
| Meant as realisation, became the analysis of 4.1, 4.2 and the first form of 8.2 | 05:42:47 | 05:47:57 |
| Refutation: 8.1-8.3, 8.5; the full trees of 8.4 were found at the end | 05:47:57 | 05:54:46 |
| Realisation: iteration in 8.4 | 05:54:46 | 05:56:58 |
| Realisation again (new trees from K), checking of 8.2, first writing | 05:56:58 | 05:58:33 |
| Correction of 8.3 (new points of K in W), writing | 05:58:33 | 05:59:20 |

**The 30 minutes are not reached on either side;** neither row may be entered as open or refuted on this basis. I stopped because I had no further idea which I could test, not because the time was up. No build.

**What to attack first:** the collisions at limit stages in 8.2 (points followed by y, that is m_c = r_c(t) for cofinally many c below i); the step (*) at limits in 8.1; 8.3 (b), limits.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
