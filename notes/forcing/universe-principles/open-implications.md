# Undecided implications between the 27 properties

The property tables record which combinations of the 27 properties occur in a model of ZFC and which are refuted. This note collects what is known
about pairs, and about values in single rows, that are not decided: necessary conditions on a witness, partial results, and the points where
known methods stop. Letters and rows are as in [universe-properties](../universe-properties.md) and
[universe-combinations](../universe-combinations.md); the labels PROVED HERE, READ, LEAD and so on are explained in the [README](README.md).
"File n" stands for the note of that name in this directory. Nothing here is claimed to be a question which is open in the literature: for most items no
systematic search was made.

## 0. The undecided pairs at the time of writing

For current results see the [signed implications](../universe-implications.md) and
[the fourteen-property table](../topological-models/pairs.md). In particular,
[F implies Hp](../topological-models/first-countable.md). Countermodels now
refute Al ⇒ J, K ⇒ Hp, L ⇒ Hp, B ⇒ J and Tr ⇒ J.

The following table records the earlier calculation. Of the 1,404 signed pairs of different letters 47 were undecided even when models and rules proved only on paper are counted
(`uv run python -m topology_by_example.universes implications --level paper`):

| Premise | possible consequences | where |
|---|---|---|
| I | BN, X, D, ~Me, ~R, ~M, E, ~Z, Pa, ~L, ~K, T, J, ~V, ~Mp, ~Tr | [property-I-10](property-I-10.md), [-11](property-I-11.md), [-12](property-I-12.md), [check 15](property-I-check-15.md) |
| Al | D, ~L, ~V, J, ~I | sections 3 and 4; [joint-values-2](joint-values-2.md), 7.1 and 8 to 10 (Al => D); [al-6B](al-6B.md) |
| K | L, N, B, Hp, ~Mp | section 2; [joint-values-1](joint-values-1.md), section 14; [joint-values-3](joint-values-3.md), section 1 (K => B) |
| Mp | ~R, ~Z, J, ~Tr | section 5; [menger-alpha-8](menger-alpha-8.md), [its check](menger-alpha-check-8.md) |
| C, Co | B, ~I, ~Mp | section 6 for B; menger-alpha-8 for Mp |
| Hu | ~I, ~Mp | property-I-10 to -12; menger-alpha-8 |
| L | Hp, ~Mp | joint-values-3, section 2; joint-values-2, 7.4; [joint-values-9](joint-values-9.md), section 2 |
| A | N, B | section 8 for B; joint-values-1, sections 13, 15 and 16 for N |
| N | B | joint-values-1, section 14; [joint-values-5](joint-values-5.md) |
| T | ~V | section 13; joint-values-1, section 1 |
| B | J | [joint-values-4](joint-values-4.md), section 4 |
| Tr | J | section 7; joint-values-4, sections 1 to 3 |
| F | Hp | section 1 |

I holds under CH. It fails if s = aleph1 < c, and if s < c with a cofinal set of s-many countable subsets, as when s < aleph_omega (rules `splitting-number-aleph-one, ~ch => ~I` and `SL => ~I`). The question behind the pairs with I is whether I can hold with s = c > aleph1. The later sections are about rows in which one value of a property is known and the other is not.

## 1. F => Hp
The [two cases of the proof](../topological-models/first-countable.md) are now verified in Lean.
The earlier attempts, the necessary conditions on a universe with F and without Hp, and a normal form for its witnesses are in one manuscript,
[f-implies-hp](f-implies-hp.md). See also [joint-values-8](joint-values-8.md) for F together with Tr, N, K and A.

## 2. K => L and K => N
Letters: C is t>aleph1. No model of K with ~L or ~N is known, and no proof of either implication. K => N: `joint-values-1.md`, section 14, which also
shows that the two known ways to ~B (LS, and Dow's space) refute N and K, and that a locally compact witness for K with ~N refutes K => L at the same time.

### 2.1 Under t>aleph1 one dichotomy gives both K and L (PROVED HERE)
**(D)** For every P-ideal I of countable subsets of omega1 there is an uncountable B in omega1 such that either all countable subsets of B are in I, or no infinite subset of B is in I.
(D) follows from the P-ideal dichotomy.

**Theorem.** *Assume t>aleph1 and (D). Then K and L hold.*

Used throughout: t = p (Malliaris and Shelah), so p>aleph1, and b>aleph1.

*K.* Suppose that K fails. There are a compact HS space X, points x_a (a<omega1) and open V_a containing x_a, with x_b not in cl V_a for b>a. Let I be the set of countable A such that {b in A : x_b in V_a} is finite for all a. I is a P-ideal, since b>aleph1. Let B be as in (D).
1. If all countable subsets of B are in I, then each V_a contains only finitely many x_b, b in B. So {x_b : b in B} is an uncountable discrete set, and X is not HS.
2. Otherwise let A be a countable subset of B with {x_b : b in A} dense in {x_b : b in B}. *Finitely many V_a contain x_b for almost all b in A.* If not, the sets {b in A : x_b not in V_a}, a<omega1, have the strong finite intersection property, and by p>aleph1 they have an infinite pseudo-intersection, a subset of A which is in I. So the closure of {x_b : b in A} is contained in the union of finitely many cl V_a and a finite set. This union contains only countably many x_b, but it contains x_b for all b in B. Contradiction.

*L.* Suppose that L fails. There are a compact HL space Y, points c_a (a<omega1) and open s_a containing c_a, with cl s_a disjoint from the closure of {c_b : b<a}. Let I be the set of countable A such that {b in A : c_a in s_b} is finite for all a. I is a P-ideal as before. Let B be as in (D).
1. If all countable subsets of B are in I, then a -> {b in B : c_a in s_b} is a set mapping on B with finite values. It has an uncountable free set, which gives an uncountable discrete subset of Y. So Y is not HL.
2. Otherwise, as in 2 above, for each d<omega1 there is a finite F_d such that for every b in B below d some c_a with a in F_d is in s_b. (The finitely many exceptions b are served by c_b.) For uncountably many d the size of F_d is the same number n. Take a uniform ultrafilter on this set of d, and let z_1,...,z_n in Y be the limits of the points of F_d in a fixed enumeration. Then each b in B has some z_i in cl s_b. So one z = z_i is in cl s_b for uncountably many b. The point z is in the closure of {c_a : a<omega1}, and Y is first countable, so z is in the closure of {c_a : a<e} for some e<omega1. For b>e with z in cl s_b this is a contradiction. QED

**What this says about the question.** With t>aleph1, K cannot be obtained in a model of ~L by forcing (D) for all P-ideals on omega1, in particular not by the posets P(I) of `perfect-normality-4.md` 7.3 for all P-ideals: they destroy every compact L-space. In a model of t>aleph1, K and ~L, the ideal of a compact L-space must violate (D), while the ideals of all compact right-separated spaces as above which are HS must be made to satisfy it. This excludes a method, not the model.
For t=aleph1 (cells 1 and 5) step 2 is not available, and the theorem says nothing.

### 2.2 Realising K with ~L: where it stops
1. *(PN) and finite free sets.* For a name of a compact S-space take a nice extension with an ultrafilter W containing uncountably many conditions, as in `perfect-normality-16.md` 2.1. W decides a compact right-separated space X_W, and (PN) for the poset of finite free sets would follow from an uncountable free subfamily of the given finite sets in a further nice extension. **Stop:** X_W need not be HS, and to add the free subfamily one needs a poset for X_W which keeps (O^m). This is the original problem again.
2. *Totally proper posets with promises.* Let a condition p, a name E of an uncountable set of objects, and a tuple t of level d be given. If (O^m) is to be kept, one needs an extension of p in the submodel which forces into E an object going to t, and whose new points lie in the prescribed neighbourhood. If this fails for uncountably many d, the failing neighbourhoods give a promise. **Stop:** the promise serves each extension at uncountably many levels d', but nothing says that its object goes to the tuple chosen at one of these d'. This is the stop of `joint-values-1.md` 14.5, not removed.
3. *Is there a reason for the stop?* By 2.1 it is a real one for P(I) with arbitrary I, when t>aleph1.

### 2.3 Proving K => L: where it stops
For c_a, s_a as in 2.1 let x_b in 2^{omega1} be the characteristic function of {a : c_a in s_b}, and X the closure of all x_b. X is compact and the x_b are right-separated in it, so X is not HL. If X were HS, K would fail. **Stop:** limits of the x_b need not come from open sets of Y. For the space K0 of `perfect-normality-9.md` one expects limits which are characteristic functions of the cones of an uncountable antichain of nodes; they would form a discrete set, so that X is not HS (not proved). One would have to choose the s_b so that this does not happen.

## 3. Al => ~L
Al with L is not realised, and Al => ~L is not proved. Realising it in cell 5 by finite supports is discussed in `joint-values-2.md`, 7.3: small hitting
subfamilies are needed, and the free-set poset may destroy an omega-hitting family of the stage model. Refuting: Al with c = aleph2 gives cov(N) = aleph1, but
no proof is known to us that cov(N) = aleph1 gives a compact L-space. Another approach is to destroy compact L-spaces by posets with property (H).

*Plan.* Start over CH with 2^{aleph1}=aleph2. Iterate with countable supports, length w2: Laver forcing, and for each compact L-space of an intermediate model a poset which destroys it. If all posets have property (H) of `menger-alpha.md` 2.12, then SH and b>aleph1 hold at the end, so Al holds; and L holds by the bookkeeping of `perfect-normality-12.md` 1.5.

**3.1 Setting** (12, 1.1). K compact, x_d in K for d<w1, E_d=cl{x_e : e<d}, U_d open, x_d in U_d, cl U_d disjoint from E_d, K the union of the E_d. R(z)={d : z in cl U_d}. If z is in E_c then R(z) is a subset of c.

**3.2 Lemma (PROVED HERE).** *Let E be a family of finite subsets of w1 with members above every c<w1, and n>=1. There is a finite E' in E such that for all z_1,...,z_n in K some rho in E' is disjoint from R(z_1) u ... u R(z_n).*
Proof. For finite E' let C(E') be the set of z in K^n for which each rho in E' meets R(z_1) u ... u R(z_n). It is closed, since rho meets this union iff some z_i lies in the union of the cl U_d, d in rho. If the lemma fails, all C(E') are nonempty. They are directed downwards, so by compactness one z is in all of them. Take c with z_1,...,z_n in E_c. A member of E above c is disjoint from all R(z_i). Contradiction. QED

