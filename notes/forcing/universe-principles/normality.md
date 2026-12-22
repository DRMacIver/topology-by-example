# Parcel `normality`: F and Hp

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

## 7. Uniformising one ladder system: not F and not Hp without a Q-set

Fix a stationary E, a subset of the limit ordinals below omega1, whose complement T is also stationary, and ladders h_d (d in E), increasing and cofinal in d.
**U_w(E)**: for all functions f_d : ran h_d -> omega (d in E) there is u : omega1 -> omega with u(x) = f_d(x) for all but finitely many x in ran h_d, for each d in E. Clearly U_w(E) => U => ~F.

**The poset U_E (at a given stage).** Take the countable-support product, over all families f = (f_d) of the current model, of the posets Q_f. A condition of Q_f is a function u from a countable ordinal a to omega with u = f_d almost everywhere on ran h_d for all d <= a in E. The order is extension.

**Lemma 10 (PROVED HERE).** (i) Each u in Q_f of height a extends to every height a' in (a,omega1), with finitely many values above a prescribed.
(ii) U_E is totally proper: if M is a countable elementary submodel containing U_E and p, there is q <= p such that each dense set in M has a member in M above q. So U_E adds no countable sequences of ordinals.
(iii) U_E keeps every Souslin tree. (iv) If the height d of M is not in E, every descending sequence in M that meets all dense sets in M has a lower bound. For isomorphic M1, M2 of this height, by an isomorphism h which is the identity on their intersection, a sequence in M1 and its image have a common lower bound.
*Proof.* (i) The ladders of the countably many d in (a,a'] become pairwise disjoint and lie above a after removing a finite set from each. Copy f_d on these sets and change finitely many values.
(ii) Let d be the height of M. If d is not in E use (iv). Let d be in E, and enumerate the dense sets in M as D_n. Given p_n in M and a finite set Phi_n of its coordinates, choose in M a countable elementary submodel N of some H(theta') with p_n, D_n, Phi_n in N, and let b < d be its height.
The set r = ran h_d n b is finite, so r and the finite functions f_d|r, for f in Phi_n, are in N. By (i) there is p' <= p_n in N whose coordinates in Phi_n have height above max r and agree with f_d on the part of r above their old height. Let p_{n+1} <= p' be in D_n n N. Its heights are below b, so its coordinates in Phi_n make no error
at points of ran h_d added in this step. Arrange that the Phi_n increase and exhaust the supports. The union q has height d in each coordinate, and in coordinate f it differs from f_d only at points decided before f entered Phi_n, which are finitely many. So q is a condition.
(iii) Let S be a Souslin tree and A a name for a maximal antichain, both in M. Treat also the countably many nodes t of S of height d. With N and p' as before, the set of x in S such that some r <= p' forces x to be above or equal to a member of A is dense and open in S, and it is in N. As S is Souslin, t|b is above a member of this set in N. Take p_{n+1} below the corresponding r in N.
In the end q forces each node of height d to be above a member of A of height less than d. (iv) No condition is imposed at d. If f and h(f) are both in M1 then h(f) is in both models, so h(h(f)) = h(f) and f = h(f). Hence the unions of the two sequences agree on common coordinates. QED

**Iteration (standard, checked only in outline).** Take a countable-support iteration of length omega2 over CH, in which U_E is used cofinally often and the other iterands are proper and satisfy the isomorphism condition. U_E satisfies that condition only for models of height in T. This is enough for the usual proofs of the aleph2-chain condition and of CH at earlier stages: they choose
countable models with a given parameter, thin out by CH, and use only the common height of the models chosen, which may be taken in T because T is stationary. All iterands are fully proper, so omega1 and the stationarity of E and T are kept. *Not possible with isomorphic models of height in E:* two families f and h(f) may differ at d. This agrees with the
theorem of Devlin and Shelah that full uniformization on a club gives 2^aleph0 = 2^aleph1. **To formalise:** the iteration theorem in `Forcing/ProperIteration` assumes `IsPicIn` for all models. It has to be stated for models of height in a stationary set.

**Theorem 11.** *not F* holds in some model of **every power S, plain S, power T and plain T row of the thirteen cells other than 2, 6, 9**, and of the row CH with a Souslin tree.
*Proof.* Start with CH, diamond and 2^aleph1 = aleph3. For the S rows take the library's iteration with R for the power S row and use U_E at cofinally many further stages. For the T rows do the same without R. Values: by section 4 the proofs for these rows use an added iterand only through total properness, the isomorphism condition and definability. All the iterands other than R keep Souslin trees, and
so does U_E, so a Souslin tree of the ground survives when R is left out. By the chain condition each family f of the last model is in an earlier stage, and a later U_E uniformises it. So U_w(E) holds, and F fails. The power rows have 2^aleph1 > c, so they have no uncountable Q-set. The collapse of 2^aleph1 to aleph2 adds no omega1-sequences and gives the plain rows. For cells 11 and 12 the partition promises exclude partitions
directly; no forcing with a tree is needed at the end.
*CH.* Iterate U_E alone over CH and diamond. For M of height in T every generic sequence in M has a lower bound, found coordinate by coordinate from (iv), so no reals are added. A ground Souslin tree survives. QED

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
(The construction follows the pattern of Kunen's compact L-space under CH and of later work by Kunen and van Mill on Corson compacta with measures. I did not read these papers, and do not know whether the statement is in print.)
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
*Proof.* (a) The models of Theorem 11 have a Souslin tree and U_w(E). Use Theorem 12 (i). (b) The iterands in the models of Theorem 11 for these cells are partition promises or Sacks forcing, R, and U_E. The first two have the Sacks property and the others add no reals. The Sacks property is kept by countable supports (published, Shelah; not read), so the slaloms of the ground capture every function and cof(N) = aleph1. Use Theorems 13 and 12 (i).
(c) The models of the library use the coding posets of Judah and Shelah, partition posets (cell 12), and Souslin trees, all with the Sacks property. So cof(N) = aleph1, and Theorem 13 applies. QED
In (b) there is no Souslin tree and no uncountable Q-set. So not Hp needs neither.

## 8. Rules in ZFC

* ~E => ~F.  F+ => F.  F+ => Hp.  U => ~F.  Co => Hp.
* ~O, ~E => ~Hp (Theorem E). cof(N) = aleph1, ~E => ~Hp (Theorem 13). LC, U_w(E) => ~Hp, in particular ~O, U_w(E) => ~Hp and cof(N) = aleph1, U_w(E) => ~Hp (Theorem 12). LC, ~E, Hu => ~Hp.
* BN decides neither F nor Hp. **E together with ~BN decides neither** (Theorems 11, 14). X decides neither. ~F does not imply ~Hp (model 4). Hp does not imply Co (model 2, or Theorem G).
* New principles for the working list: **U_w(E)** (or U), **LC**, **cof(N) = aleph1**.

## 9. The 101 rows

"Realised" here means by a proof in this file or a cited one, over models which are in Lean or are described above. No large cardinal is used. The new models of section 7 are not yet in Lean.

| | decided by a rule | both values realised | only one realised | none |
|---|--:|--:|--:|--:|
| F | 35 (false) | 53 | 8 (true) | 5 |
| Hp | 18 (1 true, 17 false) | 23 | 9 true, 10 false | 41 |

* **F.** False by rule: the 32 Q rows, both rows t > aleph1, MA(aleph1). Both values: CH T, and power and plain, T and S, of the thirteen cells other than 2, 6, 9 (1 + 52). Only F: the four rows with E of cell 6 and of cell 9. None: CH S, and the four rows with E of cell 2.
  F is realised in 61 rows: F+ in 31 (CH T; power T and plain T of the thirteen cells other than 2, 11, 12; power S and plain S of 6 and 9), the others by Theorem C, Corollary 9 and Theorem 7.
* **Hp.** By rule: true for MA(aleph1); false for t > aleph1 with a tree and the 16 Q T rows (those of cells 2 and 6 are not known to occur). Both values: CH T, and power T and plain T of cells 1, 2B, 3, 4, 5, 6B, 7, 8, 10, 11P, 12P (1 + 22). Only true: the T and S rows with E of cells 6 and 9 (8), and t > aleph1 S.
  Only false: power T and plain T of 11, 12 (4); power S and plain S of 12, 12P (4); Q S of 12, 12P (2). None: Q S of the other 14 cells; CH S; the four rows with E of cell 2; power S and plain S of 1, 2B, 3, 4, 5, 6B, 7, 8, 10, 11, 11P (22).
* **The pair (F, Hp).** Decided by rules in 18 rows: (0,1) for MA(aleph1), (0,0) in the 17 others. In the other 17 rows without E, F is false and Hp varies: (0,1) is realised for t > aleph1 S, (0,0) for Q S of 12 and 12P, and nothing is known for the other 14 Q S rows.
  In the 66 rows with E: (1,1) and (0,0) are both realised in 23, only (1,1) in 8, only (0,0) in 8 (power T, plain T of 11, 12; power S, plain S of 12, 12P), and in 27 no pair is realised. In 22 of these 27 both values of F are realised and Hp is not known in the models.
  **The pairs (1,0) and (0,1) are not realised in any row with E.** (1,0) would refute F => Hp.

## 10. Remaining items: attempts, where they stop, what to try next

These are records of attempts, not claims about difficulty. No systematic literature search was made for any of them.

**A. not Hp in the S rows of cells other than 12, 12P (22 rows with E, and Q S).** By Theorem 12 it is enough to keep one family with LC while all Souslin trees die, with U_w(E) for the rows with E, or a Q-set and b > aleph1 for Q S of cells 1, 2B, 5, 6B.
1. *A property kept by every poset without new reals.* For the space of Theorem 13 let (N) say: for each closed set G of a countable stage, only countably many a have K_a n G null and not empty. (N) gives LC, and R, U_E and Souslin trees keep it, because it is about reals. **It stops** at posets which add reals without the Sacks property. A Cohen real gives a closed null set which meets uncountably many K_a.
   For wide trees, or forcings which keep one point random over N[G], the known preservation arguments give a generic condition for one point at a time, and here one condition is needed for all K_a with a at least the height of N.
2. *sigma-centred posets keep LC* (proved: if p_x forces a_x into the set, for uncountably many x in one centred piece, finitely many of the cones cover a later one, and a common lower bound gives a contradiction). Finite-support limits keep it too, as for Souslin trees. So for cells 1 and 5 one can iterate as in "coherent tree" with an LC family in place of S. **It stops** at a Souslin tree T that appears later and forces LC to fail for the family. Forcing with T is then not allowed, and I have no ccc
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
2. *Cell 9 by countable supports.* Alternate Miller forcing with the posets PT_{f,g} of Bartoszynski and Judah, R (for S rows) and U_E. All are almost omega^omega-bounding, so b = aleph1. If all keep ground reals non-null, then non(N) = aleph1, and hence s = cov(M) = aleph1. PT_{f,g} makes the old reals meagre and Miller forcing gives d > aleph1. CONDITIONAL on the properties of PT_{f,g} and Miller forcing, which I recall from their book and have not checked, and on PT_{f,g} keeping Souslin trees for the T rows.
   This would give not F in the four rows with E of cell 9, and not Hp in its T rows.
3. *Cell 6* needs in addition the failure of Borel's conjecture with b > aleph1 = cov(M). Laver forcing with U_E gives Borel's conjecture, so it realises cell 6B. **It stops** at keeping one uncountable strong measure zero set along an iteration that adds dominating reals and no Cohen reals. *Next:* check 2; for cell 6 try aleph1 random reals only, where Theorem A does not apply.

**G. Cell 2.** Models of its rows are not known, so nothing can be said for F or Hp with E. If a power T row is realised by countable supports over CH, Theorems 11 and 14 (a) apply to the same iteration.

## 11. Sources

* **Gruenhage-Koszmider, Fund. Math. 149 (1996) 275-285.** Whole text read, with the proofs, in the publisher's PDF (matwbn.icm.edu.pl). The proof of Lemma 1 and the use of MA in the main proof were checked for section 6. I did not rederive every other step. It relies on Balogh (Canad. J. Math. 38 (1986)) and Gruenhage-Michael, which I did not read. The library proves
  a statement of Balogh's kind (`normal_locallyCompact_t2_metalindelof_paracompact_of_cwh`).
* **Gruenhage-Koszmider, the same volume, 143-166.** Whole text read, including the consistency proof (Section 2). I did not rederive it.
* **Taylor 1981.** Introduction, Theorem 2.1 with proof, the statement of Theorem 3.1 with its proof, statements of 4.1, 4.2, 4.4-4.6, Theorem 5.1 with proof (its ground is V = L).
* **Devlin-Shelah 1979.** Introduction and Section 3 from Theorem 3.4 on; the middle was only searched.
* **Larson-Tall 2010, preprint.** Statement of Lemma 14, the paragraph after it and the beginning of the proof. The proof of Theorem C is given above.
* **Not read, recalled:** Bartoszynski's characterisation of cof(N) by slaloms; Shelah's preservation theorems for countable supports, and the chain condition from isomorphic models; Kunen, and Kunen and van Mill, on compact L-spaces and Corson compacta; Bartoszynski and Judah, *Set Theory*, on PT_{f,g}; Tall on PFA(S)[S].
* **Not read:** Shelah's paper on Whitehead groups; Yakovlev (the fact used is in Lean); Watson's paper on uniformization and Suslin lines (Proc. Amer. Math. Soc. 98 (1986)), which the Lean file credits with the idea of replacing isolated points; Miyamoto's iteration theorem, used as in `universe-combinations.md`.
* **Lean files read, nothing run:** `CorsonCompacta/{Selections,Space,Suslin,Answers}`, `LadderCones/{Space,Compact,Raise}` and parts of the rest, `Forcing/TreePoset/{Poset,Promise,Fusion,Main}` and `Forcing/NoNewReals/Run` in part, `Forcing/MixedIteration/Model`.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
