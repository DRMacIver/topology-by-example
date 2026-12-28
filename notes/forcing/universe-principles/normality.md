# F and Hp

F: every normal first countable T1 space is aleph1-collectionwise Hausdorff (aleph1-cwH).
Hp: every completely normal Corson compactum is hereditarily paracompact.

Labels: PROVED HERE = a paper proof in this file, not formalised; PUBLISHED (read) = I read the statement in the paper, and the
proof only where section 11 says so; LEAN = the named declaration. CONDITIONAL and GUESS mean what they say. LEAD = needs an axiom or a model which is not in Lean, so it does not count as realised.
The properties of a universe are written with their codes: E (no uncountable Q-set), O (Souslin's hypothesis), Co (MA(aleph1)),
Hu (b > aleph1), X (2^aleph1 > c), BN (CH).

## 1. Values

Both properties are settled in every library model.

| Models | F | Hp | Reason |
|---|:-:|:-:|---|
| 1 | yes | yes | LEAN: diamond for stationary systems. Also F+ by Theorem 3, or by diamond* (Taylor, Cor. 4.6) |
| 2, 3, 5b | yes | yes | F+, Theorem A(1), Cohen reals |
| 9, 9a, 9b, 9c, 9d, 9e | yes | yes | F+, Theorem A(1), random reals. For 9 also Taylor, Thm 5.1 |
| A, 11, 13, B, A1, 11a, 13a, B1 | yes | yes | F+, Theorem A(2), iterations of random, Laver, Miller, Sacks forcing |
| 5a, 7b | yes | yes | F+, Theorem B |
| 4, 6, 8, 10, 12 | no | yes | F: uncountable Q-set. Hp: MA(aleph1), Gruenhage-Koszmider (c) |
| 6b, 7a | no | no | F: uncountable Q-set. Hp: Souslin tree and uncountable Q-set, Theorem E. LEAN: `CorsonAnswers.op4813` |

On the library models F agrees with E. This is not a ZFC equivalence (section 5).

## 2. The hypothesis F+ and its combinatorial form

**F+**: every normal T1 space in which points have character at most aleph1 is aleph1-cwH. Trivially F+ => F.

**Combinatorial form (PROVED HERE).** Let k be omega (for F) or omega1 (for F+). A *k-system* is a directed index set of size at most k
and sets N(a,i) (a < omega1) of subsets of a set Z, decreasing in i, such that for a =/= b some N(a,i), N(b,j) are disjoint.
It is *normalised* if for each A there is p, from omega1 to the indices, with N(a,p(a)) and N(b,p(b)) disjoint whenever a in A, b not in A. It is
*separated* if one p works for all a =/= b. Then F (F+) holds iff every normalised omega-system (omega1-system) is separated.
*Proof.* Given a normal space and a closed discrete D = {d_a}, take neighbourhood bases. All subsets of D are closed, so the system is normalised.
Conversely let X = omega1 u Z with the points of Z isolated and {a} u N(a,i) as neighbourhoods of a. Replace Z by Z x omega and the
index set by its product with omega, so that the N(a,i) have empty intersection. Then X is T1 with the right character. Given disjoint closed sets H, K, separate
H n omega1 from omega1 \ H by some p, shrink these neighbourhoods to miss K, respectively H, and add the isolated points of H and K. So X is normal,
omega1 is closed discrete in X, and it is separated iff the system is. Only pairs matter, so Z can be the set of triples ({a,b},i,j) with N(a,i) meeting N(b,j). QED

So F and F+ are statements about relations on sets of size aleph1. For omega-systems with such Z the space X is a metacompact Moore space, so F is equivalent to:
every normal metacompact Moore space of size aleph1 consisting of a closed discrete set and isolated points is metrizable.

**Stationary reduction (standard; also in the Lean file).** Suppose that a system comes from a normal X and is not separated. For p: omega1 -> k put
 S(p) = {delta : some g >= delta has d_g in cl U_{b<delta} N(b,p(b))}.
Then S(p) is stationary. Otherwise take a club C missing it. For g in a block [delta,delta') of C choose a neighbourhood inside N(g,p(g)) which misses
U_{b<delta} N(b,p(b)), and separate the countable block by normality. These neighbourhoods separate D.
Note that S(p) n (alpha+1) depends only on p|alpha.

**Theorem 3 (PROVED HERE).** Diamond for stationary systems at aleph1 implies F+.
The principle says: if T assigns to each f on omega1 a stationary set T(f), and T(f) n (alpha+1) depends only on f|alpha, then there are guesses f_alpha such
that for every f the set {alpha in T(f) : f|alpha = f_alpha} is stationary.
*Proof.* Suppose that a normalised omega1-system is not separated. Let f code a pair (A,p) and T(f) = S(p). Let (A_alpha,p_alpha) be the guesses, and let
g(alpha) >= alpha be least with d_{g(alpha)} in cl U_{b<alpha} N(b,p_alpha(b)), if there is one. Let C be a club closed under g. For alpha < beta in C we have
g(alpha) < beta <= g(beta), so g is injective on C. Hence there is a set A with
 g(alpha) in A iff d_{g(alpha)} is not in cl U_{b in A_alpha} N(b,p_alpha(b)), for alpha in C where g is defined.
Let p normalise A, and take alpha in C n S(p) at which (A,p) is guessed. The point d_{g(alpha)} is in the closure of the union over A n alpha or over alpha \ A.
In the first case g(alpha) is in A, since p normalises A, and in the second it is not. This contradicts the choice of A. QED

## 3. F+ => Hp

**Lemma 1 (PROVED HERE).** F+ implies that every normal locally compact Hausdorff space X is aleph1-cwH.
*Proof.* Let D = {d_a : a < omega1} be closed discrete. Choose continuous u_a : X -> [0,1] with u_a(d_a) > 0 such that U_a = {u_a > 0} has compact closure and
U_a n D = {d_a}. Let v : X -> [0,1] be continuous, 1 on D and 0 off the union of the U_a. Put K_a = {v >= 1/2} n {u_b = 0 for all b =/= a}. Each point of {v >= 1/2} is in some
U_b, so K_a is a closed subset of X contained in U_a, hence compact, and d_a is in K_a. The family (K_a) is discrete: {v < 1/2} misses all of it and U_b meets only K_b. By compactness K_a
has a neighbourhood base of size at most aleph1, as it is an intersection of aleph1 zero sets inside a compact neighbourhood. Let Y be X with each K_a collapsed to a point and
all other points isolated. It is T1 of character at most aleph1, and normal because unions of subfamilies of (K_a) are closed in X. By F+ the collapsed points are
separated in Y, and so the K_a are separated in X. QED

**Theorem (Gruenhage-Koszmider, Fund. Math. 149 (1996) 275-285, Main Result; PUBLISHED, read).**
(a) Normal locally compact metalindelof aleph1-cwH spaces are paracompact.
(c) MA(aleph1) implies that normal locally compact metalindelof spaces are paracompact. (d) p > aleph1 implies this for metacompact spaces.

**Corollary 2.** F+ => Hp, and MA(aleph1) => Hp.
*Proof.* An open subspace of a completely normal Corson compactum is normal, locally compact and metalindelof (LEAN `corsonCompact_hereditarilyMetaLindelof`). It is
paracompact by Lemma 1 and (a), or by (c). A space whose open subspaces are paracompact is hereditarily paracompact. QED

By Theorem 3, diamond for stationary systems at aleph1 alone gives Hp. For F => Hp see section 10, D: the sets K_a have character aleph1.

## 4. Extensions satisfying F+ or F (PROVED HERE)

Let W[G] be an extension preserving omega1, and let E in W be a system with aleph1 indices at most.

**Key lemma.** Suppose there is in W[G] a set A such that for every countable elementary submodel M* of
(H(theta)^{W[G]}, H(theta)^W, G, ...) and every g in omega1 \ M* there is a W-generic G' with W[G'] = W[G], G' n M* = G n M*, and A(g) =/= A'(g), where A and A' are the
values of one name. Then in W[G] the system E is not both normalised and unseparated.
*Proof.* Suppose it is. Let p normalise A, let c in G force this, and put everything in M* with delta = M* n omega1 in S(p). Let g >= delta be least with d_g in
cl U_{b<delta} N(b,p(b)). Then d_g is in the closure of the union over A n delta, and g is in A, or over delta \ A, and g is not in A. The values p(b), A(b) for b < delta are
decided by members of G n M* = G' n M*. So the values p', A' for G' agree with p, A below delta. As E is in W, G' gives the same point g on the same side. Since c is in G',
p' normalises A'. So A'(g) = A(g), a contradiction. QED

**Theorem A.** F+ holds in V[G] in the following cases, over any V.
(1) G adds at least aleph2 Cohen or random reals by the usual product or measure algebra.
(2) G is generic for an iteration of length omega2, with finite or countable supports, whose iterands are posets of reals defined by formulas with parameters in V. Moreover omega1 is preserved,
each set of size aleph1 appears at an earlier stage, and at cofinally many stages the iterand has a definable involution on a dense part which changes a bit of the generic real.
*Proof.* (1) E lies in an extension W by aleph1 coordinates. Let A(g) be the first bit of the g-th remaining real. Conditions in M* have support inside M*, so the
automorphism flipping that bit fixes them if g is not in M*.
(2) Let E be in W = V[G_alpha], let xi_g (g < omega1) be distinct suitable stages after alpha, and let A(g) be the bit at xi_g. Fix g not in M* and write xi = xi_g. Define automorphisms pi_eta of the completions of P_eta
by recursion: the identity for eta <= xi; at xi+1 apply the involution to the last coordinate; for eta > xi let pi_{eta+1}(c) be pi_eta(c|eta) followed by the name pi_eta(c(eta)). The iterand at eta is defined
from parameters in V, so its name is invariant and this is a condition. Supports do not change, so the pi_eta fit together at limits. Hence G' = pi[G] is V-generic and V[G'] = V[G]. It agrees with G up to
stage xi, and at each later stage the two filters on the iterand are the same, by definition of pi. We show by induction on eta in M* that G_eta and G'_eta have the same members in M*. A condition c in M* has countable support, so its support is
contained in M* and omits xi. It is in the filter iff each c(eta), evaluated at stage eta, is in the filter of that stage. Each digit of the real named by c(eta) is decided by a member of G_eta n M*, so c(eta) has the same value for both. Apply the key lemma. QED
Involutions: random and Sacks, flip the first bit; Miller and Laver (trees of all finite sequences), exchange 2k and 2k+1 at the first coordinate; Hechler, the same, on conditions with nonempty stem;
Mathias and big families, x -> x \triangle {0}, on conditions which decide whether 0 is in the generic set and have an element greater than 0 in the stem.
*Models A and A1.* There the iterand is a copy on omega1 of random forcing given by an enumeration. By induction on the stage this iteration is forcing equivalent to the finite-support iteration of random forcing as defined in each stage, to which (2) applies.