*Use.* In 12, 1.4 clause (Q) seems to be used only through "any n traces together miss some rho_i" (this is what 12 states and what check 13, 3.3 says). If so, Q_K serves for every K, and case (M) with its measure algebra is not needed. This was not compared with `perfect-normality-9.md`, section 5; it is a remark, not a claim.

**3.3 Why 12 does not give Al as it stands.** Measure algebras add random reals; used cofinally often they give cov(N)=c, and SH implies cov(N)=aleph1. By 3.2 they may be avoidable. But Q_K is a finitely branching tree poset with norms, and (H) appears to fail for it, for the reason in `menger-alpha.md` 2.13: take B with few nodes on each level which still hits every infinite set of N; norms do not allow a condition to stay in B infinitely often. (GUESS, not written out.)

**3.4 Infinite branching, and the point of failure.** Replace norms by: at each node above the stem, for each finite union B of traces and each finite a in w, infinitely many successors give no new point of B a value in a. Filling, pure decision and fusion seem to go through with 3.2 (LEAD). *(H) fails for this poset as defined, in the following case.* Let the successors of a node add single points e_i, i<w, let A_c be the set of the i for which e_i is chosen and gets the value c (suppose each A_c is infinite), and let B hit every infinite set of N with B contained in {i : e_i in R(x_d)} for some d>=N n w1. If every A_c meets B, each value c is taken by some e_i in R(x_d), so no value is left for x_d. So a point x_d must be allowed to be dropped, and only uncountably many need to survive.
*Case (M) of 12, 1.2* looks better. With a measure nu on K, nu(E_c)=0 for all c, and x_d avoiding the null sets listed so far, a sequence of sets W_i whose characteristic functions converge weakly to h has this property: for each infinite B, almost every z with h(z)<1 is outside W_i for infinitely many i in B. (For if W_i contains Y for almost all i in B, then h=1 almost everywhere on Y.) This suggests a poset which keeps almost every point. LEAD, no poset was defined.
*Stop:* case (Q), where no measure lives outside all E_c. There no sigma-ideal on K is known for which some sequence rho_i in E satisfies: for each B hitting N, the set of z whose trace meets rho_i for almost all i in B is in the ideal. The version with meagre sets fails if a nonempty open set lies in W_{rho_i} for all i in an infinite B, and reservoirs of allowed points which shrink add reals that may themselves violate (H).

## 4. Al => ~V
Not decided; `joint-values-2.md`, 7.2. The candidates for Al with V are the plain models of the cells 5 and 6B, or c >= aleph3. In a Hechler iteration of length omega3 later Hechler reals
dominate earlier ones, so the two generic objects of a partition are not mutually generic. For aleph3 Sacks reals side by side a fusion gives V (a plan, not written out);
it fails for Laver forcing, whose fusion does not allow longer stems, and with Hechler reals added the known proof of Al is lost. On the other side, Al gives t < b = d and s < b, V gives
2^t = c and no failure of 2^k = c for k < s, and these do not contradict each other in cells 5 and 6B, plain.

## 5. Mp => J and Mp => ~Tr
### 5.1 Mp => J: a plan for a universe with Mp and ~J (cell 10 Q)
The steps (a) to (d) are not proved.

**Starting points.**
* `j-and-t-2.md`, Theorem 7: ~J in cell 10 Q, by a countable-support alternation of Miller forcing with coding posets
  Q(C,(h_x)); Lemma 20 there builds the conditions, Lemmas G and P give properness.
* `menger-alpha-3.md`, Theorem 9: Mp with an uncountable Q-set in cell 10 Q, by MR, MG and MA*.
* MR, MG, MB => Mp is in Lean (`menger_product_of_miller`,
  `lean/TopologyByExample/Theorems/MillerProduct.lean`).

**Plan.** Run the iteration of Theorem 7 with coding tasks only at successor stages and Miller forcing at limit
stages, and prove MR, MG and MB (called MA* in the notes on Mp) in the extension. Needed:

* (a) *MR.* Q(C,(h_x)) preserves a P-point U of the ground model. Idea: merge the fusion of Lemma 20, whose tests need
  to be met only infinitely often, with Prop. 7 of `menger-alpha-3.md`. Conditions branch only at levels in the sets E_i,
  so a name x can be decided on a long interval using finitely many nodes, each with an interpretation of x.
  Not checked: that values depending on nodes at E_i-levels inside a block do no harm, and that one can always pass to
  x or to its complement.
