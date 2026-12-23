# Referee report: Theorem R, Theorem 1 of `normality-3.md`, and `f-implies-hp.md`

Reader: a worker who wrote none of these files. N1 to N5 are `normality.md`, `normality-2.md`, ..., `normality-5.md`; C5, C6 are `normality-check-5.md`, `normality-check-6.md`. Nothing was run in Lean; library definitions were read. No literature search was made.

## 0. Errors first, and verdicts

**Part 1**
1. **Theorem R (C6, 7.2) is true, and I found no fatal mistake.** Four steps need more than the text has (section 1).
2. **Its method is narrower than C6, 7.3 suggests.** It needs unions of generic sequences which are conditions *whatever V[G_b] says at height e*. The library's tree poset R (`treePoset`) does not have this property: level e of a Souslin tree at a later stage may depend on the free colour, and a generic antichain which is good for one level e need not be good for another. So Theorem R does not reach the `_noTree` models.
3. **There is a better argument, which does.** Theorem S (section 2): change one bit at height e by an automorphism, and compare N[G] with N[G'] for **one** N in **one** universe V[G] = V[G']. All stages are common, so the error of N2, Theorem 5, cannot occur, and `IsPicIn` is applied literally at each stage. The price is that each iterand must be a function of the model V[G_b] alone. All iterands of the library's `_noTree` models are; the Q-set posets are not.
4. **Consequence: UC fails and Hp holds in all 12 power and all 9 plain `_noTree` models of `RealisedSouslinFree.lean`**, in `realised_noSouslin_cohen_power`, in N3, Theorem 1 (a), (b), and in N4, Theorem 1.

**Part 2.** No false statement and no gap in `f-implies-hp.md`. Two places need a sentence (section 6).

| Result | Verdict |
|---|---|
| C6 Theorem R (a) | CORRECT |
| C6 Theorem R (b): U, Add, Cohen, Sacks, Miller | CORRECT AFTER REPAIR (section 1) |
| C6 7.3, "one would need ... I did not check this" for R | settled by Theorem S |
| N3 Lemmas 2 to 6, F fails, no uncountable Q-set | CORRECT (with the additions in C6) |
| N3 Theorem 1 (a), (b), all of it, Hp included | CORRECT AFTER REPAIR (Theorem R or S for N2, Theorem 5) |
| N4 Theorem 1, Hp included (power T, plain T of 11, 11P, 12) | CORRECT AFTER REPAIR (Theorem S) |
| N2 Theorem 5, 5c, as stated | FALSE; true versions are Theorems S and E here |
| N2 Corollary 6 (a) | CORRECT AFTER REPAIR (Theorem S with swap (iii)) |
| N2 Corollary 6 (b), CH with SH | CORRECT AFTER REPAIR, *given* diamond at cofinally many stages (C5, Theorem A, whose proof of diamond I did not recheck) |
| f-implies-hp: (1.1)-(1.3), Lemmas 1, 2, 3, Theorem A | CORRECT |
| f-implies-hp: Lemma 4, Theorem B (K completely normal) | CORRECT |
| f-implies-hp: Theorem B (X normal, b > aleph1) | CORRECT AFTER REPAIR (order of choices) |
| f-implies-hp: Proposition 7, Lemma 8, Theorem B' | CORRECT |
| f-implies-hp: Lemma 5, Theorem C, Proposition 6 (i)-(iv) | CORRECT ((iii), (iv) given the cited theorems of N1 and Dow-Tall) |
| f-implies-hp: Theorem D, Corollary 9, Lemma 10 | CORRECT |
| f-implies-hp: Lemma 11, Theorems 12, 13, E, F | CORRECT |
| f-implies-hp: Proposition 14 | CORRECT AFTER REPAIR (one sentence) |

Everything in the second half of the table uses Gruenhage-Koszmider, Main Result (a), as a cited theorem.

## 1. Theorem R