**Theorem B.** Let V0 = V[H], H generic for Add(omega1,mu), mu >= aleph3, over a model V of GCH. In V0 let P preserve omega1, have the aleph2-chain condition, and have a dense set of size at most aleph2.
Then F+ holds in V0[G], G generic for P. (For P trivial, mu >= aleph2 is enough.)
*Proof.* The dense set is coded by a subset of omega2, so it lies in V[H|J] with |J| = aleph2, and V0[G] is the extension of V[H|J] by the product of P with Add(omega1, mu \ J) of V. A system E of size
aleph1 depends on G and aleph1 more coordinates. Take a coordinate j outside all these and A(g) = H_j(g). Conditions in M* have countable domains contained in M*, so changing H_j(g) for g not in M* does not affect them. QED
I use this only for P trivial (5a) and for finite-support ccc iterations of length omega2 whose iterands have size at most aleph2 (7b, and cell 3, power T), where the conditions form such a set.
*Countable supports.* The theorem also applies to a countable-support iteration P of length omega2, over CH, of proper posets of size at most aleph1, since P has a dense set of size aleph2. *Proof.* For eta < omega2 the completion of P_eta has a dense set D_eta of size aleph1, by induction on eta. Successor: a name for an element of the iterand can be read, below a dense set of conditions, from countably many members of D_eta, and aleph1^aleph0 = aleph1.
Limit: for a condition c take a countable elementary N containing c and the iteration. The Boolean value of "G n N is N-generic and contains c" is not 0 (properness), lies below c, and depends only on the transitive collapse of N, the image of c, and the embedding of the union of the D_xi n N, xi < eta; there are aleph1 such data. At omega2 every support is bounded, so the union of the D_eta is dense in P. QED

**Theorem C (Souslin trees).** Forcing with any Souslin tree S gives F. PUBLISHED (read): Larson-Tall, Fund. Math. 210 (2010) 285-300, Lemma 14 of the preprint.
*Proof.* Let E name a normalised unseparated omega-system. Choose an increasing z : omega1 -> omega1 in V, z(g) >= g, such that nodes of level z(g) decide E restricted to
(g+1) x omega. Let A(g) say whether the generic branch goes to the first successor of its node at level z(g). Take M* with delta in S(p). The branch below delta decides p|delta and A|delta, so its
node at level z(g) decides the point g of the key lemma and the side on which it falls, hence A(g). But both successors are possible. QED
This does not give F+: neighbourhoods with omega1 many indices are not decided at a countable level.

**Theorem D.** Forcing which adds no omega1-sequences of ordinals keeps F and F+, by section 2. So a power row passes them to the plain row of the same cell.

### Killing all Souslin trees and then adding a branch

The poset R of `universe-combinations.md` destroys all Souslin trees, so Theorem C cannot be used after it. The following variant keeps one coherent tree S and
destroys every tree that would be Souslin after forcing with S. Then S is used as the last step.

**Setting.** CH holds, and S is a coherent Souslin tree of functions from countable ordinals to omega, closed under finite modifications, with infinitely many successors at each node. If b is a generic branch and s' in S has the height of some s in b, then exchanging s for s' in b
gives a branch b' with V[b'] = V[b]. A *suitable name* T has a root s_T in S which forces T to be a normal Souslin tree of countable binary sequences closed under restriction, and nodes of S of height alpha above s_T
decide T n 2^alpha. Every S-name for a Souslin tree reduces to a suitable one, by inserting nonbranching levels. We code T as the set of pairs (s,t) with s forcing t in T. A *node* is a triple (T,s,t) with s >= s_T, s forcing t in T, and s, t of the same height. Nodes of the same T are ordered in both coordinates.
They form the tree of S * T. **If a is an antichain of nodes of T, then {t : (T,s,t) in a, s in b} is an antichain of T** for each branch b.

**The poset R_S.** In V[b], a *promise* is a set Z of finite sets of nodes, each of one height, such that each member has members of Z above it at all greater heights. ("w' is above w" means that each node of w' is above one of w.) A set w is *free* for a
if no node of w is above a node of a. Z *spreads over* a at alpha if for each finite set e of nodes some w in Z of height alpha is disjoint from e and free for a. A condition is (a,F), where a is a countable antichain of nodes,
F is a countable set of pairs (y,Z) with y in S forcing Z to be a promise, and

* there is alpha above the heights of a with y forcing that Z spreads over a at alpha, for all (y,Z) in F;
* if a has a node of T, then some (s_T,Z) in F is such that each member of Z is forced to have a node (T,b|beta,t).

The order is reverse inclusion. The tree S is a fixed coordinate of the largest element, so every submodel containing the poset contains S. For the promise consisting of all {(T,b|beta,t)} the second clause is clear.

**Lemma 4.** (i) Spreading passes to greater heights. (ii) In V[b] each nonempty promise Z spreads over the empty set at some height.
(iii) Below each condition, for each T, s >= s_T and beta, there is a condition with a node (T,s',t), s' >= s, of height above beta.
*Proof.* (i) Restrict e to alpha, leaving out nodes whose restriction falls below s_T, choose w there, and go up. (ii) Let M' contain Z and b, with height eps. Let w be in Z n M' and let (T,s',t') be a node of height eps, T in M'. The branch b' through s' got from b is in
M', and V[b'] = V[b], so T evaluated by b' is Souslin in V[b]. The nodes t of this tree such that some member of Z above w, of the height of t, omits (T,b'|ht(t),t) form an open set. It is dense, since t has
infinitely many extensions at some height and a finite set omits one. So t' extends such a t in M'. Repeating this for the finitely many nodes of e whose tree occurs in w, and then going up to eps, we miss e.
(iii) If a has no node of T add the promise above, all of whose members are free for a. Then extend s to a node of S at the height of spreading, let b pass through it, and add a node of a free member. Freeness keeps a an antichain, and spreading for e together with the new node
keeps the first clause. QED

**Lemma 5.** Let M be a countable elementary submodel of height delta, s in S of height delta, D in M dense open in R_S x S, (a,F) in M a condition, and B a finite set of branches of length delta of trees of nodes with
T in M, whose S-coordinates are nodes of S of height delta, free for a. Then there is (q,x) in D n M with q <= (a,F), x < s and B free for q.
*Proof.* Let b be generic through s, and D_b = {q : (q,x) in D for some x in b}, which is dense in R_S. M[b] is elementary, M[b] n V = M, and b|delta = s. Suppose that the lemma fails, and take alpha0 < delta above the heights of a. Let Bad be the set of w
of heights beta >= alpha0 above B|alpha0, such that no q <= (a,F) in D_b with nodes of height at most beta has w free for it. Bad is closed under restriction, and by elementarity it contains B|beta for all beta in [alpha0,delta).
Let Z be the set of members of Bad which have members of Bad above them at all greater heights. As w has only countably many finite sets above it at each height, Z is a promise, and B|alpha0 is in Z
by elementarity. All members of Z are free for a. Some y in b n M forces all this for a name of Z in M, so (a, F u {(y,Z)}) is a condition by Lemma 4 (ii), (i). By density some q in D_b is below it. Z spreads over the first coordinate of q at some height above its nodes.
This gives w in Bad which is free for q, a contradiction. QED

**Proposition 6.** (i) For each M as above and p in M there is q <= p such that q is a lower bound of a sequence in M meeting all dense sets in M. So R_S is proper and adds no new countable sequences of ordinals.
(ii) R_S keeps S Souslin. (iii) After R_S, S forces that no suitable name of the ground model is Souslin.
(iv) If K1, K2 are isomorphic submodels, by an isomorphism which is the identity on their intersection, one lower bound serves for a sequence in K1 and its image.
*Proof.* Let alpha* >= delta be such that nodes of S of height alpha* decide which finite sets of nodes with trees in M belong to level delta of each promise named in M. This exists as S is omega-distributive. Build p_n = (a_n,F_n) in M and finite sets B_n as in Lemma 5, free for a_n. Treat all pairs of a dense open D in M and an
s of height delta. Also, for each (y,Z) in some F_n and each s+ >= y of height alpha*, choose infinitely often a w which s+ forces to be in level delta of Z, disjoint from B_n and free for a_n, and put it into B_{n+1}. It exists because Z spreads at a height in M, at which we find a member in M[b]
and go up. The unions of the a_n and of the F_n form a condition, which spreads at height delta. This is (i). For (ii), a maximal antichain of S named in M gives dense open sets in M, so q forces each s of height delta to be above an element of it in M. So it is countable. (iii) follows from Lemma 4 (iii) and the remark on antichains.
For (iv), let alpha* also decide the promises named in K2. The isomorphism h fixes the poset, hence S, and it is the identity on hereditarily countable members of K1. A tree is coded by a set of hereditarily countable pairs, so if T and h(T) are both in K1 then h(T) = T. In addition choose members of level delta of the promises h(Z), disjoint from h(B_n) and free for h(a_n), and put their preimages, which are branches as in Lemma 5, into B_{n+1}. So h(a_n) and
a_n have the same nodes of it. Hence the union of both sequences is a condition. QED