* (b) *MB.* The posets preserve good systems jointly with the tests: infinitely often the test is met by an m whose
  finite set of reals is m-good. This joint notion also has to pass Miller stages, limits and, in the case with a
  Souslin tree, the tree.
* (c) *MG.* By `menger-alpha.md` 2.11 (Miller forcing cofinally often). Its hypotheses are not checked for these posets.
* (d) *Limits.* For P-points the Lean results `csIter_generates`, `millerIter_pPoint_succ` and
  `TotallyProper.preservesPPoints` are the candidates; whether they apply to this iteration is not checked.

No obstruction to (a) is known, and no proof either. The other side, a proof of Mp => J, has not been tried.
A fallback is to put the tower or club codes into the light-slalom posets of `Forcing/RandomGuess`.

### 5.2 Mp => ~Tr
By the recorded rules, Mp with c = aleph2 gives MR and Me, hence PT, hence ~Tr. So a universe with Mp
and Tr has c >= aleph3; by `joint-values-2.md` 5.1 it also has r = u >= aleph2, u < d and a P-point with fewer than d
generators. With Hu or R it falls under open combinations already listed ('Mp, Hu'; 'Mp, ~Hu, R').
What is left is Mp, ~Hu, ~R, ~MR. There, `menger-alpha-8.md` (Theorem R) leaves only the case
add(Menger) > max{b, g}, since u < g gives b = u. The recorded failure of a proof of ~Tr (`joint-values-2.md` 5.2)
remains: extending a coherent sequence of permutations past length omega1 needs pseudointersections of
omega1-sequences.

See also `joint-values-2.md`, section 5, a rule for r = aleph1, and `menger-alpha-8.md` for the remaining cases of Mp with large invariants (Mp => ~R, Hu => ~Mp, K => ~Mp).

## 6. C => B and Co => B
C is t>aleph1. The attempts to preserve a counterexample to B, with the exact stop of each approach, are summarised in `property-B-4.md`, A.12, and in `property-B-proof-side.md`, section 8. MA(aleph1) with OCA(aleph1) implies B
(`property-B-proof-side.md`, 2a). MA(aleph1) gives K, so a proof of K => B would also prove that MA(aleph1) implies B (`joint-values-3.md`, 1.1).

## 7. Tr => J