### 1.1 What I checked, and the repairs
* *Reduction.* Let g < omega2 be a stage with the data (E0,c,Z) in V[G_g]. The tail is an iteration of the same kind over V[G_g], and E0 is stationary there because it is in the last model. x is taken after g.
* *e is in the club.* If q is N-generic, N[G] n omega1 = e, and C is unbounded in e by elementarity. The names r, C are in N. r(c(e,m)) is decided by a dense set in N, as c(e,m) is in N; e, c(e,.), Z(e,.) are ground objects. So phi depends on G n N only.
* *Lemma R1, successor.* Repair 1: {S : u(b) is a branch of S} is a filter, and is generic, because for S in the model and any tree T: either T is contained in S, or some node t of T is not in S, and then T_t is incompatible with S. This works for Sacks, Miller, Laver trees alike. The fusion has all T_s in K[H_b(u)], s on a front, so every branch is generic.
* *Lemma R1, limits.* b in N has a cofinal sequence of order type omega in N n b also when cf(b) = omega1 or b = omega2, and members of P_b n N have their supports in N. So all limits are treated in the same way. The choice of p_{n+1} depends on u|b_n and has countably many values, so the functions stay Borel.
* *Repair 2 (the equality G_b n N = H_b(u) at limits).* The text says "both are generic over N, so equal". That G_b n N is generic is what has to be shown. Argument: if r is in H_b(u), then r|b' is in G_{b'} for all b' in N n b. The set of conditions of P_b which are below r, or incompatible with r|b' at some b' < b, is dense, so G_b contains a member of it, which must be below r. Hence H_b(u) is contained in G_b n N. The other inclusion is in the text.
* *Repair 3 (Lemma R2).* For sequences u which do not obey t the iterands of J must be given some value, for instance the full forcing. That t'_b(u) can be taken inside t_b(u): each u obeying t' is generic over K* for J below j, and j forces that the sequence obeys t; for Cohen stages intersect the basic open sets.
* *Repair 4 (U at a stage b).* Different coordinates A of U in N[G_b] differ below e, so the union is a function on coordinates. At heights below e the members of the sequence are conditions; at e all but finitely many ladder points are high.
* *Freedom of the colour.* The functions t, s, H, t' are fixed in V before i is chosen. The value g_x(e) = i enters q only at coordinate x. It enters the later posets only through sets A with e in A or not (U), where high values serve both colours. Conditions of Cohen, Sacks, Miller forcing and Add are conditions absolutely. **Correct.**

### 1.2 Test against the Q-set posets
`BoundedQSet`: the conditions are partial functions on omega (coded by trees) which on each A_i, i < omega1, are almost equal to 1 or to 0 according to whether i is in Y or not; Y is named by the bookkeeping. Let Y be the set A of the proof.
* In Theorem R the step that fails is **"q(b) is a condition"**. t_b(u) would have to be the branch set of a tree which, on the infinite set A_e, is almost 1 if i = 1, and almost 0 if i = 0. No condition does both. If t_b is allowed to depend on i, then "i is used nowhere in t', s, H" fails, and phi may be decided differently for the two values of i.
* `FinitelyDecisive` is not enough to bring the counterexample back: in the library the coding poset is shown to be finitely decisive only in the trivial case (`codePoset_single`). In the nontrivial case it is not, see 3.2.

### 1.3 For which iterands the method of Theorem R works
Works: Laver forcing (prune to a tree in which every branch passes a front with parts in the dense set, by the rank argument; then fusion as for Miller), Mathias forcing (every infinite subset of a generic set is generic), wide trees (N4, Lemma 3 (4) gives fronts). For promise posets the branches of the fusion are not all generic, so Lemma R1 does not apply as it stands; use Theorem S or E. For R it does not work, see 0.2. **Theorem S covers all of these at once.**

## 2. Theorem S (one model, two generic filters)

