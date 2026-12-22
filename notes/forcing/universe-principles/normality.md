# Parcel `normality`: F and Hp

F: every normal first countable T1 space is aleph1-collectionwise Hausdorff (aleph1-cwH).
Hp: every completely normal Corson compactum is hereditarily paracompact.

Labels: PROVED HERE = a paper proof in this file, not formalised; PUBLISHED (read) = I read the statement in the paper, and the
proof only where section 10 says so; LEAN = the named declaration. CONDITIONAL and GUESS mean what they say.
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

By Theorem 3, diamond for stationary systems at aleph1 alone gives Hp. I do not know whether F gives Hp: the sets K_a have character aleph1.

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

**Setting.** CH holds, and S is a coherent Souslin tree of sequences, closed under finite modifications, with infinitely many successors at each node. If b is a generic branch and s' in S has the height of some s in b, then exchanging s for s' in b
gives a branch b' with V[b'] = V[b]. A *suitable name* T has a root s_T in S which forces T to be a normal Souslin tree of countable binary sequences closed under restriction, and nodes of S of height alpha above s_T
decide T n 2^alpha. Every S-name for a Souslin tree reduces to a suitable one, by inserting nonbranching levels. A *node* is a triple (T,s,t) with s >= s_T, s forcing t in T, and s, t of the same height. Nodes of the same T are ordered in both coordinates.
They form the tree of S * T. **If a is an antichain of nodes of T, then {t : (T,s,t) in a, s in b} is an antichain of T** for each branch b.