**Theorem 7.** F holds in some model of every **power S** and **plain S** row outside cell 2.
*Proof.* Cells 6 and 9 are in Theorem A(1), and plain S of cells 1 and 5 in Theorem C. For the other thirteen cells start with CH, diamond and 2^aleph1 = aleph3, and take the iteration given in `universe-combinations.md` for the power S row with
R_S in place of R. At a stage N the iterand is R_S computed in N if omega1 is preserved, CH holds and S is Souslin in N, and the trivial poset otherwise.
*Values.* The Lean proofs of these rows use four facts about R (text search by the referee): the isomorphism condition `IsPicIn`, total properness and its consequences, definability of the iterand, and that R destroys Souslin trees. R_S has the first by Proposition 6 (iv), the second by (i), and is definable from S. So
c = aleph2 < 2^aleph1, the aleph2-chain condition, CH at earlier stages, the five cardinals, Borel's conjecture and the partitions come out as for R.
*S survives.* The iteration theorem is LEAN (`souslin_of_steps`). Single steps are LEAN for Mathias, Laver, Miller, wide trees, big families and the finitely decisive posets, among them the partition promises. Cohen forcing is countable. Hechler forcing and the narrow-set poset are sigma-centred.
For R_S use Proposition 6 (ii). For Sacks forcing the step follows by fusion, with finitely many values at each step (LEAN has only the pure iteration).
*Souslin's hypothesis after S.* An S-name for a Souslin tree is coded by a set of size aleph1, so it is in some stage. It is forced to be Souslin over that stage, as omega1 is preserved later, and it reduces to a suitable name. The next R_S adds, by Lemma 4 (iii) and density in S, nodes of unboundedly many heights with first coordinate in the branch.
So S forces an uncountable antichain. Hence at the last stage S is Souslin and forces that there is no Souslin tree.
*Forcing with S.* F holds by Theorem C. By `Forcing/SouslinExtension`, which treats any single binary Souslin tree, there is no uncountable Q-set, t = aleph1, and c, 2^aleph1, the five cardinals, Borel's conjecture when b > aleph1 (or its failure) and a partition of [0,1] into aleph1 closed sets are kept.
In cells 11 and 12 no partition appears, by Lemma 8. Theorem D gives the plain rows. QED

**Lemma 8.** Over the models with partition promises, forcing with a Souslin tree S of the ground adds no partition of 2^omega into aleph1 closed sets.
*Proof.* Let s0 force (K_i) to be one. S adds no reals, so some s >= s0 decides the complement T of the union of the basic open sets covered by countably many K_i. T is not empty, because the partition has aleph1 nonempty pieces, and s forces that no K_i contains a nonempty relatively open part of T. Let F be the set of all closed C such that some s' >= s forces C to be some K_i. It has at most aleph1 elements, and none
contains a nonempty relatively open part of T. So T has no isolated point, and it is a perfect set. The family F is point-countable at each stage: if x is in distinct members C, C' of F, then nodes s_C, s_C' >= s forcing them to be pieces are incompatible, and S is Souslin at that stage, hence ccc.
By the aleph2-chain condition F and T are in an intermediate model. So (T,F) is a condition at every later stage, and by density some later stage adds a point of T in no element of F. But s forces that point to be in some K_i. QED

**Corollary 9.** F holds in some model of the **power T** rows of cells 11 and 12. *Proof.* Those models keep a pair of Souslin trees with ccc product. Force with one of them and use Theorem C and Lemma 8. QED

**CH with Souslin's hypothesis (CONDITIONAL).** Iterating R_S alone and then forcing with S gives F, provided that the iteration adds no reals. For R the library proves this in `Forcing/NoNewReals`. The single step there needs a generic sequence over K which works for all
countable families of refinements in a larger model N (`exists_valid_run`). For R_S the proof of Proposition 6 gives this too, with s in S_delta as a further parameter. I have not gone through the rest of that proof, about 6700 lines, with R_S in place of R.

## 5. Failure

**Q-sets.** An uncountable Q-set => not F. The space of nodes and branches is normal, first countable, separable, with an uncountable closed discrete set (LEAN `MrowkaQSet.completelyNormalSpace_of_relative_fSigma`, `smallNormalExtent_iff`).

**Ladder uniformization.** Let U be: there are a stationary S and ladders h_d (d in S) such that for each f : S -> 2 there is u : omega1 -> 2 with u(h_d(n)) = f(d) for almost all n. Then U => not F.
*Proof (PROVED HERE; essentially Devlin-Shelah, Lemmas 3.7, 3.8).* Let X = S u (omega1 x omega), with omega1 x omega isolated and N(d,k) = {d} u {(h_d(n),n) : n >= k}. Ladders with different suprema meet in a finite set, so X is Hausdorff, and U makes S normalised. If p separated S, then
d -> (h_d(p(d)),p(d)) would be constant on a stationary set by Fodor, and two of the neighbourhoods would meet. QED

**CH does not decide F.** Devlin-Shelah, Canad. J. Math. 31 (1979) 241-251, Theorems 3.4 and 3.9 (PUBLISHED, read; the proof of 3.4 is referred to Shelah): U is consistent with GCH, and gives a normal Moore space whose closed discrete subset of size aleph1 is not separated.
With model 1 this shows that BN, X and E do not decide F, and that E => F is not a theorem.

**2^aleph1 > c.** By Taylor, Canad. J. Math. 33 (1981) 282-296, Theorem 3.1 (PUBLISHED, read), it is equivalent to: every normalised omega1-sequence of points **of character at most c** has an uncountable (or a stationary) separated subsequence. So X implies this weak form of F for first countable spaces. The
converse fails: model 2 satisfies F+, but 2^aleph1 = c there.