**Setting.** P = (P_b, Q_b : b < omega2) is a countable-support iteration of proper posets such that every subset of omega1 in V[G] is in some V[G_g], g < omega2 (for instance if P has the aleph2-chain condition). Assume that for all large b < omega2:
* **(S1) Invariance.** Q_b, with its order, is a function of the model: it is defined in V[G_b] from b and parameters in V. So if G_b and G'_b are generic for P_b and V[G_b] = V[G'_b], then Q_b[G_b] = Q_b[G'_b].
* **(S2)** Q_b satisfies `IsPicIn` in V[G_b]: for countable elementary N1, N2 in H(theta) and an isomorphism h : N1 -> N2 with Q_b in N1, h(Q_b) = Q_b (and the same for the order), each p in Q_b n N1 has an N1-generic q <= p such that every v below q and a, a in Q_b n N1, is below h(a). (In the library h is not required to be the identity on N1 n N2; this matters here.)
* **(S3) Swaps.** For each g < omega2 there are x > g and a P_x-name A of a subset of omega1 such that, for each countable elementary N with g, x, A, p in N, p in P, e = N n omega1: some q in P_x below p|x forces that G_x is N-generic and that there is a P_x-generic G' with
 V[G'] = V[G_x], G' and G_x agree up to stage g, G' n N = G_x n N, and e is in exactly one of A[G_x], A[G'].

**Theorem S (PROVED HERE).** Then UC fails in V[G]. So Hp holds in V[G], and in every extension of V[G] which adds no omega1-sequences of ordinals.

*Proof.* Suppose that UC holds by data (E0,c,Z), and let g be a stage with the data in V[G_g]. Work over V[G_g]; so let the data be in V (the tail is an iteration of the same kind). Take x and A as in (S3). Some p forces that r and C are a function and a club as in UC for the set A n E0. Let N be a countable elementary submodel of some H(theta) with all this in N and e = N n omega1 in E0. Take q_x from (S3), G_x containing q_x, and G'_x.

*The second filter.* For b >= x the forcing P_b is P_x followed by the countable-support iteration of the Q_c, x <= c < b, computed in V[G_x] (proper posets: countable sets of ordinals of V[G_x] are covered by countable sets of V). By (S1) and recursion this tail is the same poset in V[G_x] = V[G'_x], whether it is computed from G_x or from G'_x. So if G_b = G_x * J, then G'_b = G'_x * J is generic for P_b, and V[G'_b] = V[G_b]. In terms of coordinates: a condition r is in G'_b iff r|x is in G'_x and r(c)[G'_c] is in G(c) for x <= c < b, where G(c) is the generic filter of coordinate c.

*Claim.* Let x <= a <= b be in N n (omega2+1). Let q_a in P_a, q_a|x = q_x, force that G_a n N is N-generic and G'_a n N = G_a n N, and let s be a P_a-name of a member of P_b n N with s|a in G_a. Then there is q_b in P_b with q_b|a = q_a which forces the same for b, and s in G_b.
*Proof, by induction on b.*
*Successor b = c+1.* We may assume a = c. Work in V[G_c]. N1 = N[G_c] and N2 = N[G'_c] are countable elementary submodels of H(theta) of V[G_c] = V[G'_c], with N1 n omega1 = e. A statement about names in N is decided by a member of G_c n N = G'_c n N. So h(t[G_c]) = t[G'_c], for names t in N, is a well-defined isomorphism of N1 with N2. By (S1) it fixes Q_c and its order. By (S2) there is q(c) below s(c)[G_c], N1-generic, which forces h[G(c) n N1] to be contained in G(c). As G(c) n N1 is N1-generic, its image is N2-generic, so it is all of G(c) n N2. For r in P_{c+1} n N we get: r is in G_{c+1} iff r|c is in G_c and r(c)[G_c] is in G(c), iff r|c is in G'_c and r(c)[G'_c] = h(r(c)[G_c]) is in G(c), iff r is in G'_{c+1}.
*Limit.* Let (b_n) be cofinal in N n b, b_0 = a, and (D_n) the dense sets of P_b in N. As usual choose names s_n for members of P_b n N, s_0 = s, s_{n+1} <= s_n in D_n, s_n|b_n in G_{b_n}, and q_{b_n} by induction with s_n|b_n in G_{b_n}. Let q_b be the union. All s_n are in G_b, so G_b n N is N-generic. A condition r in N has its support in N. So r is in G_b iff r|b_n is in G_{b_n} for all n (by the dense set in Repair 2 above), and the same for G'_b. As G_{b_n} n N = G'_{b_n} n N, the two traces are equal. QED (Claim)