**Refuted in Lean.** The [labelled crossing model](../topological-models/handoff.md#tr-without-j)
gives $Tr$ and $¬J$ together. The earlier approaches below are historical.

*Realising Tr with ~J.* One would like to run a countable-support iteration over CH with Tr (Silver, or random forcing) together with the uniformising posets for all pairs (C,h) of one ground tower; this would give UT, so ~J, in the cells 12 Q
or 11 Q. It fails: property (E), which the known proofs of Tr use, is false for the uniformising posets. By `joint-values-4.md`, Proposition 3, over CH every tower has two separated sets E0, E1 in its space that no proper poset with (E)
separates. So J holds in all models obtained from the theorems T' or T'' whose iterands have (E), whatever tasks are added; Proposition 5 there gives the same for the models of Theorem A''.
So a model needs another proof of Tr: either one that does not need (E) of all iterands, or a ground without CH.
*Best lead (SKETCH):* `joint-values-4.md`, section 3. Take a ground with a sigma-centred NSV tower and c = aleph2, and a finite-support iteration of length omega3 with killing towers of length omega2. It would give Tr and NM, so ~J. Its unchecked
points are listed at the end of 3.5 there: Dow's Lemmas 2.4 and 2.9 in this setting, the square with diamond, the stages at which N_d is taken, and the ground with 2^aleph2 = aleph3.
*Proving Tr => J.* A uniformising tower gives fillers of the pieces between consecutive members and not at the limits, so it does not give a coherent unfilled family, and no nontrivial automorphism results.

## 8. A => B
"B3" = `property-B-3.md`, "jv1", "jv3" = `joint-values-1.md`, `-3.md`. A, ~B needs ~J, hence an uncountable Q-set and 2^aleph1 = c (jv3, 1.1); so only the rows with a Q-set matter.

### 8.1 What a witness to A and ~B must look like
Let A hold and B fail. By B3 2.2 there is a T5 compactification K of the discrete omega in which no sequence of omega converges; then K has no nontrivial convergent sequence at all. For infinite b in omega let b' be its set of limit points.

**8.1.1 (PROVED HERE).** *Every infinite closed F in K has uncountable tightness, so contains a set P u {p} as in jv3, 1.4.*
Proof. Otherwise F is countably tight, so sequential by A. F is infinite and compact, so not discrete, and a nonclosed subset of F gives a nontrivial convergent sequence. QED (jv3, 1.5 has this for F = cl M, M a subset of the given sequence.)

**8.1.2 (PROVED HERE).** *Let g : P -> omega1 be the perfect map of jv3, 1.4 and a a limit of members of g[P]. Then g^{-1}(a) is infinite and contains b' for some infinite b in omega. Sets b_a chosen for different a are almost disjoint.*
Proof. Choose points x_n in P with g(x_n) strictly increasing to a. They form a discrete set, and all its limit points lie in g^{-1}(a). By B3 2.2(b) there is b with b' in this set of limits. b' is infinite, as no subsequence of b converges. Different fibres are disjoint, so b_a n b_c is finite. QED
So each infinite b in omega contains (apply this in cl b) an almost disjoint family of size aleph1, indexed by levels, and each of its members does so again.

**8.1.3 (PROVED HERE).** *p is the limit of an omega1-sequence in P (each neighbourhood contains all but countably many terms).* Take one point in each of uncountably many levels: a neighbourhood of p misses only a compact part of P, which lies below some level. QED

**8.1.4 (PROVED HERE).** *If (p_n) is a discrete sequence of such points at infinity, with sets P_n, then there are closed final parts T_n of P_n such that every limit point of a selection x_n in T_n is a limit point of (p_n).* Proof. Take V_n containing p_n as in B3 2.1, and T_n in V_n. QED *So infinitely many sets P_n can shrink to the limits of the p_n, and jv3 1.3, which needs one common map g, gives no contradiction.*

**8.1.5 (PROVED HERE).** *In a model with CH and 2^aleph1 > aleph1 no separable T5 compactum has uncountable tightness.* (2^aleph0 < 2^aleph1 gives J.) So in an iteration over CH with CH at the stages, the trace of K at a stage is never both T5 and of uncountable tightness: it becomes T5 again only through reals added later. **T5 cannot be carried as an invariant through the stages; what must be carried is that T5 can still be forced.** So "keep it T5" is impossible in this form.

### 8.2 Proving A => B: where it stops
* *Contradiction from many sets P_n:* stops at 8.1.4.
* *Contradiction inside one P.* Selections H_0, H_1 of points on successor levels have limits in common on a club of levels, since P is indecomposable. T5 only separates outside these common limits, so pressing down gives nothing.
* *Countably tight quotients.* A applies to every countably tight quotient of K; there each b has a subsequence which converges, so its limits in K lie in one fibre. **Stop:** nothing excludes that the first quotient of uncountable tightness appears at a limit of cofinality omega1.

### 8.3 An obstruction to preserving countable closures

One proposed construction started with a countably tight T5 compactum of weight
$\aleph_1$ under CH and diamond. It would iterate the posets of Dow and Eisworth
from jv1, section 8, together with orders adding open separators. To prevent
convergent sequences the proposal was to preserve the following condition on
the projections of $X$ onto its first countably many coordinates.

**(CC)** For each countable $D\subseteq X$ there is $\delta<\omega_1$ such that
the projection to $\delta$ is injective on $D$ and, whenever $x|\delta$ is a
limit point of $D|\delta$, the whole fibre over $x|\delta$ lies in $\overline D$.

Here $X$ is embedded in a product of $\omega_1$ metrizable spaces. The injectivity
clause makes explicit that the projection must distinguish the members of $D$.
Equivalently one can omit the clause and count an infinitely repeated projected
value as a limit. One can then increase the height to distinguish all pairs
from $D$. Without either convention the height zero would suffice for every $D$.

**[Obstruction](../../../lean/TopologyByExample/Theorems/CountableSpread/Moscow.lean).**
A separable T5 compactum satisfying (CC) has countable tightness.
Indeed, suppose otherwise. Take $P$, $p$ and $g$ as in 8.1.1. Choose one point
on each of $\omega_1$ levels of $P$, taking each level strictly above the
supremum of the earlier ones. This gives a discrete subspace, by taking inverse
images of isolating ordinal intervals. By 8.1.3 the sequence converges to $p$.

Partition the sequence into two uncountable sets. These are separated, so they
have disjoint open neighbourhoods $U$ and $V$. The point $p$ is in both closures.
Take a countable dense subset $D$ of $U$ and apply (CC). Every neighbourhood of
$p|\delta$ meets infinitely many points of $D|\delta$, since $p\notin D$
and the projection is injective on $D$. Thus the fibre over $p|\delta$ lies
in $\overline U$. But $p|\delta$ has a countable neighbourhood base. All but
countably many terms of the sequence therefore have exactly this projection.
In particular the fibre meets $V$, a contradiction.

In fact the argument only needs $p$ to belong to a $G_\delta$ contained in
$\overline U$. Also (CC) passes to closed subspaces. Consequently it cannot
hold in a T5 counterexample to B under A, by applying the obstruction to the
closure of a sequence without a converging subsequence.

Here is a weaker observation about projections which does not use (CC).
This separate argument is informal.

**Lemma.** Suppose every left-separated sequence indexed by a stationary set
in $\omega_1$ has a stationary subsequence converging to a point of $X$.
Let $H\subseteq X$ and let $(N_\delta)$ be a continuous increasing chain of
countable elementary submodels of a sufficiently large $H(\theta)$, containing
$H$, the space and the projection system. Assume $N_\delta\in N_{\delta+1}$.
For club many $\delta$ the set
$$
Z_\delta=\{h|\delta:h\in H\setminus\overline{H\cap N_\delta}\}
$$
is countable.

*Proof.* Suppose $Z_\delta$ is uncountable on a stationary set $S$. Write
$N=\bigcup_\delta N_\delta$. Each $Z_\delta$ belongs to $N$, by the assumption
on the models. The projection of $Z_\gamma$ to $\delta$ is contained in
$Z_\delta$ whenever $\delta<\gamma$.

If on a stationary subset of $S$ some strictly shorter projection of $Z_\delta$
is uncountable, press down to take the same shorter height on that subset.
Recursively choose
$h_\delta\in (H\cap N)\setminus\overline{H\cap N_\delta}$
with distinct projections at that height. This is possible by elementarity,
since an uncountable set belonging to $N$ has uncountably many elements in $N$.

Otherwise thin $S$ to a stationary subset on which all strictly shorter
projections are countable. For each $\delta$ there, let $\gamma$ be the next
member of the subset. By elementarity choose $h_\delta$ as above with
$h_\delta|\delta$ outside the projection of $Z_\gamma$ to $\delta$.
No later chosen point has this prefix.

In either case, after intersecting with a club, all earlier chosen points
belong to $N_\delta$ at stage $\delta$, so the sequence is left-separated.
Pass to a stationary subsequence converging to $p$. At each coordinate all
sufficiently late terms agree with $p$ there, by first countability. Taking
a club of closure points for these bounds gives stationarily many $\delta$
with $h_\delta|\delta=p|\delta$, contradicting both constructions. $\square$

This bounds the number of exceptional projections for a pair of sets on a club.
It does not place their limiting branches in the individual countable models.

The remaining issue is to prevent convergent sequences while allowing the
separator of two cofinal subsequences to split the fibres in the obstruction.
For a countable dense subset of one of the separating open sets, even the
single fibre over the common limit must escape capture at every countable height.

## 9. CH with a Souslin tree and property B
In the row with CH and a Souslin tree B fails in the known models (diamond gives ~B). It is not known whether CH and a Souslin tree refute B. "File 12" = `property-B-proof-side-12.md`, "file 13" = `property-B-13.md`. ct = countably tight;
R, R_c, f_x, M_c, Lim, W(q,e), (F1), (F2), (P) as in file 13, section 1. B: every T5 compactum is sequentially compact.
Summary. The compactum R of file 13 is never T5 (9.1.1), and the same obstruction meets every scheme with labels which depend only on the level and the two values, if T is coherent or has ccc square off the diagonal (9.1.2). So a T5 example by this method needs another kind of
tree, or labels which depend on the path. On the other side, if K is T5 and T forces that K is still T5, then T does not destroy the countable tightness of K (9.3.1); so under CH the known poset for a free sequence, which keeps T, fails for a T5 compactum only if T itself destroys its
hereditary normality. What is left is one configuration, on both sides: an Aronszajn tree of traces (9.2.2, 9.3.2).

### 9.1 Two obstructions to a counterexample
**9.1.1 Theorem (PROVED HERE, ZFC).** *The compactum R of file 13 is separable and has a discrete subset of size c, so it is not T5, for any Souslin tree and any choice of the resolution functions with (F1), (F2), (P).*
*Proof. (a) R is separable.* If Lim n c is finite, R_c is countable; so for the first c with Lim n c infinite R_c is a countable limit of countable compacta, and second countable. Take a countable S in R whose restriction to this c is dense. By induction S|c is dense in R_c for all larger c: at limits because a basic open set comes from an earlier stage. At c+ let O, V give a neighbourhood of (x,m). By (P) at (x,m), as Lim n c is infinite, it contains a nonempty A(c'',t) with c'' < c; the points of this set are not over x, so the open set {y in O \ {x} : f_x(y) in V} of R_c is not empty. The neighbourhood contains everything above this open set, so it meets S|c+.
*(b) A large discrete set.* Let i be a limit of Lim, q_1, q_2 different members of L_i, and D_0 < D_1 < ... in Lim with supremum i, all above the level where q_1, q_2 separate. Let Z be the set of the x in R_i with x(D_n) in {q_1|D_n, q_2|D_n} for all n, and x = * at all other places. All these threads are points of R_i, so Z has size c. For different x, y in Z, D(x,y) is some D_n and the label l_x(y) is the node y(D_n), so it is below q_1 or q_2. By (F1) there is e < i with f_x(y) in {q_1,q_2} for all y in Z with D(x,y) > e. The y in Z with D(x,y) <= e are in finitely many closed sets {y : y|D_n = x|D_n, y(D_n) = the other value}, which do not contain x. So (x,oo) has a neighbourhood in R_{i+} which contains no (y,oo), y in Z different from x. Choose for each x in Z a point of R over (x,oo). They form a discrete set of size c.
*(c)* A separable T5 space has no discrete subset D of size c: the points of D are closed and discrete in the open subspace X \ (cl D \ D), which is separable (D is open in cl D), and normal; so 2^{|D|} <= c (Jones). QED
*For K = d u R' of `property-B-check-24.md`:* K, which is separable, is not T5 if R' contains such a discrete set, in particular if R' = R.
**9.1.2 Proposition (PROVED HERE).** *Let R be a limit of resolutions over the levels c in Lim, in which every thread is a point. For each c let there be two different values m_c, m'_c and nodes s_c, s'_c of L_c, depending on c only, such that a point y with value m'_c has the label s_c as seen from an x with value m_c, and the label s'_c in the opposite case. Let f_x converge to a value r(t), t in L_i, along the labels below t: for each neighbourhood V of r(t) there is e < i with f_x(y) in V whenever the label of y is below t and D(x,y) > e. Let the fibre at i have a value other than r(t), r(t'), for each two t, t'. If T is coherent (4.3 (b) of file 12), or cone(u) x cone(v) is ccc for incompatible u, v, then R has a discrete subset of size c.*
*Proof.* If s_c = s'_c for uncountably many c, then, as in 4.3 of file 12, some i has a q in L_i with s_c < q for cofinally many c < i; put q_1 = q_2 = q. Otherwise that proof gives i and different q_1, q_2 in L_i with s_c < q_1, s'_c < q_2 for cofinally many c < i. Take such c as D_n and argue as in 9.1.1 (b), with the values m, m'; use one fixed value outside the D_n, and at i a value m* different from r(q_1), r(q_2), with a neighbourhood whose closure misses both. QED *This gives a discrete set only.* R is not T5 if it is also separable; 9.1.1 (a) gets this from (P), which the Proposition does not assume.
*What it leaves:* (i) trees such as in file 12, 8.1, where such pairs are bounded; but there diamond was used, and under diamond ~B is known already; (ii) labels which depend on x|c. In case (ii) the pairs (s,s') for different histories may be dense above different nodes, and no one pair (q_1,q_2) for all of them was found.

### 9.2 What a T5 example would need
**9.2.1 (LEAD, outline only).** In the space of file 12, 8.2, countably many bounded sets can be treated at each successor stage, at every point x: all E in a list of countable subsets of earlier K_c, up to the index of the stage. This does not collide with the tree, because the labels of E as seen from x are bounded below the stage. If moreover the labels of two sibling pieces are bounded for each pair of L_i, and under CH the sets with index below that of x are treated too, the sets K_c, c < omega1, seem to become hereditarily separable and hereditarily Lindelof, and the closure of each countable E in K is the preimage of a closed set of some K_c, up to a countable discrete set. Then *K is T5 as soon as K is hereditarily separable.* The proof is not written out.
**9.2.2 Exact stop.** Let Z = {z_v : v < omega1} be left separated in K. If some Z|c is uncountable, or some path y has uncountably many z_v above each y|c, then 9.2.1, respectively the Souslin tree as in 8.3 of file 12, gives a contradiction. *What remains:* all Z|c are countable and the restrictions x with uncountably many z_v above them form an Aronszajn tree U. T gives information along ONE path of length omega1; U has none. At a stage c one has to treat the set Z|c at the points of U of level c; that is a guess of a countable set at c, that is, diamond, and CH gives only a list in which Z|c may come later than all points of U of level c. The trace trees U need not be Souslin, and no way is known to code them into T.

### 9.3 Realising CH, a Souslin tree and B
**9.3.0 Frame.** Under CH, 2^aleph1 > c, so J holds, and each separable T5 compactum is ct and has no uncountable discrete subset. So a failure of B gives a T5 compactum K = cl d as in file 12, section 1. An uncountable discrete subset, once added, stays, and makes K not T5 as long as CH holds; so it is enough to add one to each K, by totally proper posets which keep T, with reflection as before. This is weaker than FP, which is impossible by file 13, 4.1.
**9.3.1 Proposition (PROVED HERE).** *CH; K a compactum, d dense in K without convergent subsequence, U generic as in file 12, V1 = V[U], T Souslin. If T forces over V1 that K is T5, then (H) holds, so the poset of file 4 adds an uncountable free sequence to K and keeps T.*
*Proof.* T adds no reals, so CH holds in V1[h], and K, always taken as the compactum of the same algebra C(K), is separable there. By J in V1[h], K is ct there. If (H) failed below some t_0, (y_t) of file 12, 2.1, would give along h, by the recursion in 2.2 there, an uncountable free sequence in V1[h]. Contradiction. In V1 K is then ct too, and the poset applies (READ, file 4, 3.1). QED
So only this case is left: **K is T5 in V1, and T forces an uncountable discrete subset of K.** By file 12, 2.1, K then has points y_t with neighbourhoods O_t such that y_s is not in O_t for s, t comparable and different; while each uncountable set of nodes contains incomparable s, t with y_s in O_t.
**9.3.2 Exact stop.** One needs an uncountable discrete subset of K which T does not feel. (a) Inside the system it is impossible if the system is solid (file 12, 2.3): there each uncountable part has a countable part whose closure contains some b', and later y_t are in b'. (b) With points outside: conditions made of a countable discrete family and a countable *tree* of members of [omega]^omega as reservoirs, instead of one decreasing sequence; the generic tree of reservoirs should be Aronszajn, so that no uncountable path is present on which T acts. *Not proved:* that at a limit one can continue above each node of the tree of reservoirs after all names have been met for all t in L_c. At one node of the tree of reservoirs this is (H) again for the points seen from there; the new freedom is that the points may be added elsewhere in the tree. For the space of 9.1.1 nothing need be forced.
**9.3.3 A test which any such poset must pass.** Under CH and a Souslin tree there is a compactum, not sequential, which stays hereditarily separable as long as the tree is Souslin (READ, `property-A.md` 8.1 and the note after it: one-point compactification of a sub-Ostaszewski space). It is sequentially compact. So the absence of convergent subsequences of d must be used for uncountable discrete sets too, not only for free sequences.
### 9.4 Two test questions
For the refutation: is there, under CH and a Souslin tree, a Fedorchuk-type hereditarily separable compactum without points of countable character? For the realisation: 9.3.2 (b) in the special case that K is a limit of resolutions; there the tree of reservoirs is a tree of threads.

## 10. B in the other rows with a Souslin tree
The rows with a Souslin tree in which no value of B is known are those of the cells 2, 3 and 4 (all columns), the power row of 2B, and the Q rows of 6, 6B, 9, 10, 11, 12 and 12P.
[property-B-proof-side-5](property-B-proof-side-5.md) treats rows with s = aleph1 or b = aleph1. Its section 1 is a construction which would show that a Souslin tree and a = aleph1 refute A; it has a gap (1.0), which has not been closed. On the realising side the missing statement is a proper poset which keeps the tree T
and adds an uncountable free sequence to a countably tight compactum K for which T destroys the countable tightness of cl(d|a) for every infinite a (2.1, 2.7); section 2 lists the approaches and where each stops. Further attempts for the rows with a Souslin tree: `property-B-proof-side-12.md`; for A: `property-A.md`, section 8.

## 11. A and B in the Q rows of the cells 9, 6B, 11 and 11P
With a Souslin tree no value of B is known in the rows 9 Q, 6B Q and 11 Q, and only ~B in 11P Q. The question is whether a Dow-type T5 compactum without convergent sequences can exist together with an uncountable Q-set when cov(M) = aleph1.
[2] to [12] = `property-B-2.md` to `-12.md`. `property-B-12.md` continues this section: HS alone is not enough for T5, one also needs (CC) for new countable sets.

### 11.1 Shattered iterations
A shattered iteration has two regular cardinals k < l, random reals r_a (a < k) and r'_b (b < l), and stages A(a,b), increasing in both coordinates, whose union is the whole algebra (ccc); iterands may be any that keep the measures. By construction (PUBLISHED, read) the r_i with i >= a are random over the model of A(a,b), for every b.
**11.1.1 Lemma (PROVED HERE).** *If k = aleph1, there is no uncountable Q-set in the last model, whatever the iterands are.* *Proof.* Let {a_i : i < omega1} be a Q-set, a_i in the model of A(x_i,y_i). Choose an injective j: omega1 -> omega1 with j(i) >= x_i, and Y = {a_i : r_j(i)(0) = 1}. Suppose p forces that Y is the trace of the F_sigma set with code c. By ccc p and c are in some A(a,b). Take i with j(i) >= a. With x = max(a,x_i), y = max(b,y_i): p, c, a_i belong to A(x,y), and j(i) >= x, so r_j(i) is random over this model. Some p' <= p in A(x,y) decides whether a_i is in the set coded by c, and leaves r_j(i)(0) undecided. Contradiction. QED
**11.1.2 What is left.** The first cardinal always satisfies cov(M) <= non(N) <= k. With Cohen iterands cov(M) = k (read). So for cov(M) = aleph1 one needs k >= aleph2 and iterands which add no Cohen real, are sigma-centred or carry the measures, and code a Q-set; almost disjoint coding with finite conditions adds Cohen reals. No such poset is known to us. HS, T5 and the splitting functions were not examined there. It is a possible way for the cells 9 and 6B only: the paper's cardinals satisfy d >= l, or are unknown.

### 11.2 Which splitting functions can serve when d = aleph1 (cells 11, 11P)
Write x_y for the splitting function of a node y of countable limit height, read through an enumeration of the height; "good" and "bad" refer to one neighbourhood.
**11.2.1 (PROVED HERE).** *Let d = aleph1 < c. Then there are one partition of omega into finite intervals, and aleph2 nodes y of height omega, such that no interval of the partition is good throughout for x_y.* *Proof.* As x_y splits, infinitely many numbers are bad for it; take a partition each of whose intervals contains a bad number. A dominating family gives aleph1 partitions such that one of them is, but for finitely many intervals, coarser than the given one. So aleph2 nodes share one of these and the finitely many exceptions; join these to the next interval. QED
So functions which behave like Cohen reals over a countable model N_y, chosen in the last model without forcing, are not automatically enough: HS for these aleph2 nodes needs a reason of its own.
**11.2.2 (PROVED HERE) What bounding posets do keep.** *Let z_u (u < omega1) be old points, F_u finite sets of levels below a fixed countable l, and suppose: for each countable elementary N containing the family, all but countably many u, and each limit l0 <= l, the splitting functions of z_u at its blocks >= l0 used in F_u are mutually Cohen over N[z_u|l0]. Then no proper bounding poset adds an uncountable S such that z_v is not in N(z_u,F_u) for all v < u in S and uncountably many z_u|l, u in S, are different.*
*Proof.* Let l0 be least with uncountably many different z_u|l0, u in S; thin out so that all are different. The set of the nodes z_u|m, u in S, m < l0, is countable, so by properness it is contained in an old countable set U of nodes. Drop countably many u, so that each z_u|m lies on uncountably many z_v, v in S. For these nodes s let v(s) in S have z_v(s) through s. As the poset is bounding there is an old w on U with finite values and v(s) in w(s). Let N be countable elementary with the names in it and G generic for N; then w may be taken in N[G] and old, so in N. Take u in S outside N, not one of the countably many exceptions. For m < l0 let E_m be the set of the levels D with m <= D < l0 at which some z_v, v in w(z_u|m), leaves z_u. E_m is finite and in N[z_u|l0]. By genericity there is an m, above all levels of F_u below l0, such that all D in E_m are put on the side of z_u by the functions of the finitely many blocks >= l0 used in F_u. Levels of F_u below m do no harm, since z_v(s) agrees with z_u below m, s = z_u|m. So z_v(s) is in N(z_u,F_u), v(s) is in N, so v(s) < u. Contradiction. QED
**11.2.3 Consequence.** The coding poset of the library (`Forcing/BoundedQSet`) has the slalom property, so it is bounding. *So the Q-set is not the obstruction in cells 11 and 11P for old points; the obstruction is that the functions for new nodes must be found without a Cohen real.* With functions that are only random over the earlier models, 11.2.2 fails already for one Sacks real (OUTLINE; `property-B-12.md` shows how to avoid this with other levels): if the z_u|l0 are paths through infinitely branching nodes, growing faster than all functions of N, a Sacks real r may choose the member v(s) among 2^{n(s)} candidates, and for each u the perfect set can be thinned out so that all choices are bad for u.

### 11.3 A statement on preservation
**11.3.1 Two restrictions.** (H): countable-support iterations of random forcing and of the coding posets keep the space hereditarily separable (HS).
* *Random choices (OUTLINE).* In a countable-support iteration of omega random forcings let r_j(n) be independent and uniform in a finite set K_j(n), growing fast in j and n, and a_n the n-tuple (r_0(n),...,r_n(n)). Below each condition, for almost all old functions x on the set of all tuples, a stronger condition forces x(a_n) = 0 for all large n: coordinate j takes care of a finite interval of numbers n, which the earlier coordinates bound. Missing: the estimate for the measure of the failures, along all coordinates at once. If it is right, at each limit of cofinality omega the old random splitting functions stop splitting some new sequence, for uncountably many nodes at once. This does not yet refute HS, since the sequence need not consist of points of the family.
* *Steering.* A name a_n that later coordinates can set to any value is, below a dense set of conditions, equal to an old sequence, and does no harm. So a refutation of (H) must use names like the one above.
**11.3.2 The missing lemma.** *(H') For aleph1 nodes z_u whose splitting functions are random over the model where z_u appears, no countable-support iteration of random forcing and of the coding posets, with functions adapted to z_u (constant on intervals which are determined by the growth of the path z_u), adds an uncountable S as in 11.2.2.* For one N one condition has to serve all u outside N. By 11.3.1 this cannot be proved through the property "random over N implies random over N[G]" for all points at once: it fails at limits of cofinality omega.
The positive side (B from the row, or a model with B) has not been tried for these rows.

## 12. L: rows with one value
L means that every compact HL space is HS. "9", "14", "16" and so on are the parts of the series `perfect-normality-n.md`.

### 12.1 Cells 11 and 11P without a Souslin tree
In the plain and power rows only ~L is known; in the Q rows both values occur. See [perfect-normality-8](perfect-normality-8.md), which contains parts 7 and 8. In short: under d = aleph1 a compact L-space of weight aleph1 survives in a
suitable proper w^w-bounding iteration only if it is of one of two types described in part 8, 3.12; spaces with a strictly positive continuous submeasure, minimal spaces, and spaces with a tree of unbounded nodes with countable levels are destroyed. No example of the remaining types is
known, under CH or otherwise. The other method, a rich supply of limits along an ultrafilter or measures at the nodes, fails for the reasons given in part 7, 1.1 to 1.3, 2.5 and 2.6.

### 12.2 Cell 6, plain and power, without a Souslin tree
Here L holds in a known model and it is not known whether L can fail. No value of L is known in the rows without a Souslin tree of the cells 2, 2B, 6B and in the Q row of 6. (In the rows of 1, 5, 4 and 9 without a Souslin tree ~L is settled by parts 25 and 26, in those of 3 by part 18 and `perfect-normality-check-24.md`.) Theta is the poset of finite approximations of 14, section 11.

**12.2.1** *Measure algebras of any size keep (PN)*: `perfect-normality-check-23.md`, 4.4. So over any model M=M_0[P], P with (PN), b>aleph1, 2^{aleph1}=c=aleph2, adding λ random reals (λ=aleph2, or aleph_{w1} for power) gives the values of cell 6 other than SH, and K HL, L false. (b>aleph1 is kept; s, cov(M)<=non(N)=aleph1; strong measure zero sets of size aleph1 of M remain, so ~Z.) **Only SH is missing.** If one does not ask for SH, nothing new: ~O => ~L.
**12.2.2 Reduction.** As in 14, 11.4, it is enough to find, for P with (PN) and a P*𝓑-name Ṡ of a Souslin tree, a poset R∈V[P] of size aleph1 with (PN) for P*R such that Ṡ is not Souslin in V[P*R*𝓑].
**12.2.3 Is Theta needed?** *"All trees of M special" does not help:* Ṡ is a name, not a tree of M. A 𝓑-name of a specialising function in M would do ("special in a measure-robust way"), that is a poset of finite approximations to a name; it has the difficulties below and asks for more than Theta. *A restricted axiom* does not help by itself either: one must still show that the posets for Ṡ belong to the class, which is 12.2.2.
**12.2.4 The direct attempt.** A nice V'' and an ultrafilter W on RO(P) turn μ into a finitely additive measure on the algebra generated by the events x<_Ṡ y (the W-limit), and this into a measure algebra 𝓑_W and a random order <_W, whose predecessors form chains almost surely. Let q_k force the finite set F_k into Theta, k in J', q_k∈W, slack ε.
*(a) Suppose <_W has no uncountable chain on ∪F_k in V''^{𝓑_W}.* One wants a nice V''' and an uncountable J with, for each a∈F_k, the probability that a is above a point of ∪_{j∈J, j≠k}F_j at most ε. Then all finite unions are in Theta by W-many conditions, and (PN) follows.
 - *Adding J by Theta itself* over V'' does not keep (M) (not bounding). With the space 14, 8.1 and (Ψ) in place of (M), one needs 11.3 for <_W; but <_W may have no predecessors on many levels, so uncountably many points may have different traces on a countable set, and the library's lemma does not apply. *Point of failure.*
 - *Independent copies:* add independent random r_0,r_1,... to V'' and specialise all <_{r_n}; probabilities are then frequencies in n. The pressing down of 16, 2.2(b) has to be uniform for all n outside a set of density ε; frequencies are not countably additive. *Point of failure.*
 - *A poset with norms (SKETCH, the best candidate):* as Q_S in 9, section 5, but the nodes carry finite members of Theta, and nor(η,Π)>=n if for each union B of at most n random chains some ν∈Π has P(ν\η meets B)<2^{-n}. Subadditivity (5.1(a)) holds, as in 9. The copies (5.1(b)) hold with a loss of 1, by the second moment of 14, 9.4, for copies which are free in pairs up to a small ε'. *To be written:* 14, 11.1 for random orders without full levels (take for ḃ a maximal chain, and y_c its first member of level >=c; no change is expected); filling (5.3), where now only uncountably many F_k are to enter; the bookkeeping of the losses.
*(b) Suppose <_W has uncountable chains in all nice extensions.* Then in 16 one adds a branch of S. Here Ṡ is not in V[P], and a poset of V[P] would have to add a 𝓑-name of a branch: finite sets of pairs (b,x), b∈𝓑, giving chains on common parts. *Missing:* (PN) for this poset, or a way to avoid the case.
**So Theta with (PN) needs: 1. the poset with norms of (a); 2. a treatment of (b).**

## 13. N: rows with one value
N fails in all known models of the following rows, and it is not known whether it can hold: the plain rows with a Souslin tree of the cells 3, 4, 7, 8, 9, 10, 11, 11P, 12, 12P; the Q rows with a Souslin tree of 10, 11, 11P, 12, 12P; the plain and power rows of 6 without a Souslin tree. In the Q rows of the cells 2 and 6, and in the plain and power rows of 2 without a Souslin tree, no value of N is known.
(In the plain rows with a Souslin tree of 1, 2, 2B, 5, 6 and 6B N is refuted.) "Part n" is `perfect-normality-n.md`. FG implies DP, and DP refutes N (rule `DP => ~N`), but FG gives non(M)=aleph1 and s=aleph1, so it says nothing on 11 and 11P.

### 13.1 Plain rows with a Souslin tree: do N and a Souslin tree give an uncountable Q-set?
WB, T => ~N (part 11, 1.1) excludes every known construction of these rows, not the rows.
**13.1.1 One set of reals per stage is enough (PROVED HERE).** *Let V satisfy CH, let r_ξ, ξ<w1, be all reals, and let w_ξ be different reals, w_ξ coding a list of {r_η : η<=ξ}; Y*={w_ξ : ξ<w1}. If an uncountable Y∈V is a Q-set in an extension with the same w1, then some uncountable Y'⊆Y*, Y'∈V, is a Q-set there.*
Proof. Let y_ξ be different members of Y. Choose h strictly increasing with y_ξ among the r_η, η<=h(ξ). Then y_ξ is member number n_ξ of the list w_{h(ξ)}. For uncountably many ξ the number n_ξ is one n. So f="n-th member" is continuous and one-to-one from Y'={w_{h(ξ)} : these ξ} into Y. If A⊆Y', then f(A)=F∩f(Y') with F an F_σ set, and A=f^{-1}(F)∩Y'. QED
So in an iteration with c=aleph2 and CH before the end one has to treat one set Y*_λ at each stage λ, instead of all aleph1-sized sets.

**13.1.2 Nonmeager and non-null sets cannot do it (PROVED HERE).** *Idea:* 𝒵*P of part 15 keeps "c is Cohen over N[G]". So a set L of aleph1 Cohen reals stays nonmeager, and no nonmeager set of size aleph1 is a Q-set. If each uncountable Y contained a one-to-one Borel image of a nonmeager set, there would be no uncountable Q-set. *This is false in ZFC:*
**Theorem.** *Let Y={a_ξ : ξ<w1} be strictly increasing modulo finite sets (such Y exist in ZFC). There are no nonmeager C⊆2^w and Borel function f with f(C)⊆Y all of whose fibres in C are meager. The same holds for "non-null" and "null".*
Proof (category). Let R={(x,z) : f(x)⊂*f(z), not almost equal}, a Borel set. Let U be the union of the basic open sets in all of whose nonempty open subsets C is nonmeager; U is not empty, and we may take C⊆U. For z∈C the set {x∈C : xRz} is a union of countably many fibres, so meager. So the Borel set R^z={x∈U : xRz} is meager: otherwise it is comeager in some basic open W⊆U, and C∩W is meager.
In the same way, for x∈C almost all points of C are in R_x={z∈U : xRz}, so R_x is comeager in U. The sets {z∈U : R^z meager} and {x∈U : R_x comeager in U} have the Baire property and contain C, so each is comeager in U (else its complement is comeager in some basic open subset of U and misses C). By the theorem of Kuratowski and Ulam the first makes R∩U² meager, and the second makes it comeager in U². Contradiction. For measure take a measurable hull of C and Fubini's theorem. QED
So for such Y one must keep a *colouring*, that is a pair (Y,g), as in part 13. In part 13, b.3, point 3, the set Y_0 which is mapped into all others must therefore have only meager null parts that are mapped into such a Y.

**13.1.3 The pair (Y,g) and 𝒵*P.** 𝒵*P has no promises, so point 2 of part 13, b.3, disappears. Let p force that the closed set Ċ contains no y∈Y of colour 0, and let C(y) be the set of u for which some r_u<=r[t∪u] with stem t∪u forces y∉Ċ. By part 15, 2.3, acc C(y)∈𝓖 for all y of colour 0. One needs the same for all but countably many y of colour 1. For one point e the set {y : e∈acc C(y)} is a G_δ, and a preserved property of (Y,g) for closed sets controls it.
*Failure point.* If acc C(y)∉𝓖, then some E_y∈𝓖 is disjoint from it. E_y depends on y, and 𝓖 has no countable base. So the bad set is an increasing union of w1 Borel sets, about which closed sets say nothing. This is (Def) of part 13.
**13.1.4 Two worlds by copying a stage.** Part 13 compares g with g', which differs from g at one ε. To have the same reals A, 𝒳, v_n in both worlds one can index the iterands by g and g' and ask for a condition which forces both generic filters to have the same trace on a countable N. *Failure point:* a stem of a condition in N is a member of N, and the generic set B is the union of the stems. So equal traces give equal B. But the second B is generic over a model which contains the first. So this cannot be repaired by a master condition.
Miller's posets for Q_α-sets (part 11) have not been tried.

### 13.2 Cells 2 and 6: b>aleph1, cov(M)=aleph1 and an uncountable strong measure zero set
**13.2.1 (PROVED HERE, with Bartoszyński's characterisation of cov(M) from memory).** *Let ℓ∈w^w dominate the reals of V, and let σ_n∈2^{ℓ(n)} be such that for each x in a perfect set P coded in V, x∈V, there are infinitely many n with σ_n⊂x. Then there is e∈w^w which agrees infinitely often with each z∈V∩w^w.*
Proof. Take P=2^w (use a homeomorphism in V; it changes the lengths by functions in V). Let x_z code z, so that z(n) is computed from the first m_z(n) bits, m_z∈V. Then m_z(n)<=ℓ(n) for almost all n. Let e(n) be the value computed from σ_n. QED
If this happens at cofinally many stages, cov(M)>aleph1. So a poset which adds a dominating real and keeps an uncountable X' of strong measure zero must distinguish X' from the ground-model points of each perfect set.
*Attempts.* (i) Laver trees whose successor sets are sets of strings that are not nowhere dense. The ideal allows pure decision, but for one x the strings σ⊂x form a nowhere dense set, so one can shrink away from every x. (ii) Finite sets u of strings of length k in place of σ, with the norm "each m points of X'|k are covered by one u". Halving works, but the norm sees only X'|k, hence only the closure of X', and 13.2.1 applies.
*Failure point:* finite norms see closures. It is the "missing lemma" of `notes/forcing/universe-combinations.md` again. For the rows of cell 6 without a Souslin tree the same poset would be needed, as in part 11, section 3, (J).

### 13.3 Do d=aleph1 and a Souslin tree refute N? (11, 11P, 12, 12P with a Q-set)
**13.3.1 Two reductions (PROVED HERE).** Let X be perfectly normal.
(a) *If X is not countably compact and D is dense, some infinite B⊆D is closed and discrete.* Proof. Let {b_n} be infinite, closed and discrete. By normality there is a discrete family of open U_n∋b_n. Choose b'_n∈D∩U_n, all different. QED So a construction with D=w has to catch only the subsets of w.
(b) *If X is countably compact, all discrete subspaces are countable.* Proof. A discrete E is open in cl(E), so by perfect normality a countable union of closed sets, each closed and discrete, hence finite. QED
**13.3.2 Attempt.** At stage η exhaust Y_η by compact open K_m. A set B⊆D which is not yet caught gives the infinite set M_B^η={m : B meets K_{m+1}\K_m}, and a new point can catch all B for which M_B^η meets a chosen a_η in an infinite set. With d=aleph1 (or non(M)=aleph1) there are aleph1 candidates for a_η, one of which is right, but stage η can use only countably many.
*Can the task of stage η be kept for later stages?* Then w1 many points would be added for one exhaustion, with traces almost disjoint on a set of layers that is reserved for them, and they would form an uncountable discrete subspace. By (b) this is impossible. *So each task has to be done at its own stage*, and "the right index is below η" is a guess which d=aleph1 does not give. This explains why aleph1 many candidates, such as a small MAD family, do not help (part 15, 4.2 and 4.4).
**13.3.3 Attempt with a guess for uncountable sets.** Let Q_β be the compact open set added at stage β. If B is never caught, max(B∩Q_β)=n for all β in some uncountable A. Assume that aleph1 countable sets S are given such that each uncountable subset of w1 contains one. Some S⊆A gives B\(n+1)⊆w\∪_{β∈S}Q_β. *Failure point:* this puts B into one of aleph1 closed sets, which need not be compact. It would be enough that the sets w\∪_{β∈S}Q_β are all finite, but Q_β is chosen at stage β, before a set S that contains β and is cofinal in a later stage is known. No construction is known to us, and no proof that there is none.
**13.3.4 FG and similar principles.** By the closure computed from the rules file, FG gives DP, and DP gives ~N; it also gives s=non(M)=aleph1, so it can hold only in 12 and 12P among the cells with d=aleph1. The guess for d in part 11, 2.1 (with T) gives ~N as well, and the values "N fails" of these rows come from such guesses. What FG and these guesses have, and d=aleph1 has not, is that one function chosen at stage δ is right for stationarily many δ. The strength of FG, DP and the guess for d has not been compared any further.
No bounding poset that destroys the spaces is known (part 15, 4.3); 13.3.2 shows where the direct proof stops.

### 13.4 Cell 10 with a Q-set and a Souslin tree
Kept objects: reals y which are random over N[G] (`RandomGuess`). For a name of a null set and ε let C_y be the set of u with a condition r_u that keeps y good. For each e∈X the set {y : e∈acc C_y} has measure >=1-ε (part 15, section 3). Under CH 𝓖 has a decreasing base (E_ξ), ξ<w1. Then Bad={y : acc C_y∉𝓖} is the increasing union of the sets Bad_ξ={y : E_ξ∩acc C_y=∅}, and each Bad_ξ has measure <=ε.
*Failure point:* an increasing union of w1 such sets can contain all kept y, since X is chosen after them. **This is the failure point of 13.1.3 with measure for closed sets.** So the plain rows (for 𝒵*P) and this row wait for one lemma: *𝓖 can be chosen, for each X at a stage, so that a kept family stays outside Bad.* There is no proof, and no example of an X for which it fails. A universe of 10 Q T whose Q-set coding does not use random pairs has not been tried.

## 14. V in the rows with a Q-set, and T => ~V
No value of V is known in the Q rows of the cells 1, 2, 2B, 3, 4, 6, 6B, 9, 10, 11, 11P, 12 and 12P, in the plain rows of 2, 2B, 3 and 4, and in the plain rows of 6B and 11 without a Souslin tree. In 8 with a Q-set both values are proved in Lean (`Forcing/UniverseSpectrum/Joint/Columns.lean`).
[property-V-4](property-V-4.md) contains what is known: a principle for ground-model families which gives V in 8 Q, conditions under which ultrafilters extend, and the attempts for cell 1 Q. For T => ~V (T: every compact Hausdorff space of size at most c is sequentially compact) no
rule and no model is known; V fails if 2^t > c.

This file was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