**Theorem E (PROVED HERE, in ZFC).** If there are a Souslin tree and an uncountable Q-set, then Hp fails.
*Proof.* We construct a `System` in the sense of `CorsonCompacta/Space.lean`. In Lean every such system with uncountable index set, whose cones are point-countable, gives a completely normal Corson compactum which is not hereditarily paracompact
(`not_hereditarilyParacompact`, `completelyNormal`, `corson`). No cardinal hypothesis enters there.
*Supports.* Subsets of Q-sets are Q-sets, so there is one of size aleph1. Then 2^aleph0 = 2^aleph1, so aleph1 < c, and a separable metrizable space of size less than c is zero-dimensional. So we may take {q_a : a < omega1} in the Cantor set. Let X_a be the set of (codes of) initial segments of q_a. By normality of the space of nodes and branches,
every partition of omega1 is induced by a set of levels modulo finite sets.
*Layer.* Let T be a normal Souslin tree, closed under limits of its branches at its nodes, with infinitely many successors at each node. From a binary tree T0 take the nodes of height 0 or a limit: antichains stay countable, and a node of height alpha has 2^n extensions
of height alpha + n, each of which extends to height alpha + omega. Infinite splitting is needed, as in a binary tree each path with a last node is isolated in the path space. Let Y be the compact space of paths (downward closed chains) of T, a subspace of 2^T. For t in T let C_t be the clopen set of paths containing t. These sets, with the whole space under one more label, separate points and are not empty, and each path is countable. Enumerate T as (t_a) and let a have the word
t_a at every level n in X_a.
*Y is hereditarily Lindelof.* Let W be the union of a family U of open sets. For t in T let x_t be the path ending with t, and P = {t : x_t in W}. For t in P choose U_t in U and a finite set e(t) of successors of t such that U_t contains all paths which contain t and miss e(t). The set of u such that some t < u in P has u above or equal to no element of e(t), or no element of P is above or equal to u, is dense and open. Let M be a countable
elementary submodel containing all this, of height delta, and x in W. We show that x is in a member of U n M. If x is in M this is clear. Otherwise x has length at least delta or is a path of limit length without upper bound in T. If x has limit length and no upper bound in T, then C_t is contained in a member of U for some t in x. If t can be taken of height less than delta, it is in M and we are done. If not, x has length greater than delta and x_t is in W for such a t.
In the remaining cases let u be the node of height delta above x|delta. Then P has elements above or equal to u, or (if x has length delta) arbitrarily high elements below u. Since u is above an element of the dense open set in M, there is t < u in P n M with u above or equal to no element of e(t). So x is in U_t.
Hence Y is compact and perfectly normal, so completely normal.
*Selections.* Note that C_t is contained in C_{t'} if t' <= t. Let D be a subset of omega1. For each n let m(n,i) (i < omega) enumerate the minimal elements of {t_a : a in D, n in X_a}. They form an antichain, which is countable. Let delta be a countable ordinal greater than the heights of all m(n,i). For each t in T of height at most delta let f_t(n) be the least i with m(n,i) <= t, or 0 if there is none.
**These are countably many functions**, so some g dominates them all. Let F_n be the set of a with t_a = m(n,i), i <= g(n). It is a finite subset of {a in D : n in X_a}. Let a be in D, and let t be t_a or its restriction to height delta, whichever is shorter. For n in X_a some m(n,i) is below t_a, so it is below t, and for almost all n the least such i = f_t(n) is at most g(n). So the cone of a at level n is contained in that
of a member of F_n. This is the condition `cover`. QED
The Lean theorem `exists_system` has the stronger hypotheses b > aleph1, MA(sigma-centred) and not CH.

**CH does not imply Hp.** The ladder principle of `LadderCones` gives a completely normal Eberlein compactum that is not hereditarily paracompact, and it is forced by a poset defined in ZFC (LEAN `op5800_of_ladderPrinciple`, `forcingIn_univ`). By `LadderCones.dist` (all coordinates in the support of a condition are good) a countable intersection of dense
open sets of this poset is dense. So it adds no reals and keeps omega1, and over a model of CH the extension satisfies CH and not Hp. By Corollary 2, F+ fails there too. The library states no joint certificate with CH.

## 6. Hp with t > aleph1, Souslin's hypothesis and without MA(aleph1)

**Theorem G (PROVED HERE).** Hp holds in the model of the mixed iteration. So Hp does not imply Co.
That model satisfies MA for aleph1 dense sets in posets of size at most aleph1 which are *filling* for a function f (LEAN `Filling.exists_filter`). A poset is filling if for each uncountable family (p_xi : xi in I) and each k there are n > k and xi_v in I (v < n) with f(xi_v,n) = v
such that the p_{xi_v} have a common lower bound. The proof of (c) uses MA only for the countable finite-support power Q of the poset P of Lemma 1 of the paper, for families of size aleph1: for L(X) > aleph1 it uses a ZFC lemma. So it is enough to show that Q is filling.
In P a condition is a finite set F of indices with, for each alpha in F, a finite one-to-one function into a countable set Y_alpha whose range misses B(beta) for beta in F \ {alpha}. The hypothesis on B is that for uncountably many disjoint finite sets F_xi the unions of B(beta), beta in F_xi, are not centred.
*Proof.* Thin I so that the conditions have the same length m, in each coordinate e < m the finite sets form a Delta-system with the same functions on the root, and the other values are y^e(xi,i,j) with i, j in fixed finite ranges. Let L^e_xi be the union of the B(beta) for beta outside the root. Two conditions p_xi, p_eta are incompatible only if some y^e(xi,i,j) is in L^e_eta or conversely, and finitely many pairwise compatible ones have a common lower bound.
Let J, J' be uncountable subsets of I, and let E be a uniform ultrafilter on J'. *For all but countably many eta in J, p_eta is compatible with p_xi for E-almost all xi.* Otherwise, as B is point-countable, there are e, i, j and an uncountable set of eta in J such that {xi in J' : y^e(xi,i,j) in L^e_eta} is in E. Then the sets L^e_eta for these eta are centred, a contradiction.
Remove countably many elements from I so that each set {xi in I : f(xi,n) = v} is empty or uncountable. As f is filling there is n > k such that J_v = {xi in I : f(xi,n) = v} is not empty for v < n. Take uniform ultrafilters E_v on J_v. Choose xi_0, xi_1, ... in turn, with xi_v in J_v compatible with the earlier ones and compatible with E_w-almost all members of J_w for w > v. QED

### Hp after forcing with a coherent Souslin tree over MA_aleph1(S)

**MA_aleph1(S).** S is a coherent binary Souslin tree, and for every ccc poset P of size at most aleph1 such that P x S is ccc and every family of at most aleph1 dense subsets of P there is a filter meeting them all. This is the Lean `MartinAxiomFor` (`Forcing/CoherentTree/Poset.lean`), which holds in the model of `exists_ctm_martinAxiomFor_coherent`; the library model `realised_all_large_noTree` (cell 1, plain S) is the extension of that model by S (`exists_ctm_noSouslin_noQSet`, `Forcing/CoherentTree/Models.lean`). The axiom with arbitrary ccc posets is due to Larson (PUBLISHED, definition read in the Larson-Tall preprint on locally compact perfectly normal spaces; existence proof not read).

**Gruenhage-Koszmider Lemma 1** (PUBLISHED, read, statement and proof). Let B(a) (a < omega1) be sets such that (h): for no uncountable family of pairwise disjoint finite sets F_x are the sets U_{b in F_x} B(b) centred; let Y_a be countable sets such that Y_a minus the union of B(b), b in F, is infinite for every finite F not containing a. Then MA(aleph1) gives omega1 = U_n A_n with Y_a minus the union of B(b), b in A_n \ {a}, infinite for every a in A_n. Their poset carries, for each a in a finite set, a finite one-to-one function into Y_a whose range misses B(b) for the other b of the condition. In the proof of part (c) of their Main Result (read: Cases 1 and 2 of the proof) MA(aleph1) is used only here, to get a subset A of size aleph1 (Case 1), or a stationary subset of a given stationary set (Case 2), with this property; Lindelof degree above aleph1 is treated in ZFC by their Lemma 5.
*Remark (PROVED HERE).* The stronger conclusion "Y_a misses every B(b), b in A_n \ {a}" cannot be had in this generality: with B(b) = {b} and Y_a = a (a >= omega) the hypotheses hold, but a and b < a can never share a piece. So the finite functions into Y_a are needed. (A first draft of this section used a colouring poset and was wrong at exactly this point: the ultrafilter step applied a uniform ultrafilter to a partition into countably many pieces.)

**Theorem H (PROVED HERE).** Assume MA_aleph1(S) in V, and let g be V-generic for S. In V[g], the conclusion of Gruenhage-Koszmider Lemma 1 holds for families indexed by omega1. Hence (their proof of part (c), unchanged) every normal locally compact metalindelof space is paracompact in V[g], and **Hp holds** (open subspaces of a Corson compactum are locally compact and metalindelof, and are normal when the compactum is completely normal; a space all of whose open subspaces are paracompact is hereditarily paracompact). In particular Hp holds in the library model of cell 1, plain S, where F also holds (Theorem C).

*Proof.* Work in V with S-names B(a), y(a,m) (a < omega1, m < omega), forced by the root to satisfy the hypotheses of Lemma 1, with m -> y(a,m) a one-to-one enumeration of Y_a. (For the stationary set of Case 2 one composes with a name for its increasing enumeration: a decomposition of omega1 into countably many pieces gives one whose image is stationary.)
(1) *Countable neighbours.* (h) makes the B(b) point-countable: uncountably many singletons with a common point would be a centred family. So the name of the set {b : Y_a meets B(b)} names a countable set. As S is ccc there is a countable N_a in V with: if b is not in N_a, the root forces that Y_a misses B(b).
(2) *Levels.* Choose increasing countable ordinals l_a (a < omega1) such that every node of level l_a decides: for every b <= a and every m, whether y(b,m) is in B(b'), both for all b' <= a and for all b' in N_b; and whether the sets B(b), b in F, have a common point, for every finite F contained in a+1. This is countably many statements for each a, and S adds no reals and has no uncountable antichains, so each set of nodes deciding one of them contains all nodes above some level.
(3) *The poset P'.* A condition is a finite function c from triples (n, a, s), n < omega, a < omega1, s a node of level l_a, to finite subsets of omega, such that for (n, a, s), (n, b, t) in its domain with a < b and s < t (same n):
   t forces y(b,m) not in B(a) for m in c(n,b,t), and s forces y(a,m) not in B(b) for m in c(n,a,s).
   Both are decided: the first at level l_b; the second at l_a if b is in N_a, and it is forced by the root otherwise. Order: d <= c if dom d contains dom c and d(x) contains c(x) for x in dom c. P' has size aleph1.
(4) *Dense sets.* For each (a,s), the set of conditions with (n,a,s) in the domain for some n (use a new n). For a condition c and k < omega, the set of d which are incompatible with c, or extend c with |d(x)| >= k for each x in dom c. To lengthen c(n,a,s): the constraints on a new m concern the finitely many b with (n,b,t) in dom c and t comparable with s, and all of them are decided by s (by (2) for b < a; for b > a by (2) when b is in N_a and by (1) otherwise). The root forces that Y_a minus the union of these finitely many B(b) is infinite, and s decides membership of each y(a,m), so infinitely many m are allowed. Adding m does not affect the constraints between other triples. These are aleph1 dense sets.
(5) *P' x S is ccc.* Suppose (c_x, t_x), x < omega1, is an antichain. Some node forces that uncountably many t_x lie on the generic branch; let g be generic through it and G the uncountable set of x with t_x in g. For x, z in G, c_x and c_z are incompatible. In V[g], thin G so that: the domains form a Delta-system with root on which the c_x agree (values are finite subsets of omega); every second coordinate occurring outside the root occurs in one c_x only and not in the root (a given ordinal occurs in countably many triples, so in countably many of the disjoint parts); the parts of c_x outside the root are (n_i, a_{x,i}, s_{x,i}), i < k, with a_{x,0} <= ... <= a_{x,k-1} (equalities may occur, for triples with different n or s; such triples do not constrain each other), with n_i and the value c_x(n_i, a_{x,i}, s_{x,i}) = f_i independent of x; a_{x,i} < a_{z,j} for all x < z and all i, j, so that x -> a_{x,i} is injective for each i; and a_{z,j} is not in N_{a_{x,i}} for x < z.
   Then c_x u c_z is a function, and the constraints within c_x and within c_z hold. As they are incompatible, some constraint between (n_i, a_{x,i}, s_{x,i}) and (n_j, a_{z,j}, s_{z,j}) fails, with n_i = n_j and s_{x,i} < s_{z,j} (as a_{x,i} < a_{z,j}). The second half of the constraint holds by (1), since a_{z,j} is not in N_{a_{x,i}}. So s_{z,j} forces y(a_{z,j}, m) in B(a_{x,i}) for some m in the finite set f_j.
   Each s_{x,i} differs from g restricted to l_{a_{x,i}} on a finite set D_{x,i} of levels. Thin further so that for each i these form a Delta-system with root R_i, s_{x,i} takes values on R_i independent of x (the tree is binary), and D_{x,i} \ R_i lies above l_{a_{y,i'}} for all y < x and i' < k. Let g_j be g with the values on R_j changed to those of the s_{z,j}. Every initial segment of g_j is an initial segment of some s_{z,j}, so g_j is a cofinal branch, hence V-generic (a maximal antichain of a Souslin tree is countable and lies below some level); and V[g_j] = V[g], since g and g_j differ by a finite object of V.
   Let D be a uniform ultrafilter on G in V[g]. For x in G, the z > x in G are partitioned into finitely many classes by the least (i,j,m) (i,j < k, m in f_j) as above; one class E_x is in D. Fix (i,j,m) and an uncountable G' contained in G such that E_x has this index for x in G'. For a finite H contained in G', choose z in the intersection of the E_x (x in H) above all x in H. Then s_{z,j} forces y(a_{z,j},m) in B(a_{x,i}) for all x in H, so it forces that the sets B(a_{x,i}), x in H, have a common point. By (2) the node of s_{z,j} at level l_b, b = max a_{x,i} (x in H), decides this, and this node is g_j restricted to l_b, since s_{z,j} agrees with g_j below the levels of later parts. Hence in V[g_j] = V[g], with the names read through g_j, the sets B(a_{x,i}) (x in G'), with distinct indices, form a centred family. This contradicts (h) in V[g_j].
(6) *Conclusion.* By MA_aleph1(S) there is a filter K meeting the sets of (4). In V[g] let A_n be the set of a with (n, a, g|l_a) in the domain of a member of K, and f_a^n the union of the values there. Every a is in some A_n, and f_a^n is infinite. If a, b are in A_n, a < b, and m is in f_a^n or f_b^n, a common extension in K of the conditions involved contains the triples and m, so the constraint holds, decided by a node on g; so y(a,m) is not in B(b), resp. y(b,m) not in B(a), in V[g]. Thus {y(a,m) : m in f_a^n} is an infinite subset of Y_a missing B(b) for all b in A_n \ {a}. QED
**Status.** Confirmed by a second reader (fourth report), after a correction of the indexing in (5). The changed branch g_j is the device of Theorem 9.1 of `perfect-normality.md`. Theorem 1 of `normality-2.md` gives Hp after forcing with any Souslin tree, without Martin's axiom. I found no statement about metalindelof spaces or Hp in models MA_aleph1(S)[S] in the Larson-Tall preprint or in Tall's arXiv 1104.3471 (introductions and the sections on paracompactness searched by keyword); this was not a systematic search and I make no claim of novelty.
**Not obtained:** this says nothing about power rows (MA_aleph1(S) for sigma-centred posets gives 2^aleph0 = 2^aleph1), nor about Q rows (forcing with S kills Q-sets: `souslinTree_not_existsQSetIn`).

## 7. Uniformising one ladder system: not F and not Hp without a Q-set

Fix a stationary E, a subset of the limit ordinals below omega1, whose complement T is also stationary, and ladders h_d (d in E), increasing and cofinal in d.
**U_w(E)**: for all functions f_d : ran h_d -> omega (d in E) there is u : omega1 -> omega with u(x) = f_d(x) for all but finitely many x in ran h_d, for each d in E. Clearly U_w(E) => U => ~F.

**The poset U_E (at a given stage).** Take the countable-support product, over all families f = (f_d) of the current model, of the posets Q_f. A condition of Q_f is a function u from a countable ordinal a to omega with u = f_d almost everywhere on ran h_d for all d <= a in E. The order is extension.

**Lemma 10 (PROVED HERE).** (i) Each u in Q_f of height a extends to every height a' in (a,omega1), with finitely many values above a prescribed.
(ii) U_E is totally proper: if M is a countable elementary submodel containing U_E and p, there is q <= p such that each dense set in M has a member in M above q. So U_E adds no countable sequences of ordinals.
(iii) U_E keeps every Souslin tree. (iv) If the height d of M is not in E, every descending sequence in M that meets all dense sets in M has a lower bound. Let h : M1 -> M2 be an isomorphism of countable elementary submodels of the same height d not in E, with E, the ladders and U_E in M1 and fixed by h. Then a descending sequence in M1 and its image under h have a common lower bound.
*Proof.* (i) The ladders of the countably many d in (a,a'] become pairwise disjoint and lie above a after removing a finite set from each. Copy f_d on these sets and change finitely many values.
(ii) Let d be the height of M. If d is not in E use (iv). Let d be in E, and enumerate the dense sets in M as D_n. Given p_n in M and a finite set Phi_n of its coordinates, choose in M a countable elementary submodel N of some H(theta') with p_n, D_n, Phi_n in N, and let b < d be its height.
The set r = ran h_d n b is finite, so r and the finite functions f_d|r, for f in Phi_n, are in N. By (i) there is p' <= p_n in N whose coordinates in Phi_n have height above max r and agree with f_d on the part of r above their old height. Let p_{n+1} <= p' be in D_n n N. Its heights are below b, so its coordinates in Phi_n make no error
at points of ran h_d added in this step. Arrange that the Phi_n increase and exhaust the supports. The union q has height d in each coordinate, and in coordinate f it differs from f_d only at points decided before f entered Phi_n, which are finitely many. So q is a condition.
(iii) Let S be a Souslin tree and A a name for a maximal antichain, both in M. Treat also the countably many nodes t of S of height d. With N and p' as before, the set of x in S such that some r <= p' forces x to be above or equal to a member of A is dense and open in S, and it is in N. As S is Souslin, t|b is above a member of this set in N. Take p_{n+1} below the corresponding r in N.
In the end q forces each node of height d to be above a member of A of height less than d.
(iv) The union of a descending sequence has, in each coordinate, a function of height d or of a smaller height, and since d is not in E no condition is imposed at d. So the union is a condition. For the pair, h is not assumed to be the identity on M1 n M2.
* As the ladders are fixed by h, a family f is coded by a subset c_f of omega1, and h(c_f) = c_{h(f)}. Since h fixes every countable ordinal of M1, c_f n d = c_{h(f)} n d.
* Let g be a coordinate used by both sequences: g = h(f) with f and g in M1. Then c_f and c_g are in M1 and agree below d = M1 n omega1. By elementarity of M1 they are equal, so f = g = h(f).
* So on a common coordinate f both sequences use the same family, and h(f) = f. Conditions of Q_f are countable functions from ordinals to omega, hence hereditarily countable, and fixed by h. So the image sequence has the same conditions in this coordinate, and the two unions agree there.
* On the other coordinates the unions are independent. Each has height at most d, and nothing is required at d. So the union of both sequences is a common lower bound. QED
The hypothesis that d is not in E is needed: for d in E, f and h(f) may differ on infinitely many points of the ladder at d, and the matching forces their generic functions to agree below d.

**Theorem 11a (the iteration with a stationary set of heights; PROVED HERE, by modifying the library's proof).**
*Setting.* M is a countable transitive model of ZFC + CH. In M, E is a stationary subset of the limit ordinals below omega1 whose complement T = omega1 \ E is stationary, and (h_d : d in E) are ladders. Let P be a countable-support iteration (P_g, Q_g : g < omega2) defined in M (a `CSIterSpec M aleph2`), with E and the ladders among its parameters.
*Hypotheses.* For every g < omega2 and every M-generic G_g for P_g, in M[G_g]:
* (H1) Q_g is proper: for every countable elementary submodel K of a large H(theta) with Q_g in K and every p in Q_g n K there is a K-generic q <= p (`CSIterAllProper`).
* (H2) Q_g satisfies the isomorphism condition for pairs of height not in E, with the parameter e = (E, (h_d : d in E)): for every pair K1, K2 of countable elementary submodels of H(theta) and isomorphism h : K1 -> K2 (`IsoPair`) with K1 n omega1 not in E, Q_g and e in K1, and h fixing e, Q_g and its order, and every p in Q_g n K1, there is q <= p which is K1-generic and moves the generic filter by h (`Moves`: q forces h[G n K1] = G n K2).
Call this `IsPicOff (M[G_g]) E e Q_g`; `IsPicIn` implies it.
*Conclusions.* (C1) P_{omega2} has the aleph2-chain condition. (C2) CH holds in M[G_g] for g < omega2. (C3) Every subset of omega1 in the final model is in M[G_g] for some g < omega2. (C4) omega1 and every stationary subset of omega1 are preserved, and so cardinals are preserved.
*Proof.* (C4) follows from (H1) and the iteration theorem for proper posets with countable supports (LEAN for `CSIterAllProper`). The library's proof of (C1) and (C2) (`csIter_hasAleph2CC`, `csIter_ch`, through `exists_frame`) changes in two places only.
1. *Choice of the models.* `exists_isomorphic_submodels_of_ch` takes for each xi < omega2 the hull of {xi} u S0, where S0 is a fixed countable set of parameters. Replace it by the following. In M fix a well-order of H(theta). For xi < omega2 let (N^xi_nu : nu < omega1) be the continuous chain of hulls, where e is put into S0, N^xi_0 is the hull of {xi} u S0 and N^xi_{nu+1} is the hull of N^xi_nu u {N^xi_nu}. Its heights form a club, and T is stationary, so there is a least nu with N^xi_nu n omega1 in T. Let N_xi be this model.
   The function xi -> N_xi is definable in M from the well-order, so it is in M. The rest of the proof uses of the hulls only that they are countable elementary submodels containing {xi} u S0 and given by a function in M. By CH there are aleph1 isomorphism types over S0, the Delta-system argument applies as before, and the frame has two models of the same height d in T.
2. *The successor step.* At the induction on g one has q in P_g, generic for N1 and N2, forcing h[G_g n N1] = G_g n N2. In M[G_g] let N1' = N1[G_g] and N2' = N2[G_g], and h'(tau^G) = h(tau)^G for names tau in N1. This is well defined by the hypothesis on G_g, and it is an isomorphism (as in the library). Since q is generic, N1' n omega1 = N1 n omega1 = d, which is not in E. As e is in S0, h fixes e, and h' fixes it because h fixes its check name. So (H2) applies to (N1',N2',h') and Q_g. Limit steps use only (H1) and the induction hypothesis, as in the library.
Only pairs of height d occur, so (H2) is never used at a height in E. Stationarity of T is used only in step 1, in M. (C3) follows from (C1) and (C4) as in the library. QED
*What has to change in Lean.* `IsPicIn` becomes `IsPicOff V E e Q` with the extra hypotheses that the height of K1 is not in E and that e is in K1 and fixed by h, and `AllPic` becomes `IsPicOff` at all stages together with `CSIterAllProper` (properness is no longer derived from the isomorphism condition). `exists_isomorphic_submodels_of_ch` is stated and proved for the map given by the Skolem hull (`hNmapApp`), so it must first be restated for any map in M whose values are countable elementary submodels containing {xi} u S0, and then be applied to the hulls with heights in T. Equality of the heights is `IsoPair.height_eq`. `exists_coord`, `succ_step`, `exists_master`, `exists_frame`, `csIter_hasAleph2CC`, `Frame.exists_agree`, `csIter_ch`, `AllPic.isProper_stage`, `alternate_spec`, `allPic_mix`, `souslinFree_spec` must accept the weaker hypothesis. The consequences in `Stages.lean`, `Continuum.lean`, `Souslin.lean` only need the weaker hypothesis. The case E empty gives the present theorems.

**The iterands.** For a cell let A be the library's iterand for its power S row (table below). Fix a bookkeeping partition of omega2 into three cofinal sets. At a stage g of the first set use A, at the second R (S rows) or A (T rows), at the third U_E as computed in M[G_g], and the trivial poset if omega1 of M[G_g] is not that of M or E is not stationary there. This makes the iterand definable over arbitrary earlier posets, as `Supplies` requires.
(H1) for A and R is in Lean; for U_E it is Lemma 10 (ii). (H2) for A and R is the restriction of what Lean proves; for U_E it is Lemma 10 (iv).

**Theorem 11 (PROVED HERE, given Theorem 11a).** *not F* holds in some model of **every power S, plain S, power T and plain T row of the thirteen cells other than 2, 6, 9**, and of the row CH with a Souslin tree.
*Proof.* Start with M satisfying CH, diamond and 2^aleph1 = aleph3, fix E, T and the ladders, and use the iteration above.
* *Uniformisation.* A family f = (f_d : d in E) of the final model is coded by a subset of omega1, so by (C3) it is in M[G_b] for some b < omega2. Take a stage g >= b with iterand U_E. The poset Q_f is a factor of it, its generic function u is defined on all of omega1 by Lemma 10 (i), and it agrees with f_d almost everywhere on ran h_d for each d in E, as each d lies below the height of some condition in the generic filter. This is absolute upwards. So U_w(E) holds in the final model, and F fails by section 5.
* *Values of the S rows.* The Lean proofs for the power S rows use four facts about R: `IsPicIn`, total properness and its consequences (`rowPreserving`, `hasLaverProperty_of_totallyProper`, `preservesLines_of_totallyProper`, `givesBounding_of_totallyProper`, `TotallyProper.preservesPPoints`, the slalom property), definability, and that R destroys Souslin trees. U_E is totally proper at all heights by Lemma 10 (ii), so it shares all the consequences of total properness, and it is definable. Values obtained by adding objects at cofinally many stages are not affected by a further iterand. In cells 11 and 12 the promise stages stay cofinal (`PromiseStages.of_eq`, `promiseStages_alternate`).
* *Values of the T rows.* This is a new model: A alternated with U_E, without R. Its values follow by the same arguments, and a Souslin tree of M survives, since each iterand keeps Souslin trees (table, Lemma 10 (iii)) and countable supports preserve this (LEAN `souslin_of_steps`).
* *Cardinal arithmetic.* c = aleph2 as before. 2^aleph1 = aleph3 is kept: the iteration has the aleph2-chain condition by (C1) and a dense set of size aleph3; that U_E has size 2^aleph1 does not matter, as the chain condition comes from (C1) and not from the size. Collapsing 2^aleph1 to aleph2 adds no omega1-sequences, so it keeps U_w(E), the Souslin trees, the cardinals and the absence of uncountable Q-sets, and it gives the plain rows. In the power rows 2^aleph1 > c, so there is no uncountable Q-set.
* *CH with a Souslin tree.* Iterate U_E alone over CH and diamond. No countable sequences are added: let K be a countable elementary submodel of height d not in E and (p_n) a K-generic sequence for the whole iteration. Define q on K n omega2 by recursion, q(g) naming the coordinatewise union of the p_n(g). If q|g is a condition below all p_n|g, it is K-generic, so the union at g has height d and is a condition, as d is not in E. So q is a lower bound. Hence CH holds. Theorem 11a is needed only for the chain condition, that is, for catching the colourings at an earlier stage. A ground Souslin tree survives. QED

| Cell | A | A keeps Souslin trees |
|---|---|---|
| 1 | Mathias, Cohen | LEAN `mathias_souslinDecides`; Cohen is countable |
| 2B | Mathias | LEAN |
| 3 | big families, Cohen | LEAN; Cohen is countable |
| 4 | big families | LEAN |
| 5 | Hechler | sigma-centred |
| 6B | Laver | LEAN `preservesSouslin_laver` |
| 7 | narrow sets | sigma-centred (conditions with the same first coordinate are compatible) |
| 8 | Cohen | countable |
| 10 | Miller | LEAN `preservesSouslin_miller` |
| 11 | promises, wide trees | LEAN |
| 11P | wide trees | LEAN |
| 12 | promises | LEAN (finitely decisive) |
| 12P | Sacks | LEAN for the pure iteration (`sacksIter_souslin_dense`); the one-step lemma must be extracted |

A sigma-centred poset keeps a Souslin tree S: given uncountably many conditions, each forcing a node into a fixed antichain, uncountably many lie in one centred piece, and their nodes are pairwise incompatible, since a common extension of two of them forces both nodes into the antichain; so the antichain of S is countable. Cells 2, 6 and 9 are excluded: cell 2 has no model, and the models of 6 and 9 add random reals at the end, which gives F+ (Theorem A).

So **not F with neither CH nor an uncountable Q-set is consistent**, relative to ZFC alone. The Devlin-Shelah model followed by Cohen reals, random reals, or a Souslin branch does not work, by Theorems A and C. The posets U_E must be mixed with the posets which add reals.

### Lindelof cones

**LC** (Lindelof cones): there are a compact hereditarily Lindelof space Y and distinct nonempty clopen sets C_a (a < omega1), point-countable and, with countably many further clopen sets, separating the points of Y. Then the union of any subfamily of (C_a) is the union of a countable subfamily.

**Theorem 12 (PROVED HERE).** (i) LC + U_w(E) => ~Hp. (ii) LC + an uncountable Q-set + b > aleph1 => ~Hp.
*Proof.* (i) We give an `LSys` in the sense of `LadderCones/Space.lean`. Tips are the members of E, levels are the pairs (x,k) in omega1 x omega with rank k, tip d has the levels (h_d(k),k), and each level is a copy of Y in which d has the cone C_d. `low`, `unbounded`, `nonempty`, `inj` are clear. `crowded`: a choice d -> (h_d(k_d),k_d) is regressive, so by Fodor it is constant on a stationary set.
`select`: let S be a set of tips. For each level i let S_i be the set of members of S with level i, and let b_{i,0}, b_{i,1}, ... in S_i be such that their cones cover the union of the cones of S_i. For d in S and i on its ladder let f_d(i) = 1 + the least m such that C_d is covered by the cones of b_{i,0},...,b_{i,m}; it exists by compactness. For d not in S let f_d(i) = 0.
Let u uniformise this family, and let F_i be empty if u(i) = 0 and {b_{i,0},...,b_{i,u(i)-1}} otherwise. (A ladder meets x in at most one level, so u may be a function on omega1.) The resulting compactum is completely normal and not hereditarily paracompact (LEAN `LadderCones.completelyNormal`, `not_hereditarilyParacompact`). It is Corson because the cones are point-countable: the Lean
proof for Eberlein compacta uses finiteness only for the function space, and the version for countable sets is the one in `CorsonCompacta/Compact`.
(ii) Use `System` as in Theorem E, with the layer Y at every level n < omega. For a set D of indices the functions i_a(n), defined as f_d above, are aleph1 many, and b > aleph1 gives a common bound. QED

A Souslin tree gives LC, by the proof of Theorem E. The next result gives LC without a Souslin tree.

**Theorem 13 (PROVED HERE, in ZFC).** cof(N) = aleph1 implies LC. Moreover **cof(N) = aleph1 + an uncountable Q-set => ~Hp**.
The first half is a theorem of Kunen and van Mill, Fund. Math. 147 (1995) 61-72, Theorem 1.2 (PUBLISHED; read by the second reader, not by me): cof(N) = aleph1 gives a Corson compact L-space, which is a closed subspace of a power of omega + 1. LC is equivalent to the existence of a zero-dimensional nonmetrizable hereditarily Lindelof Corson compactum: given LC the clopen sets embed Y in a Sigma-product, and a compact metrizable space has only countably many clopen sets; conversely, choose aleph1 distinct nonempty members of a point-countable separating family of clopen sets and identify points which they do not separate, and the quotient is a continuous image, so hereditarily Lindelof. The proof below is my own, and the form of (*) is what the second half uses. I found no source for the second half; no systematic search was made.
*Proof.* *Cofinal family.* Let Z be a compact metrizable zero-dimensional space with a probability measure m. Call an increasing sequence (E_k) of closed sets with m(E_k) -> 1 *full*. There are aleph1 full sequences such that for each full (E_k) one of them, (E'_j), has every E'_j contained in some E_k. To see this choose k_n with m(E_{k_n}) > 1 - 2^-n and write the complement of E_{k_n} as a union of clopen sets c(n,j) of measure less than
2^-n 4^-j (for j > 0; split the pieces, and choose k_n larger for c(n,0)). By Bartoszynski's theorem aleph1 slaloms S with |S(n,j)| <= n+j+1 capture all such functions c. Let W_n be the union of the members of all S(n,j), which we take of the prescribed measure. The measure of W_n tends to 0, and E'_j is the intersection of the complements of W_n for n >= j. All but finitely many c(n,j) are in S(n,j), so W_n contains the complement of E_{k_n} for almost all n.
*Space.* Define compact Y_a and measures m_a for omega <= a <= omega1, as an inverse system. Y_omega is the Cantor set with the usual measure. At stage a choose a closed K_a in Y_a, of positive measure, all of whose nonempty relatively open subsets have positive measure, such that for each b < a and each of the first a full sequences chosen for Y_b, K_a is contained in the preimage of one member of the sequence. This is possible, as there are countably many
requirements, each losing as little measure as we like. Let Y_{a+1} = Y_a x {0} u K_a x {1}, and divide the measure on K_a equally between its two copies. Let C_a be the set of points of Y = Y_{omega1} over K_a x {1}. **So for each full sequence (E_k) of any Y_b there is a' < omega1 such that for all a >= a', C_a lies over some E_k.** (*)
*Point-countable.* Given y, apply (*) to the sets of points of Y_omega at distance at least 1/k from y|omega.
*Hereditarily Lindelof.* Let O be open in Y. Choose a union O' of countably many basic clopen subsets of O with the same measure, given at a stage b, and let G be its complement. Write O' as an increasing union of compact L_k. Then (G u L_k) is full, so for a >= a' (which we take >= b) K_a is contained in some G u L_k, and K_a n G is clopen in K_a. We claim that y(a) = 0 for y in O n G and a >= a'. Otherwise some basic clopen B with y in B, contained in O and in C_a, has B n G null.
Remove the coordinates of B from a' on, starting with the largest, e. If B requires the value 1 at e, then the projection of B n G is a relatively open subset of K_e n G, hence of K_e, and it is null and not empty. This contradicts the choice of K_e. If B requires 0 at e, the projection of B n G to stage e is again null, because half of the measure over K_e is kept. After finitely many steps we reach a, which is a contradiction.
So O n G is homeomorphic to a subset of Y_{a'}, which is second countable, and O is a union of countably many basic clopen sets. This proves LC.
*Q-set.* As in Theorem E let X_a (a < omega1) be levels in omega such that every partition is induced. Given D, let b_{n,0}, b_{n,1}, ... in D_n = {a in D : n in X_a} have cones with the same union O_n as all cones of D_n, all at a stage b. Choose g so that the union L_n of the cones of b_{n,i}, i <= g(n), misses less than 2^-n of O_n. The sets E_k = intersection over n >= k of (complement of O_n) u L_n form a full sequence.
By (*) for each a in D from some a' on there is k with C_a contained in (complement of O_n) u L_n for n >= k. For n in X_a also C_a is contained in O_n, hence in L_n. Increase g so that it works for the countably many a in D below a' too. This is `cover`. QED

**Theorem 14.** *not Hp* holds in some model of
(a) the **power T and plain T** rows of the thirteen cells other than 2, 6, 9, and CH with a Souslin tree;
(b) the **power S and plain S** rows of cells **12 and 12P**; (c) the **Q S** rows of cells **12 and 12P**.
*Proof.* (a) The models of Theorem 11 have a Souslin tree and U_w(E). Use Theorem 12 (i). (b) The iterands in the models of Theorem 11 for these cells are partition promises or Sacks forcing, R, and U_E. The first two have the Sacks property and the others add no reals. The slalom form of the Sacks property is kept by countable-support iterations of proper posets (LEAN `slalom_iteration_of_proper`; the one-step lemmas are `FinitelyDecisive.slalom` for promises and `treeStage_slalom`; for Sacks forcing Lean has `sacksIter_slalom` for the pure iteration, and the one-step statement must be extracted for 12P). So the aleph1 slaloms of the ground, which has CH, capture every function, and they serve as the cofinal family in the proof of Theorem 13 (cof(N) need not be mentioned). Use Theorems 13 and 12 (i).
(c) The models of the library use the coding posets of Judah and Shelah, partition posets (cell 12), and Souslin trees, all with the slalom property (LEAN `codePoset_slalom`, `supplies_task_slalom`, `treeStage_slalom`; the conclusion is proved inside `exists_ctm_qSet_noSouslin` and `PartitionQSet/Realised.exists_ctm_noSouslin` but not stated). So the slaloms of the ground capture all functions, and Theorem 13 applies. QED
In (b) there is no Souslin tree and no uncountable Q-set. So not Hp needs neither.

## 8. Rules in ZFC

* ~E => ~F.  F+ => F.  F+ => Hp.  U => ~F.  Co => Hp.
* ~O, ~E => ~Hp (Theorem E). cof(N) = aleph1, ~E => ~Hp (Theorem 13). LC, U_w(E) => ~Hp, in particular ~O, U_w(E) => ~Hp and cof(N) = aleph1, U_w(E) => ~Hp (Theorem 12). LC, ~E, Hu => ~Hp.
* BN decides neither F nor Hp. **E together with ~BN decides neither** (Theorems 11, 14). X decides neither. ~F does not imply ~Hp (model 4). Hp does not imply Co (model 2, or Theorem G).
* New principles for the working list: **U_w(E)** (or U), **LC**, **cof(N) = aleph1**.
* **Two forms of LC.** LC is the plain statement (`ConeSpaces.LindelofCones`). LP adds finite selections (`ConeSpaces.StrongLindelofCones`): for all sets D_n of indices there are finite F_n contained in D_n such that each C_a is covered, for almost all n with a in D_n, by the C_b, b in F_n. LP => LC. LC, Hu => LP (LEAN `LindelofCones.strong`). LP, ~E => ~Hp (LEAN `StrongLindelofCones.exists_corsonCompactum`). ~O => LP, by the paragraph *Selections* in the proof of Theorem E, which works for arbitrary D_n. CN => LP, by the last part of Theorem 13, also for arbitrary D_n (LEAN `NullCofinalityAlephOne.slalomProperty`, `SlalomProperty.strongLindelofCones`). LC with an uncountable Q-set is known to refute Hp only with b > aleph1 or with LP.
* **Rules with short proofs from standard facts** (confirmed by a second reader, fourth report):
  - *LC => ~L.* Let K be a nonmetrizable hereditarily Lindelof Corson compactum. In a regular hereditarily Lindelof space every open set is a countable union of closed sets (cover it by closed neighbourhoods inside it and take a countable subcover), so K is perfectly normal. If K were separable, with countable dense D, the union C of the supports of the points of D (in a Sigma-product containing K) is countable, the points with support in C form a closed set, so K lies in it and embeds in R^C, and K is metrizable. So K is a nonseparable perfectly normal compactum, against L.
  - *LC => ~Co.* K as above also has weight aleph1 (the aleph1 clopen cones and countably many further clopen sets generate the topology, by compactness and zero-dimensionality) and is ccc (hereditarily Lindelof). Under MA(aleph1) every ccc poset of size aleph1 is sigma-centred (PUBLISHED, standard, not reread). Apply this to the nonempty members of a base of size aleph1: it is the union of countably many centred families C_n; by compactness pick x_n in the intersection of the closures of the members of C_n. Each nonempty open U contains the closure of a basic V, V in some C_n, so x_n is in U. So K is separable, hence metrizable as above: a contradiction.
  - *BN => CN:* cof(N) <= c. *CN => ~Me* and *CN => ~M:* d <= cof(N) and non(M) <= cof(N) (Cichon's diagram; PUBLISHED, standard, not reread).

## 9. The 101 rows

"Realised" here means by a proof in this file or a cited one, over models which are in Lean or are described above. No large cardinal is used. The new models of section 7 are not yet in Lean.

| | decided by a rule | both values realised | only one realised | none |
|---|--:|--:|--:|--:|
| F | 35 (false) | 53 | 8 (true) | 5 |
| Hp | 18 (1 true, 17 false) | 23 | 10 true, 10 false | 40 |

* **F.** False by rule: the 32 Q rows, both rows t > aleph1, MA(aleph1). Both values: CH T, and power and plain, T and S, of the thirteen cells other than 2, 6, 9 (1 + 52). Only F: the four rows with E of cell 6 and of cell 9. None: CH S, and the four rows with E of cell 2.
  F is realised in 61 rows: F+ in 31 (CH T; power T and plain T of the thirteen cells other than 2, 11, 12; power S and plain S of 6 and 9), the others by Theorem C, Corollary 9 and Theorem 7.
* **Hp.** By rule: true for MA(aleph1); false for t > aleph1 with a tree and the 16 Q T rows (those of cells 2 and 6 are not known to occur). Both values: CH T, and power T and plain T of cells 1, 2B, 3, 4, 5, 6B, 7, 8, 10, 11P, 12P (1 + 22). Only true: the T and S rows with E of cells 6 and 9 (8), t > aleph1 S, and plain S of cell 1 (Theorem H).
  Only false: power T and plain T of 11, 12 (4); power S and plain S of 12, 12P (4); Q S of 12, 12P (2). None: Q S of the other 14 cells (those of cells 2 and 6 are not known to occur); CH S; the four rows with E of cell 2; power S and plain S of 1, 2B, 3, 4, 5, 6B, 7, 8, 10, 11, 11P, except plain S of 1 (21).
* **The pair (F, Hp).** Decided by rules in 18 rows: (0,1) for MA(aleph1), (0,0) in the 17 others. In the other 17 rows without E, F is false and Hp varies: (0,1) is realised for t > aleph1 S, (0,0) for Q S of 12 and 12P, and nothing is known for the other 14 Q S rows.
  In the 66 rows with E: (1,1) and (0,0) are both realised in 23, only (1,1) in 9, only (0,0) in 8 (power T, plain T of 11, 12; power S, plain S of 12, 12P), and in 26 no pair is realised. In 21 of these 26 both values of F are realised and Hp is not known in the models.
  **The pairs (1,0) and (0,1) are not realised in any row with E.** (1,0) would refute F => Hp.
* These counts do not include `normality-2.md`, whose Theorem 1 gives (1,1) in all rows without a Souslin tree and with E, outside cell 2.

## 10. Remaining items: attempts, where they stop, what to try next

These are records of attempts, not claims about difficulty. No systematic literature search was made for any of them.

**A. not Hp in the S rows of cells other than 12, 12P (22 rows with E, and Q S).** By Theorem 12 it is enough to keep one family with LC while all Souslin trees die, with U_w(E) for the rows with E, or a Q-set and b > aleph1 for Q S of cells 1, 2B, 5, 6B.
1. *A property kept by every poset without new reals.* For the space of Theorem 13 let (N+) say: for each stage b and each closed G in Y_b there is a' < omega1 such that K_a n G is relatively open in K_a for all a >= a'. Since every nonempty relatively open subset of K_a has positive measure, the last part of the proof of Theorem 13 then gives hereditary Lindelofness, so (N+) gives LC (point-countability is included: apply (N+) to G = {z}, z in Y_omega; for a >= a' the part of K_a over z is relatively open in K_a and null, hence empty); (*) gives (N+) by applying it to G u L_k. (N+) speaks only of closed subsets of countable stages, so R, U_E and Souslin trees keep it. **It stops** at posets which add reals without the Sacks property. A Cohen real destroys (N+): let I_n be disjoint finite blocks of omega with |I_n| >= 2 log_2(n+2), let c choose c(n) in 2^{I_n}, and let O_k = {z : z|I_n = c(n) for some n >= k}. The measures of the O_k tend to 0, and by genericity O_k n K_a is dense in K_a for every a. If m(K_a) > m(O_k), which for one k holds for uncountably many a, then K_a minus O_k is nonempty with empty interior in K_a, so it is not relatively open. LC itself is not destroyed by a Cohen real, by 2. (An earlier version said that a Cohen real gives a closed null set meeting uncountably many K_a. That is false.)
   For wide trees, or forcings which keep one point random over N[G], the known preservation arguments give a generic condition for one point at a time, and here one condition is needed for all K_a with a at least the height of N.
2. *sigma-centred posets keep LC* (proved: if hereditary Lindelofness fails in the extension, there are aleph1 basic clopen sets of Y and conditions p_x forcing that the x-th is not covered by countably many earlier ones; uncountably many p_x lie in one centred piece, and in the ground the union of these clopen sets is a countable union, so finitely many earlier ones cover a later one, which a common lower bound contradicts; the C_a stay point-countable: if p_x forces that u is in C_{a_x}, for distinct a_x, x < omega1, take uncountably many p_x in one centred piece; finitely many of these C_{a_x} have a common point, so by compactness all of them have one in the ground, a contradiction). Finite-support limits keep both properties too: at cofinality omega uncountably many p_x lie in one earlier stage; at cofinality omega1 thin the supports to a Delta-system with root in an earlier stage P_g and argue over V[G_g]; at larger cofinality all p_x lie in one earlier stage. So for cells 1 and 5 one can iterate as in "coherent tree" with an LC family in place of S. **It stops** at a Souslin tree T that appears later and forces LC to fail for the family. Forcing with T is then not allowed, and I have no ccc
   poset which kills T and keeps the family. If the cones contain a copy of T no such poset exists.
3. *The construction of Gruenhage and Koszmider* (whole paper now read) with Souslin trees as further countable-support iterands, for Q S of 11 and 11P. Their Proposition 18 gives one countable ordinal which serves for all tips at once. Its proof handles at each level finitely many possibilities for the names and uses that the first, sigma-closed, stage is generic. A Souslin tree offers one possibility at each step, by extending its node.
   **It stops** at writing Lemma 19 of that paper for such coordinates: the lower bound for the tree coordinate must be a node at the height of the model, fixed before the fusion starts, and the dense sets then have to be met below this node together with the frame. This looks feasible and I did not complete it.
   *Next:* complete 3 first. For the rows with E, replace the measure in 1 by a condition adapted to wide trees, for example with K_a slowly branching; one then needs another ccc substitute for the measure. For 2, look for an LC family for which every Souslin tree of every sigma-centred extension keeps it.

**B. Hp true in the Q S rows.** False in some model for 12 and 12P. For the others:
1. *Fill the posets of Lemma 1 along the iteration.* **It stops** for b = aleph1. These posets can add a bound for uncountably many members of an unbounded family (b_x : x < omega1) of increasing functions. Take indices g(m,k) and a(x), points y(x,j) in B(g(m,k)) iff m >= j and k <= b_x(m), B(a(x)) empty, Y_{a(x)} = {y(x,j) : j < omega}, and countable sets of new points for the g(m,k). A finite set of g(m,k) covers finitely many points of each Y_{a(x)}, so the hypotheses hold.
   In the generic set A let k(m) be least with g(m,k(m)) in A. If a(x) is in A then k(m) > b_x(m) for almost all m, and by the ccc some condition puts uncountably many a(x) into A. The same coding with splitting sets affects cell 5.
2. *Filling posets as in Theorem G* keep unbounded families of the ground, but that iteration also gives t > aleph1. **It stops** because the powers of the posets of Lemma 1 are filling only for the function f fixed at the start, while in the cells with t = aleph1 a tower must be kept as well, and I found no argument that a filling poset keeps a tower.
   *Next:* use only families B, Y coming from Corson compacta. For these, point-countability of the cones may prevent the coding in 1.

**C. Hp true in the S rows with E outside cells 6 and 9.**
1. *F+ by Theorem A (2) with R among the iterands.* R is definable, so the automorphisms exist. **It stops** at the agreement of G and G' on M*. A condition of R names whole Souslin trees, which may depend on the changed bit although their names are in M*. The two filters then contain nodes of different trees.
2. *Force with S at the end* (Theorem 7). This gives F. **It stops** at character aleph1: a neighbourhood with an index below omega1 need not be decided by a node of countable height, so the sets K_a of Lemma 1 are not treated.
3. LEAD: Tall and Larson-Tall derive from PFA(S)[S] that normal locally compact spaces are aleph1-cwH (I recall this and did not read a proof of this form). With Gruenhage-Koszmider (a) this would give Hp in plain S of cell 1. To count it, PFA(S) must be stated in Lean, a model built from a supercompact cardinal by the iteration that keeps S (Model 12 treats PFA), and the consequence proved after forcing with S.
   *Next:* in 1, change the bits only on a set of stages which the trees in M* do not use, by letting R at each stage treat trees from a fixed list of size aleph1.

**D. F => Hp, or a model of F without Hp.**
1. *Proof.* If the sets K_a in Lemma 1 have countable character, F suffices: collapse them and isolate all other points. So **F implies hereditary paracompactness for all completely normal Corson compacta where uncountable closed discrete subsets of open subspaces can be expanded to discrete families of compact sets of countable character.** In all spaces from `System` and `LSys` the tips have countable character. **So every known failure of Hp in this file is also a failure of F**, and the pair (1,0)
   needs a new kind of space. The general proof **stops** where a tip has character aleph1: a compact G_delta neighbourhood of the tip has countable character, but such sets need not form a discrete family.
2. *Counter-model.* After forcing with a Souslin tree F holds and F+ is not known. One would use tips whose neighbourhoods have indices in omega1 and depend on the branch, so that a separating function can use the branch up to a height chosen after the tip. **It stops** at complete normality: I have such systems normalised for sets A read off from the branch, but not for all A in the extension.
   *Next:* in 1 use that a Corson compactum has a dense set of points of countable character, and try to replace the tips by such points.

**E. CH with Souslin's hypothesis (both values of F and Hp).** F: iterate R_S and force with S (end of section 4). not F and not Hp: iterate R and U_E, since CH gives cof(N) = aleph1 and Theorems 12, 13 apply. Both are CONDITIONAL on the same thing: that no reals are added.
1. For U_E alone this is immediate from Lemma 10 (iv). 2. For R alone it is LEAN (`Forcing/NoNewReals`). For the mixture one would run that proof with models of height in T only, where U_E imposes no condition. **It stops** only because I have not gone through the induction of `NoNewReals` with this restriction. *Next:* do that.

**F. not F and not Hp in cells 6 and 9 with E.**
1. *Add random reals after uniformising* as in the library models. **It fails**: by Theorem A (1) this gives F+.
2. *Cell 9 by countable supports.* Alternate Miller forcing with the posets PT_{f,g} of Bartoszynski and Judah, R (for S rows) and U_E. All are almost omega^omega-bounding, so b = aleph1. If all keep ground reals non-null, then non(N) = aleph1, and hence s = cov(M) = aleph1. PT_{f,g} makes the old reals meagre and Miller forcing gives d > aleph1. CONDITIONAL on the properties of PT_{f,g} and Miller forcing, which I recall from their book and have not checked (the second reader found the statement d = aleph1 < non(M) for the PT_{f,g} iteration quoted in arXiv 2607.12936, but nothing on outer measure or Souslin trees), and on PT_{f,g} keeping Souslin trees for the T rows.
   This would give not F in the four rows with E of cell 9, and not Hp in its T rows.
3. *Cell 6* needs in addition the failure of Borel's conjecture with b > aleph1 = cov(M). Laver forcing with U_E gives Borel's conjecture, so it realises cell 6B. **It stops** at keeping one uncountable strong measure zero set along an iteration that adds dominating reals and no Cohen reals. *Next:* check 2; for cell 6 try aleph1 random reals only, where Theorem A does not apply.

**H. Further attempts**
* *H1, Hp true in the S rows, via MA_aleph1(S)[S].* Read Theorem 9.1 of `perfect-normality.md`, Lemma 1 and Cases 1-2 of Gruenhage-Koszmider, the definition of MA_aleph1(S) in the Larson-Tall preprint and the Lean `MartinAxiomFor`. Result: Theorem H (section 6), Hp in cell 1 plain S. A first version with a colouring poset was wrong (see the Remark before Theorem H) and was replaced by the poset with finite pieces of the Y_a and the levels l_a chosen so that every constraint is decided by the node of its own triple. Needs a second reader.
* *H2, the same poset as an iterand in the other S rows.* **It stops** at once in cells with cov(M) = aleph1: with all B(b) empty the colours of the triples (n, b, s), b < omega, form a Cohen generic function, so P' adds Cohen reals. (Correction: an earlier version ruled out countable conditions because later B(b) would meet the fixed pieces. By point-countability only countably many B(b) meet them, so that reason is wrong. The obstacle to countable conditions is at limits: uncountably many indices must stay free for the union of a generic sequence.)
  *Next:* (i) for the library model of cell 5 plain S, check whether the library model is also an extension by a coherent Souslin tree over a model of MA for some class of posets containing P'; (ii) find which of the dense sets of P' are really needed when B(a), Y_a come from a completely normal Corson compactum.
* **Not attempted in this round:** Hp in the Q S rows (both values), Hp false in the other S rows, F => Hp, F in cells 6 and 9 with E. The earlier attempts A-F above are not timed.

**G. Cell 2.** Models of its rows are not known, so nothing can be said for F or Hp with E. If a power T row is realised by countable supports over CH, Theorems 11 and 14 (a) apply to the same iteration.

## 11. Sources

* **Gruenhage-Koszmider, Fund. Math. 149 (1996) 275-285.** Whole text read, with the proofs, in the publisher's PDF (matwbn.icm.edu.pl). The proof of Lemma 1 and the use of MA in the main proof were checked for section 6. I did not rederive every other step. It relies on Balogh (Canad. J. Math. 38 (1986)) and Gruenhage-Michael, which I did not read. The library proves
  the theorem itself: `OpenProblems.Solutions.TbeOp3691.proved` (MA(aleph1) implies that normal locally compact metalindelof spaces are paracompact), through `gk_induction`; the part for regular cardinals above aleph1 is `MaMetaLindelof.sepProp_of_aleph1_lt`, in ZFC.
* **Gruenhage-Koszmider, the same volume, 143-166.** Whole text read, including the consistency proof (Section 2). I did not rederive it.
* **Taylor 1981.** Introduction, Theorem 2.1 with proof, the statement of Theorem 3.1 with its proof, statements of 4.1, 4.2, 4.4-4.6, Theorem 5.1 with proof (its ground is V = L).
* **Devlin-Shelah 1979.** Introduction and Section 3 from Theorem 3.4 on; the middle was only searched.
* **Larson-Tall 2010, preprint.** Statement of Lemma 14, the paragraph after it and the beginning of the proof. The proof of Theorem C is given above.
* **Read by the second reader, not by me:** Kunen and van Mill, Fund. Math. 147 (1995) 61-72, Theorem 1.2; Bartoszynski's theorem in the slalom form (cof(N) is the least number of slaloms of a given width localising all functions), as stated in arXiv 2305.03248, Theorem 4.2; the aleph2-p.i.c. (Definition 1.3 of arXiv math/9812133), whose clause 8 assumes h is the identity on the intersection.
* **Read by the second reader in part, not by me:** Schlindwein, arXiv math/0505645, Corollary 4.10 (a countable-support iteration of proper posets with the Sacks property has the Sacks property); Zhang, arXiv 2001.12005, Theorem 2.1 (credits Shelah with uniformisation on a stationary set with stationary complement by an iteration that adds no short sequences); Soukup, arXiv 1806.03867 (weak diamond: the uniformising posets for all limit ordinals cannot be iterated without adding reals); Plebanek, arXiv 2012.01849 (attribution of the compact L-space to Kunen, and a connected version from cof(N) = aleph1); Judah and Shelah, *Q-sets, Sierpinski sets, and rapid filters*, introduction (their iteration for an uncountable Q-set has the Sacks property).
* **Not read, recalled:** Shelah's preservation theorems for countable supports and the chain condition from isomorphic models (the form used is the Lean one); Kunen's compact L-space under CH; Bartoszynski and Judah, *Set Theory*, on PT_{f,g}; Tall on PFA(S)[S].
* **Not read:** Shelah's paper on Whitehead groups; Yakovlev (the fact used is in Lean); Watson's paper on uniformization and Suslin lines (Proc. Amer. Math. Soc. 98 (1986)), which the Lean file credits with the idea of replacing isolated points; Miyamoto's iteration theorem, used as in `universe-combinations.md`.
* **Lean files read, nothing run:** `CorsonCompacta/{Selections,Space,Suslin,Answers}`, `LadderCones/{Space,Compact,Raise}` and parts of the rest, `Forcing/TreePoset/{Poset,Promise,Fusion,Main}` and `Forcing/NoNewReals/Run` in part, `Forcing/MixedIteration/Model`.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