**The poset R_S.** In V[b], a *promise* is a set Z of finite sets of nodes, each of one height, such that each member has members of Z above it at all greater heights. ("w' is above w" means that each node of w' is above one of w.) A set w is *free* for a
if no node of w is above a node of a. Z *spreads over* a at alpha if for each finite set e of nodes some w in Z of height alpha is disjoint from e and free for a. A condition is (a,F), where a is a countable antichain of nodes,
F is a countable set of pairs (y,Z) with y in S forcing Z to be a promise, and

* there is alpha above the heights of a with y forcing that Z spreads over a at alpha, for all (y,Z) in F;
* if a has a node of T, then some (s_T,Z) in F is such that each member of Z is forced to have a node (T,b|beta,t).

The order is reverse inclusion. For the promise consisting of all {(T,b|beta,t)} the second clause is clear.

**Lemma 4.** (i) Spreading passes to greater heights. (ii) In V[b] each nonempty promise Z spreads over the empty set at some height.
(iii) Below each condition, for each T, s >= s_T and beta, there is a condition with a node (T,s',t), s' >= s, of height above beta.
*Proof.* (i) Restrict e to alpha, choose w there, and go up. (ii) Let M' contain Z and b, with height eps. Let w be in Z n M' and let (T,s',t') be a node of height eps, T in M'. The branch b' through s' got from b is in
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
For (iv), S and countable ordinals are fixed by the isomorphism h. In addition choose members of level delta of the promises h(Z), disjoint from h(B_n) and free for h(a_n), and put their preimages, which are branches as in Lemma 5, into B_{n+1}. A tree in both models is fixed by h, so h(a_n) and
a_n have the same nodes of it. Hence the union of both sequences is a condition. QED

**Theorem 7.** F holds in some model of every **power S** and **plain S** row outside cell 2.
*Proof.* Cells 6 and 9 are in Theorem A(1), and plain S of cells 1 and 5 in Theorem C. For the other thirteen cells start with CH, diamond and 2^aleph1 = aleph3, and take the iteration given in `universe-combinations.md` for the power S row with
R_S in place of R. The facts used there about R are that it is proper, adds no reals because every generic sequence for M has a lower bound, and has the property (iv). So the preservation arguments for cardinals, P-points, the Laver property, splitting families and partitions, and the
aleph2-chain condition, apply without change. The other iterands (Mathias, Cohen, Hechler, Laver, Miller, Sacks, narrow sets, big families, wide trees, partition promises) keep every Souslin tree, and Miyamoto's theorem gives that S is Souslin at the end. Now force with S.

* F holds by Theorem C. There is no uncountable Q-set, t = aleph1, and c, 2^aleph1, the five cardinals of the table, Borel's conjecture when b > aleph1 (or its failure) and a partition of [0,1] into aleph1 closed sets are kept, by the list in "Forcing with one of two Souslin trees".
* Souslin's hypothesis holds. An S-name for a Souslin tree appears at an intermediate stage, where it is also Souslin after S. The next R_S destroys it.
* In cells 11 and 12 no partition appears, by Lemma 8.

Theorem D gives the plain rows. QED
The properties of R which this uses are taken from the descriptions in `universe-combinations.md`. I did not check the Lean proofs of the thirteen rows for other uses of R.

**Lemma 8.** Over the models with partition promises, forcing with a Souslin tree S of the ground adds no partition of 2^omega into aleph1 closed sets.
*Proof.* Let s0 force (K_i) to be one. S adds no reals, so some s >= s0 decides the complement T of the union of the basic open sets covered by countably many K_i. T is not empty, and s forces that no K_i contains a nonempty relatively open part of T. Let F be the set of all closed C such that some s' >= s forces C to be some K_i. It has at most aleph1 elements, none
contains a nonempty relatively open part of T, and by the aleph2-chain condition F and T are in an intermediate model. So (T,F) is a condition at every later stage, and by density some later stage adds a point of T in no element of F. But s forces that point to be in some K_i. QED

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
*Layer.* Let T be a normal Souslin tree of countable sequences with infinitely many successors at each node, and Y the compact space of paths (downward closed chains) of T, a subspace of 2^T. For t in T let C_t be the clopen set of paths containing t. These sets separate points, are not empty, and each path is countable. Enumerate T as (t_a) and let a have the word
t_a at every level n in X_a.
*Y is hereditarily Lindelof.* Let W be the union of a family U of open sets. For t in T let x_t be the path ending with t, and P = {t : x_t in W}. For t in P choose U_t in U and a finite set e(t) of successors of t such that U_t contains all paths which contain t and miss e(t). The set of u such that some t < u in P has u above no element of e(t), or no element of P is above or equal to u, is dense and open. Let M be a countable
elementary submodel containing all this, of height delta, and x in W. We show that x is in a member of U n M. If x is in M this is clear. Otherwise x has length at least delta or is a path of limit length without upper bound in T. If x has limit length and no upper bound in T, then C_t is contained in a member of U for some t in x. If t can be taken of height less than delta, it is in M and we are done. If not, x has length greater than delta and x_t is in W for such a t.
In the remaining cases let u be the node of height delta above x|delta. Then P has elements above or equal to u, or (if x has length delta) arbitrarily high elements below u. Since u is above an element of the dense open set in M, there is t < u in P n M with u above no element of e(t). So x is in U_t.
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

## 7. Rules in ZFC

* ~E => ~F.  F+ => F.  F+ => Hp.  U => ~F.
* Co => Hp.
* **~O, ~E => ~Hp** (Theorem E). No condition on b is needed.
* BN decides neither F nor Hp. X does not decide F. ~F does not imply ~Hp (model 4). Hp does not imply Co (model 2, or Theorem G).

## 8. The 101 rows

* **F is false in 35 rows**, those with an uncountable Q-set: the 32 Q entries, both rows t > aleph1, and MA(aleph1). No rule decides F in the other 66.
* **F is realised in 61 of these 66 rows.** F+ in 31: CH with a tree; power T and plain T of the thirteen cells other than 2, 11, 12; power S and plain S of cells 6 and 9. F by Theorem C in plain T of cells 11, 12 and plain S of cells 1, 5; by Corollary 9 in power T of cells 11, 12; and by Theorem 7 in the
  remaining 13 power S and 11 plain S rows outside cell 2.
  The other five are CH with Souslin's hypothesis (CONDITIONAL, section 4) and the four rows of cell 2, which are not known to occur.
* **Hp is true in 1 row** (MA(aleph1)) **and false in 17**: t > aleph1 with a tree, and the Q T rows of all sixteen cells. Two of these, the Q T rows of cells 2 and 6, are not known to occur. No rule decides Hp in the other 83: the 16 Q S rows, t > aleph1 with Souslin's hypothesis, and the 66 rows with E.
  Hp is realised in the 31 rows with F+ and in the row t > aleph1 with Souslin's hypothesis. Its failure is realised in at least one of the two CH rows.

## 9. The open items compared with cell 2

None of these concerns a library model. **The obstruction for cell 2** is that no model of any kind is known. The known route needs a proper forcing over CH that adds a dominating real, captures a set X' along every function and leaves a set X avoiding narrow sets, all this
persisting at countable-support limits, and cell 2 needs s > aleph1 as well. So it is a preservation theorem for several requirements that pull against each other.

1. **F with CH and Souslin's hypothesis.** Much easier than cell 2. The forcing is given, its single step is proved, and the iteration theorem is a repetition of a proof that exists in Lean for R. I expect it to be true.
2. **F in the four rows of cell 2.** Contained in cell 2. If a power T or plain T row is realised with a pair of Souslin trees with ccc product, forcing with one gives F by Theorem C.
3. **Hp in the Q S rows**, that is, with an uncountable Q-set and Souslin's hypothesis. Here models are known (except in cells 2 and 6), and the question is which way Hp goes.
   * *Failure by Theorem E* needs a tree at the end. If (t_a) is a sequence of distinct nodes with an uncountable antichain, cover fails for that antichain, because F_n is finite. If the tree has an uncountable branch, the compactum is not Corson. So other layers are needed.
   * *Failure by finite trees.* Gruenhage-Koszmider, Fund. Math. 149 (1996) 143-166 (introduction and Proposition 1 read) use the layers omega1^{<=n} and no Souslin tree, with a countable-support iteration of Judah-Shelah coding over CH. Their condition (iii) gives our `cover`. The authors state that MA(aleph1) and
     every uncountable finite-support iteration destroy the stronger condition (**) which they use. So their construction suits at most the cells built with countable supports.
     **Missing for cells 11 and 12:** Souslin trees used as iterands should keep condition (iii). For a new set A in V[b] each set of a decided by one node of the branch is covered, but the uncountably many covers need not be replaced by one. This is one requirement on an iteration that exists, so it looks weaker than cell 2.
   * *Truth by the method of Theorem G* meets a real obstacle if b = aleph1. **The poset P of Lemma 1 can add a bound for uncountably many members of an unbounded family (b_xi : xi < omega1) of increasing functions.** Take indices g(m,k) and a(xi), and points y(xi,j), with y(xi,j) in B(g(m,k)) iff m >= j and k <= b_xi(m), B(a(xi)) empty, Y_{a(xi)} = {y(xi,j) : j < omega}, and countable sets of new points for the g(m,k). The hypotheses
     of the lemma hold: a finite set of g(m,k) covers only finitely many points of Y_{a(xi)}. If A is the generic set, every m has some g(m,k) in A by density, and the least such k is a function of m. If a(xi) is in A and y(xi,j) is in the range of its function, then k > b_xi(m) for g(m,k) in A with m >= j. So this function bounds b_xi. By the ccc some condition forces uncountably many a(xi) into A.
     Hence one would have to treat only those families that come from Corson compacta, or find another proof. The analogous problem with a_xi splitting late reals arises in cell 5.
   This is one conflict (Q-set coding and Hp against b = aleph1), where cell 2 has at least three requirements. I do not claim that it is as hard as cell 2.
4. **Hp in the 35 rows with E where F+ is not known**, for instance those of Theorem 7. Forcing with S last gives F and not obviously Hp. A positive answer to item 5 would settle 30 of them. No forcing obstruction is involved.
5. **F => F+? F => Hp?** ZFC questions about replacing character aleph1 by countable character in Lemma 1. A model of F without Hp would answer both. This is not comparable with cell 2, and I found no obstruction to either answer.
6. **Not F with neither CH nor a Q-set.** An iteration must uniformize one ladder system and keep a witness against uncountable Q-sets, or avoid adding a final generic object of the kinds in Theorems A, B, C. The form is that of cell 2 (a preservation theorem for an iteration), but with one requirement to be kept. I have made no serious attempt.
   That adding reals restores F is proved only for the extensions in section 4.

I have not searched the literature systematically for any of these items and do not claim that they are open there.

## 10. Sources

* **Gruenhage-Koszmider, Fund. Math. 149 (1996) 275-285.** Whole text read, with the proofs, in the publisher's PDF (matwbn.icm.edu.pl). The proof of Lemma 1 and the use of MA in the main proof were checked for section 6. I did not rederive every other step. It relies on Balogh (Canad. J. Math. 38 (1986)) and Gruenhage-Michael, which I did not read. The library proves
  a statement of Balogh's kind (`normal_locallyCompact_t2_metalindelof_paracompact_of_cwh`).
* **Gruenhage-Koszmider, the same volume, 143-166.** Abstract, introduction, Proposition 1 with proof, statement of Proposition 2, start of Section 2. The consistency proof was not read.
* **Taylor 1981.** Introduction, Theorem 2.1 with proof, the statement of Theorem 3.1 with its proof, statements of 4.1, 4.2, 4.4-4.6, Theorem 5.1 with proof (its ground is V = L).
* **Devlin-Shelah 1979.** Introduction and Section 3 from Theorem 3.4 on; the middle was only searched.
* **Larson-Tall 2010, preprint.** Statement of Lemma 14, the paragraph after it and the beginning of the proof. The proof of Theorem C is given above.
* **Not read:** Shelah's paper on Whitehead groups; Yakovlev (the fact used is in Lean); Watson's paper on uniformization and Suslin lines (Proc. Amer. Math. Soc. 98 (1986)), which the Lean file credits with the idea of replacing isolated points; Miyamoto's iteration theorem, used as in `universe-combinations.md`.
* **Lean files read, nothing run:** `CorsonCompacta/{Selections,Space,Suslin,Answers}`, parts of `LadderCones`, `Forcing/TreePoset/{Poset,Promise,Fusion,Main}` and `Forcing/NoNewReals/Run` in part, `Forcing/MixedIteration/Model`.

*This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