*End.* Apply the claim with a = x, b = omega2, s = p. We get G and G', both generic for P over V, both containing p, with V[G] = V[G'] and G n N = G' n N. Then e is in C[G] and in C[G'], as both are N-generic. The values r(c(e,m)) are decided by members of G n N, so r[G] and r[G'] agree at all c(e,m). So the statement "r(c(e,m)) is in Z(e,m) for almost all m" has the same truth value for both. But e is in A for one of them and not for the other, and e is in E0. This contradicts p. QED

The last statement of the theorem: N2, Theorem 4 (i) (I checked it again: W, W' separate the points d_{g(e)}, compactness of C(a,n) gives r(a,n), and Z(e,m) = {i < e : y(e,m) in B_i}), and N2, Lemma 2.

**Test against the Q-set posets.** If the posets are given by a bookkeeping name Y, then (S1) fails: Y[G_b] and Y[G'_b] differ at e, so Q_b[G_b] is not Q_b[G'_b], and G' is not generic for P. If one tries to repair this by a canonical poset, the product over all Y contained in omega1, then (S1) holds and **(S2) fails**: take N[G_b], N[G'_b] and h; the coordinates Y and h(Y) = Y' agree below e and differ at e. A condition as in (S2) makes the generic reals of coordinates Y and Y' equal, and this real would be almost 1 and almost 0 on the infinite set A_e. The same happens for a sum over all Y.
**Test against U_w(E).** In the models of N1, Theorem 11, UC holds and the iterands U_E are canonical. There (S2) fails for models of height in E (N1 has `IsPicOff` only), and only those heights matter. Consistent. The poset U of N3 has (S2) at all heights.

### 2.1 Three kinds of swaps

**(i) Add(omega1,1) at a stage y.** x = y+1, A the generic set. q_x = an N-generic q_y, followed by the union s of a generic sequence for N[G_y] below p(y), which has domain e, with s(e) = 0 added. G' is obtained by changing the value at e. Members of N[G_y] n Add have domain below e, so the trace is the same.

**(ii) No special iterand.** Let x > g have cofinality omega1, (g_i : i < omega1) in N increasing, continuous and cofinal in x, g_0 > g. Suppose that for a fixed n and each limit i the iterand at the stage g_i + n has, in V[G_{g_i+n}], incompatible conditions c_0, c_1 and an isomorphism of a dense set below c_0 with a dense set below c_1 (chosen by definition from parameters, so that the names are in N). Let A = {i : c_1 is in G(g_i+n)}. Then sup(N n x) = g_e, conditions in N n P_x have support below g_e, and an N-generic q can be taken in P_{g_e}. Put c_0 at the coordinate g_e + n. The isomorphism gives G' (the later coordinates below x by (S1)), and the traces on N are not affected at all.
 This holds for Cohen and Sacks forcing (change the first bit), Miller and Laver forcing (exchange two first values), Mathias forcing (on the dense set of conditions which decide whether 0 is in the set, change this), Hechler forcing and narrow sets (on conditions with nonempty stem, exchange two first values), promises (change the first bit, and move the closed sets by the homeomorphism). So iterations of these need no Add(omega1,1).

**(iii) The tree poset R at a stage y at which there is a Souslin tree T closed under finite modifications** (T contained in 2^{<omega1}, normal; if t is in T and t' differs from t at finitely many places, dom t' = dom t, then t' is in T). x = y+1.
*Proof.* Work in W = V[G_y], G_y containing an N-generic q_y; N1 = N[G_y], T in N1, e = N1 n omega1. Conditions of R are pairs (a,F): a a countable set of pairwise unrelated nodes (S,s), S a Souslin tree; F a countable set of promises (closed upwards in height: each member (b,s) has members (c,t) with t above s, for all c >= b), some promise watching the tree of each node of a, and at some height above a every promise *spreads*: for every finite E it has a member at this height missing E and with no node above a node of a.
 (1) *If F spreads for a at height c, then at all heights d >= c.* Let E at height d be given and take a member s at height c, free from a, missing the projections of E to height c. A member t above s at height d misses E, and is free from a, as nodes of a have height at most c.
 (2) Let (a_n,F_n) be an N1-generic sequence below p(y), with a lower bound (LEAN: `exists_total_master`), and a, F the unions. Nodes of a have height below e. Since F spreads for the lower bound, it spreads for a at some height, so by (1) at all large heights. By genericity F contains a promise Z_T watching T (if no promise of a condition watches T, then the condition has no node in T, and {(c,{(T,t)}) : t in T_c} can be added).
 (3) Let c >= e be a height at which F spreads for a, and let z in T_c be such that (T,z) is in a member of Z_T free from a. Let y_i be z followed by i, of height c+1. Let sigma be the automorphism of T which changes the value at c of all nodes above y_0 or y_1 and fixes the other nodes. It is an involution and preserves heights. It acts on nodes (S,s) (trivially for S other than T), on promises and on R, as an automorphism.
 (4) For each Z in F choose at height c infinitely many pairwise disjoint members s_{Z,k}, free from a, not containing (T,z). For each of them the members of Z above it form a promise, which by LEAN `exists_spread` has at some height, so by (1) at all large heights, members missing any given finite set. Let d > c+1 be good for all these countably many promises and such that each node of T of height at most c+1 has infinitely many extensions at height d. Let u range over the nodes of T with e <= height(u) <= c+1 which are not above a node of a and not comparable with y_0. By a recursion of length omega choose t_{Z,k} in Z at height d above s_{Z,k}, and w_u above u at height d, so that (T,w_u) is in no t_{Z,k}. At each step finitely many nodes are avoided.
 (5) Let a' = a, (T,y_0) and all (T,w_u), and q* = (a', F u sigma[F]). This is a condition: the nodes are unrelated (w_u is not above y_0, as u and y_0 are not comparable; not above a node of a, as those have height below e; two w_u have the same height); the t_{Z,k} are free from a', and as they contain no node of T above z, sigma fixes them, so they are also members of sigma[Z]. For each Z they are pairwise disjoint, so both Z and sigma[Z] spread for a' at height d. So q* is below all (a_n,F_n).
 (6) sigma(q*) = (sigma[a'], sigma[F] u F) is also below all (a_n,F_n), since sigma fixes the nodes of a. So if H is generic with q* in H, then H' = sigma[H] is generic, V[G_y][H'] = V[G_y][H], and H n N1 = H' n N1 is the filter generated by the (a_n,F_n).
 (7) Let A be the set of i < omega1 such that among the nodes of T of height >= i in the generic antichain there is exactly one of least height, and its last value is 1 (its height being a successor). For i = e and H the nodes of height between e and c+1 are: a node (T,v) of this kind is not above a node of a; if it is comparable with y_0 it is y_0; otherwise it is some u, and is related to w_u. So the only one is y_0, and e is not in A[H]. Applying sigma, for H' it is y_1, and e is in A[H']. QED

*Where such T exist.* Under diamond: at a limit level e choose one branch b through T_{<e} all of whose finite modifications pass above members of the guessed antichain A_e (treat the finite modifications one after the other; T_{<e} is closed under them), and let T_e be the set of finite modifications of b. Every node of T_{<e} has an extension there, since two nodes of the same height differ at finitely many places. So T is Souslin by the usual argument, normal, and closed under finite modifications.
*Stages with diamond.* By N2, Lemma 5b, which I checked: if cf(y') = omega1 and there are cofinally many nontrivial iterands below y', diamond holds in V[G_{y'}] (the bits at coordinates g_e + n code X n e; X n e is in V[G_{g_e}], because the conditions of N have supports below g_e). *One more iterand.* Let W satisfy diamond, B a proper poset of size at most aleph1 (coded on omega1). Then W[B] satisfies diamond: guess names coded as subsets of omega1, and evaluate the guesses in W[B]; an N-generic condition at a guessing height e gives the right value. Finitely decisive posets keep Souslin trees (LEAN), so T itself stays.

## 3. A second proof for posets of the Sacks type (Theorem E)

This is independent of Theorems R and S, needs no invariance, and allows bookkeeping.

**(E)** for Q: for each countable elementary N with Q in N, each p in Q n N and each countable family of sets D_n contained in Q n N, **not necessarily in N**, dense in Q n N, there is q <= p which forces that G meets every D_n.

Cohen forcing has (E); Add(omega1,1) by a sequence; Sacks and Miller forcing by fusion, since each T_s is extended to a member of D_n inside N; finitely decisive posets by definition (thin posets and promises).

**Lemma 3.1.** Countable-support iterations keep (E). *Proof.* For D dense in P_b n N, p' in P_b n N and a in N n b let D(p',a) be the set of r|a, r in D, r <= p', together with all s in P_a n N incompatible with p'|a. It is dense in P_a n N. Close the given countable family, and the sets D n N for D in N, under this operation. By induction as in the Claim of section 2, extend q_a, which forces G_a to meet all sets of the family belonging to a, to q_b. *Successor:* in V[G_c] the sets {r(c)[G_c] : r in D, r|c in G_c} are dense in Q_c n N[G_c], because G_c meets the D(p',c); use (E) in V[G_c]. *Limit:* s_{n+1} <= s_n in D_n with s_{n+1}|b_n in G_{b_n} exists because G_{b_n} meets D_n(s_n,b_n). QED

**Theorem E (PROVED HERE).** If P is a countable-support iteration of length omega2 with the aleph2-chain condition, whose iterands are nontrivial, proper and have (E), then UC fails in V[G], and Hp holds.
*Proof.* Let the data be in V. Let x have cofinality omega1, A = {i : c_1 in G(g_i)} as in 2.1 (ii) (two incompatible conditions are enough here). Let p force that r, C are as in UC for A n E0, and N, e as before.
*Case 1: some p' <= p in N and some m0 are such that no r' <= p' in N forces r(c(e,m)) outside Z(e,m) for any m >= m0.* Then every N-generic condition below p' forces r(c(e,m)) in Z(e,m) for m >= m0. Take one with c_0 at the coordinate g_e, so that e is not in A: contradiction.
*Case 2: otherwise* the sets D_m0 of the conditions r' in N which force r(c(e,m)) outside Z(e,m) for some m >= m0 are dense in P n N below p. By Lemma 3.1 there is q below p meeting all of them and all dense sets of N, with c_1 at the coordinate g_e, so that e is in A: contradiction. QED

**3.2 Test.** The coding poset of the Q-set does not have (E): the set of the conditions in N which take the wrong value somewhere on A_e beyond m is dense in N (conditions in N have a domain almost disjoint from some B_i, i < e, hence from A_e), and meeting all these sets contradicts the colour of e. In Case 2 this is exactly what one would need. In Case 1 nothing about the iterands is used except properness, so all the strength is in Case 2.
Laver, Mathias and Hechler forcing do not have (E) (they add dominating reals), nor do R (it destroys Souslin trees) and U (the control at the ladder points is lost). For these use Theorem S.

## 4. The models

**(S1) and (S2) in the library.** `Supplies` describes the iterand as a poset computed from the carrier of the preceding extension: `Q = laverPoset N.carrier`, and in the same way miller, sacks, mathias, `fmPoset` (big families), `promisePoset`, `orderPoset N.carrier (aleph1In M.carrier)` (R); for Cohen, Hechler, narrow sets and wide trees `Q = D.poset h` with a ground-model definition D (`Bounded.supplies_spec`, `niceSpec`). `alternate` and `limitMix` choose by a set of stages in the ground model. So (S1) holds. (S2) is `allPic_souslinFree` with the hypothesis on A in each theorem. The aleph2-chain condition is `AllPic.aleph2CC`.

**Theorem 4.1 (PROVED HERE).** UC fails and Hp holds in
(a) the models of N3, Theorem 1 (a), (b) (swap (i));
(b) the models of N4, Theorem 1 (swap (i); promises and wide trees are the canonical posets `promiseSpec`, `wideSpec`);
(c) the 12 power models `realised_<name>_noTree_power`, name = mathias_cohen, mathias, miller, filterMiller, laver, hechler, narrow, noPartition, noPartition_uniformity, bigFamilies_cohen, sacks, partition_uniformity;
(d) the 9 plain models `realised_<name>_noTree` (all these names except mathias_cohen, hechler, narrow);
(e) `realised_noSouslin_cohen_power`.
*Proof.* (c), (e): even stages use A, and limit ordinals are even; odd stages use R. Let y' have cofinality omega1 and y = y'+1. Diamond holds in V[G_{y'}]. The poset A at y' has hereditarily countable conditions, so size at most aleph1 there (diamond gives CH), except for promises, which are finitely decisive. So there is a tree T as in 2.1 (iii) at stage y, and R is the iterand there. Use swap (iii) and Theorem S. (d): the models are obtained by collapsing 2^aleph1 to aleph2 with conditions of size aleph1, closed under omega1-sequences, so no omega1-sequences are added; use the last statement of Theorem S. QED

So the answer to "for which of the 12 and 9" is: **for all of them.** For Laver, Mathias, big-family Miller, wide trees and promise posets there is no difference; what counts is (S1) and (S2).
**Not covered by Theorem S:** iterations with bookkeeping: Q-set posets, thin posets for named families (`PartitionForcing/Different`, but these have (E), so Theorem E applies if all iterands do), Souslin trees as iterands (`treeStage`).
*CH with SH* (`realised_continuumHypothesis_souslinHypothesis`): R at all stages; Theorem S with swap (iii) gives ~UC and Hp as soon as diamond holds at cofinally many stages below omega2. C5, Theorem A, proves diamond at every stage without using N2, Theorem 5c. I did not recheck that part.

## 5. The rest of Theorem 1 of N3

I reconstructed Lemmas 2 to 6 and agree with C6. Points where I tried to break it:
* *Lemma 6 for U, Case 1.* r(s,b) may pass b with any value. From height h_e(i-1)+1 up to below h_e(i+1) the only ladder point is h_e(i), and it has the colours of e in all entered coordinates. So the requirement at e survives.
* *Lemma 6, Case 2.* q_{n,sigma_i} is defined from sigma_i and data in M. e satisfies the colour condition, so "e not in B*(sigma_i)" does say that no r below q_{n,sigma_i} in the whole of U forces e into B(sigma_i).
* *Why U does not separate the system although it normalises every A.* The colours of e in the entered coordinates are finitely many bits at each step, and B* contains them. A separating function would have to serve all A at once.
* *Laver, Mathias, Hechler.* The lemma is not claimed for them, and rightly: a dominating real defeats goodness.
* *Q-sets.* (a) CH holds, so 2^aleph1 > c. (b) power rows: 2^aleph1 = aleph3 > c = aleph2. Plain rows: the collapse adds no subsets of a set of size aleph1 and no reals.
* *Seven rows* (CH T; power T and plain T of 8, 10, 12P), and with N4 thirteen: (F,Hp) = (0,1) is restored in all.

## 6. `f-implies-hp.md`

I went through all proofs. (The file was edited while I read; the principle LB is now called LU. I read section 5 again in the new version; for the other sections my reading is of the version of that time.) What follows are only the repairs and the points where I tried to find a mistake.
* **Lemma 2.** The sets G_a, B0(a,n), H(a,n) are fixed before A; A is defined by recursion because h(e,m) < e <= b(e); W, W', B(a,n) are chosen after A, and a club depending on A is lost, which is harmless as E is stationary. y'(e,m) is in C(a,n) by (1.1) and on the same side of B(a,n) as y(e,m) by (1.2). Both cases contradict the definition of A. F is not used. Correct.
* **Theorem A.** cl b n C n L_r is compact and misses L_{r+1}, so it is a compact metrizable set in M_e, hence contained in K_e. Correct.
* **Theorem B, case b > aleph1: repair.** The points y(e,m) of countable character must be chosen *before* Lemma 2 is used, since the traces of new points could lie in L_{r+1}. This is possible: V_e n S_r is open in L_r, so the points at which L_r has countable character are dense in it; d_{b(e)} is in the closure of the set of these points, and K is Frechet-Urysohn. Then drop finitely many m or pass to Case 1, and shrink the bases into Q(e,m). The sets u_j(e,m) are open in L_r.
* **Proposition 7.** The replacement of y(e,m) by its image under r_{delta(b)} keeps it in O'_a, because a < e <= delta(b) and O'_a depends on coordinates below e; it is not d_b, because O'_a contains no point of D except d_a. Correct.
* **Lemma 5.** The B_i with e' = g_{i+1} are included, limit points of C are the good tips, and the ladder of a good tip meets each interval in a finite set. All five combinations of tips are treated. LU is applied to the ladders formed by the g_i, after A is given; this is allowed, since LU is for all ladder systems. Correct.
* **Proposition 6 (ii).** The statement about e holds with probability 1 for each single e, and that is enough. The names h_e, f_e may use uncountably many random reals in all, but countably many for each e. Correct.
* **Theorem D, Corollary 9.** A nonempty K* without isolated points cannot occur in a scattered K, as K* is closed. Correct.
* **Theorem 12.** The critical step is (5). In a conflict (a,x,b,y), a < b, the index y is always in Y_b, so k_b = i_b there for every n, and only x may be outside. If x is not in Q_a, the integer n = v_a(x) is below m, and (3) for this n puts y into the finite set f(b). The set f(b) uses the q_n with n < m only, so it is finite. The dependence of n on x does no harm. (Sb) follows from b = aleph1 as stated. Correct.
* **Theorem 13.** The sets A_a form a discrete family of compact sets, and all pieces are disjoint from L. In step (1) X \ C is a neighbourhood of A_b. Correct. *Theorem F (ii):* Theorem E is applied to the compactum K*, which is completely normal. Correct.
* **Proposition 14: repair.** The points z = r_e(y(e,m)) are in X by (1.1), so each lies in some {o_a > 1/(n+2)} with (a,n) in J; hence, for e in the club, e is in A iff infinitely many of them lie in B_A(a,n) for some such (a,n). So B_A determines A n E' up to a nonstationary set. J is countable, so there are aleph1^omega functions B_A.
* *Compatibility with Part 1.* In the models of Theorem 4.1 Hp holds without F, so nothing in this file is contradicted. In the models of N1 where Hp fails, F fails.

## 7. For a formalisation

Theorem S needs little beyond the library: (1) `Frame`/`exists_master` for the pair N[G_b], N[G'_b] in one extension in place of two ground submodels: the successor step is `IsPicIn` as it stands; (2) the second generic filter: if two generic filters at stage x give the same extension and all iterands are functions of the carrier, the tail filter is generic over both; (3) one swap; for the models with R this is 2.1 (iii), with `exists_total_master` and `exists_spread`, and a Souslin tree closed under finite modifications from diamond at stages of cofinality omega1; (4) UC and N2, Theorem 4 (i). For models with Cohen, Sacks, Miller, Laver iterands at limit stages swap (ii) avoids (3)'s trees altogether, also when R is present, since limits are A-stages.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
