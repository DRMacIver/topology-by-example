# Perfect normality, part 9b: the rows of N and K without a value
Notation of the earlier parts. PROVED HERE means that nobody else has read it.

## 1. The rows (02:38:24-02:39:01)
`tools/universe_rows.py undecided` (levels paper and checked) gives for N: 4 forced, 39 with both values, 50 with one, 8 with none; for K: 82, 7, 8, 4. The script val3 names the rows with none. Codes in the order BN X D C Hu Me R M E Z Co O Pa, where D is s=aleph1.

| Row | Cell | N | K |
|---|---|---|---|
| `-+--++-++----`, `-+--++-++--+-` | 2 power, T and S | none, none | false (forced), none |
| `----++-++----`, `----++-++--+-` | 2 plain, T and S | none, none | false (forced), none |
| `----++-+-----`, `----++-+---+-` | 2 Q, T and S | none, none | false (forced), none |
| `--+-++-+-----`, `--+-++-+---+-` | 6 Q, T and S | none, none | false (forced), none |

**These are exactly the eight assignments for which no universe is known at all** (`notes/forcing/universe-combinations.md`, "What remains"). So no value of N or K is missing for a reason of its own: the question is whether the rows occur. Six of the eight depend on

> **(Q2)** Is there a universe with cov(M)=aleph1, b>aleph1, s>aleph1 and an uncountable strong measure zero set?

Hence a proof that cell 2 is empty would remove six rows, and a model would be needed before N or K can have a value there.
Known obstructions (read): `notes/forcing/open-cell-obstructions.md` (countable sections; a poset which captures a set and adds an unsplit real adds a Cohen real; sparse predictions after a Mathias or Laver step).

## 2. Side "cell 2 occurs": a last ccc poset   (02:39:01-02:41:16, with the reading of the notes)
**Proposition 2.1 (PROVED HERE).** *Let W satisfy b>aleph1, let W have an uncountable strong measure zero set and an ultrafilter U in which every family of aleph1 members has a pseudo-intersection in U. Let B be a ccc w^w-bounding poset in W which forces that U generates an ultrafilter and that cov(M)=aleph1. Then W^B is in cell 2.*
Proof. aleph1 functions of W^B are bounded by aleph1 functions of W (ccc and bounding), so b>aleph1. Given aleph1 subsets of w in W^B, each is decided by a member of U modulo a countable antichain, so aleph1 members of U decide all of them; a pseudo-intersection a in U is split by none. So s>aleph1. A strong measure zero set of W stays one, since each sequence of lengths is bounded by one in W. QED
A W with the first properties exists under MA(aleph1) and c=aleph2. *The point of failure is B.* Such a B is weakly distributive and adds a real but no splitting real.
* PUBLISHED (abstract read): Veličković, *CCC forcing and splitting reals*, Israel J. Math. 147 (2005): every nonatomic Maharam algebra adds a splitting real, and it is consistent that every nonatomic weakly distributive ccc complete algebra is a Maharam algebra. So B is not a Maharam algebra (random reals are excluded, as known), and it does not exist in all W: the P-ideal dichotomy excludes it (from memory).
* So B would have to be of Souslin type. If B is taken from the ground model V of the iteration giving W (a Souslin-like algebra which the iteration keeps ccc), its generic reals x_ξ do not form a strong measure zero set, PROVED HERE: let S, a sequence of lists of n strings of length l(n), be in W^{B_a}, a<w1, where l in W dominates V. If the next real x is generic over W^{B_a} for perfect trees from V^{B_a}, a tree T has unboundedly many nodes, compared with n, at the lengths l(n), so x can be extended off the list infinitely often. So the strong measure zero set must be in W, and B can only serve for cov(M)=aleph1.
* I have no construction of B in a model with b, s>aleph1. In a model of MA(aleph1) every ccc poset of size aleph1 is sigma-centred, so B cannot be built from aleph1 conditions there; and an iteration which only keeps B ccc must not add Cohen reals z cofinally often, as z stays Cohen over the extension by B (known from the notes).

## 3. Side "cell 2 is empty"   (thought in the same interval; not timed separately)
Let X={x_ξ} have strong measure zero, and let F={f_ξ}⊆∏h, |F|=aleph1, have no common infinitely-often match. *Plan:* use min(b,s)>aleph1 (almost homogeneous sets for aleph1 colourings) to find one real A and a continuous reading D with D(x_ξ,A)(n)=f_ξ(n) for infinitely many n. A guess for X then gives one g matching all f_ξ, a contradiction.
*Failure:* (i) From an unsplit set one gets a in [w]^w along which f_ξ(n), n in a, read as binary strings, converge to reals y_ξ. This gives initial segments of the strings, not the strings; F can be chosen so that the remaining bits are arbitrary. (ii) X and F need not be related. In a model of the kind of section 2 they lie in different models (X in W, F new), and in the Mathias model all old functions serve as F. So a proof has to use that X is guessed at lengths given *after* the unsplit set; that is the situation of the notes' "sparse predictions", where the case left open is that of posets which restrict the predictions fixed together at infinitely many levels.

## 4. Literature (02:41:16-02:41:22 and the reading after it)
Two searches. Calderon, *Borel's conjecture and meager-additive sets* (arXiv 2012.02396, pages 1-7 read) keeps an uncountable strong measure zero set in a countable support iteration, but all his posets are w^w-bounding, so d=aleph1; this is not cell 2. His posets of partial selectors with gaps tending to infinity allow predictions to be fixed at infinitely many levels at once, so after a Mathias step posets of this form seem to fall under the obstruction in the notes (GUESS). Nothing found on (Q2) itself.

## 5. State and times
(Q2) is not settled, and with about four minutes on it this round adds little to the earlier effort in the notes. It must not be put on the open list on the strength of this file.
| Work | Start | End |
|---|---|---|
| listing the rows, reading the notes | 02:38:24 | 02:39:01 |
| sections 2 and 3 in thought, two searches | 02:39:01 | 02:41:16 |
| Calderon, section 4, writing | 02:41:16 | 02:42:04 |

# Second task: the rows where N or K has only one value
## 6. Groups (02:43:28-02:43:47)
From `values-convergence-models.yaml` and the tool at level checked. In none of these rows do the checked rules exclude the missing value (the tool counts such rows as forced). DP => ~N concerns single universes, not rows, unless DP is forced in the row, and it is not.

| Group | Question | Rows |
|---|---|--:|
| G1 | can N hold with a Souslin tree and t=aleph1 (no CH)? | 44 (all T rows of N) |
| G2 | can N hold in 6 p,pl S and 9 p,pl S (models made with random reals)? | 4 |
| G3 | N in 8 Q S | 1 |
| G4 | N with CH and SH (Eisworth's theorem, unread) | 1 |
| G5 | K true in 2B p,pl,Q S, 6B p,pl,Q S | 6 |
| G6 | K true in 6 p,pl S | 2 |

Codes of G1: every row of the tool's list with O false.

## 7. G1, side "N holds": it does in the row 2B plain T   (02:43:47-, end below)
> **Corrections (after `perfect-normality-check-9.md`; see also part 10).**
> * *7.2 does not realise the row 2B plain T.* It gives T Souslin, N, t=cov(M)=aleph1, b=s=c=aleph2 and the Borel conjecture, so N holds in 2B plain T **or** 2B Q T; that there is no uncountable Q-set is not proved. A last step with a second Souslin tree, or a collapse of 2^{aleph1}>c, would make N fail (part 10, theorems 2.1, 2.2). The row 2B Q T is obtained in part 10, 3.1.
> * *7.2, bookkeeping:* the stationary sets are fixed in V, as in section 4 of the report.
> * *7.4.2:* use the lemma (TS), the extended preservation theorem and the new bookkeeping of section 5 of the report. With these 1 Q T and 5 Q T are confirmed.
> * *7.3, 6B:* the idea of keeping a P-point is wrong, since b<=r. See part 10, section 1. *7.3, b=aleph1:* now done in part 10, section 4. *Power rows:* N fails there, part 10, 2.1.
> * *Section 10:* read 42 rows for 41, and leave out 2B plain T.

**Lemma 7.1 (PROVED HERE).** *Let X be perfectly normal, countably compact, not compact. Take U_a (a<w1), D and Z=cl(D)⊆∪U_a as in part 1, section 1: D is countable, the U_a are open and increasing, and Z\U_a is never empty. Let H be the family of A⊆D such that cl(A) lies in no U_a. Then H is a selective coideal: (0) if A∪B is in H, so is A or B; (P) a decreasing sequence A_n in H has A in H with A\A_n finite for all n; (Q) if A in H is partitioned into finite sets, some member of H, contained in A, meets each in at most one point.*
Proof. (0) is clear. X is first countable, and by section 1(b) of part 1 every subspace {y_a : a<w1} which is right-separated in type w1 is HS. As D is countable, D⊆U_c for some c.
(P) E=∩_n cl(A_n)\U_c is closed. For each a>=c the closed sets cl(A_n)\U_a decrease and are nonempty, so E\U_a is nonempty. Choose points of E outside U_a for larger and larger a; as each lies in some U_b, this gives a right-separated subset of E of type w1, contained in no U_a. It has a countable dense subset {e_i : i<w}, whose closure lies in no U_a. Let W^i_n be a decreasing base at e_i. Choose x^i_n in A_n∩W^i_n, and A={x^i_n : i<=n<w}. As A_n decreases, A\A_n⊆{x^i_m : i<=m<n} is finite. As e_i is not in D, it is an accumulation point of A. So cl(A) contains all e_i, and A is in H.
(Q) Do the same with A_n=A and choose the points x^i_n one after another in different pieces, which is possible as each W^i_n∩A is infinite. QED

*Coding.* Let V_{a,n} be open in Z with cl V_{a,n+1}⊆V_{a,n} and intersection Z\U_a. By countable compactness each open set containing Z\U_a contains some V_{a,n}. So A⊆D is in H iff A∩V_{a,n} is infinite for all a>=c and all n. H depends only on the aleph1 sets V_{a,n}∩D, and "A in H" is absolute.

**The poset M(H)** (Mathias forcing with a selective coideal). Conditions (s,A), s⊆D finite, A in H, with the usual order. It is (H,⊆*) followed by M_U for the generic ultrafilter U. By (P) the first is sigma-closed; U is Ramsey by (P) and (Q), and contains each V_{a,n}∩D. M_U is sigma-centred. It has pure decision, so the Laver property, and adds a dominating real. Its generic set B⊆D is infinite and almost contained in each V_{a,n}.
*After B is added there is no space X with these data:* B has an accumulation point z in Z; z is in cl V_{a,n} for all a,n, so in no U_a; but Z⊆∪U_a. This holds in every further extension.

**Theorem 7.2 (PROVED HERE, from standard theorems on countable supports: properness, the aleph2-p.i.c., the Laver property, and Miyamoto's theorem on Souslin trees).** *Over CH, 2^{aleph1}=aleph2 and a Souslin tree T there is a CS iteration of length w2 after which T is Souslin, N holds, cov(M)=aleph1, b=s=c=aleph2 and the Borel conjecture holds. So N holds in a universe of one of the rows 2B plain T and 2B Q T (see the corrections above), with t=aleph1.*
Proof. Divide the ordinals <w2 of cofinality w1 into aleph2 stationary sets, one for each name of a family v=(v_{a,n} : a<w1, n<w) of subsets of w; there are aleph2 names. At a stage of the set of v at which v has appeared, and H(v)={A : A∩v_{a,n} infinite for all a,n} is a selective coideal in V_α, use M(H(v)). At the other stages use Mathias forcing.
*Properties.* CH holds before w2, so the iterands have size aleph1 and are proper. All have the Laver property, so there is no Cohen real over V, and cov(M)=aleph1; hence t=aleph1. Mathias reals give b=s=aleph2. T stays Souslin at each step (a sigma-closed poset, then a sigma-centred one), hence at the end. *Borel conjecture:* a set of aleph1 reals is in some V_α, followed by a Mathias stage and an extension with the Laver property, as in the Mathias model.
*N holds.* Let X in V[G] be a counterexample, with data as in 7.1, D=w, and v=(V_{a,n}∩D). v is in some V_β. By 7.1, for each sequence as in (P) or partition as in (Q) in V_α there is a solution in V[G], so in some V_β'. By CH there are aleph1 such objects in V_α, so for almost all α of cofinality w1 all solutions for objects of V_α are in V_α (whose reals appeared earlier). So H(v) is a selective coideal in V_α, for almost all α of cofinality w1, and so at a stage α assigned to v. The set B added there contradicts the countable compactness of X. QED

*Consistency checks.* CH and T refute N (theorem S): here CH fails at the end, and at each stage with CH the later stages are what destroys the spaces. DP => ~N and DP => s=aleph1: here s>aleph1. t>aleph1 is not claimed: a filter with aleph1 generators whose fillings add Cohen reals has no selective coideal of positive sets.
(Written 02:46:07. The rest of 7 and section 8: thought from then until the `date` in the table.)

**7.3 Other T rows with N: what the method needs.** A poset which adds an infinite B⊆D almost contained in all V_{a,n}, keeps T Souslin, and respects the values of the row.
* *6B plain T* (`--+-++-+++---`), PLAN, expected to work but not written out: Laver forcing with successor sets in H(v), alternating with Laver forcing. The rank argument for properness needs only (0). For the Laver property one uses (P) to make the decisions at the successors of a node converge. To keep a P-point W generating an ultrafilter (so s=aleph1): each set in H splits into two sets in H, by the construction of 7.1, simultaneously for the countably many successor sets; one half can be kept outside a member of W. *To be proved:* the general name of a subset of w, that is, the usual proof for Laver forcing with "all but finitely many successors" replaced by "a set in H"; that T stays Souslin (the poset is not sigma-centred); the isomorphism condition is clear, as the size is aleph1.
* *2B p, 6B p:* in the power rows there are 2^{aleph1}>aleph2 families v and only aleph2 stages. *Failure:* no diamond on w2 guesses them, and one would need a single poset which treats all v of a stage at once, as P(𝒳) does.
* *1 and 5, T:* see 7.4.
* *b=aleph1 (3, 4, 7-10 T):* B must not dominate. For names of dominating functions one needs (P) for finite subsets of D in place of points, so that finite powers of the right-separated subspaces are HS. *Failure:* countable spread of X does not give this.
* *d=aleph1 (11, 11P, 12, 12P T):* **PROVED HERE: if B⊆D is infinite and almost contained in all members of a filter F of the ground model, in a w^w-bounding extension, then F is meagre.** (There is a ground model interval partition all of whose intervals meet B, so each member of F meets almost all intervals.) So a space whose filter of the V_{a,n}∩D is nonmeagre cannot be treated by adding B with bounding posets, and an uncountable discrete subspace is impossible for the space X(T) of theorem S as long as T is Souslin.

**7.4 Rows 1 Q T and 5 Q T.** (after 02:48:18)
*Lemma 7.4.1 (PROVED HERE).* In the setting of 7.1: *(R) for each B in H there are infinite E_i⊆B (i<w) such that every C⊆B which meets each E_i in an infinite set is in H.* Proof. In the proof of (P) with A_n=B take E_i={x^i_n : n<w}, a sequence converging to e_i. Then e_i is in cl(C) for all i. QED
Let F(v) be the filter generated by the cofinite sets and the v_{a,n}; its positive sets are the members of H(v). Let L(v) be the poset of pairs (s,f), s in w^{<w}, f:w^{<w}→F(v), where each new value must lie in f(the sequence so far). It is sigma-centred; the range B of the generic sequence is infinite and almost contained in each v_{a,n}; so L(v) destroys the space X as in section 7.

**Theorem 7.4.2 (PROVED HERE, using the library's iterations for these rows).** *N holds in universes with the rows 1 Q T* (`----++++-----`) *and 5 Q T* (`--+-++++-----`).
Proof. Take the finite-support iterations of length w2 over GCH, with a Souslin tree T, of `Forcing/TowerQSet` and `Forcing/HechlerQSet` (notes, "Splitting reals which keep a tower" and "A Hechler real which avoids some branches"). At stationarily many stages of cofinality w1 for each name v (as in 7.2) add L(v), when H(v) satisfies (0), (P) and (R) in V_α. CH holds at these stages. If X is a counterexample to N in V[G] with the family v, then (0), (P), (R) hold for H(v) in V[G], and as in 7.2 in V_α for almost all α of cofinality w1. So X is destroyed at some stage. T stays Souslin, as the new posets are sigma-centred.
*The two properties kept.* (s) for 5: a_ξ splits each infinite x in N[G], for countable elementary N and ξ>=N∩w1; (t) for 1: no infinite x in N[G] is almost contained in T_ξ, for ξ>=N∩w1. Limits, and the other posets: library. *One step for L(v):* as in part 3, 4.2 ("one step, for an iterand L_𝓘"): let h be a function in N on a positive set B, with values in w, giving possible values of the next element of a name x at the extensions of a stem. If h is constant on a positive set, use that value. Otherwise all sets {n in B : h(n)>k} are positive by (0), and by (P) h tends to infinity on a positive B' in N. Take E_i for B' by (R), in N. Each h[E_i] is an infinite set in N, so it has infinitely many elements in a_ξ, infinitely many outside a_ξ (for (s)), or infinitely many outside T_ξ (for (t)). By (R) the set {n in B' : h(n) in c} is positive, for c=a_ξ, w\a_ξ, or w\T_ξ. So no condition with the given stem forces x to be almost contained in, or almost disjoint from, a_ξ, or almost contained in T_ξ.
The other values of the rows are as in the library: the Q-set is treated as before, Cohen and dominating reals (and unsplit reals for 1) are added cofinally, and s=aleph1, respectively t=aleph1, by (s), (t). QED
*To be checked by the reader against the library:* that its iteration theorem admits further sigma-centred iterands with the one-step property, for names of arbitrary infinite sets and not only for its own posets.
*1 plain T, 5 plain T:* the same without the posets for the Q-set gives N with t=aleph1; *missing* is a proof that no uncountable Q-set appears. The proof for 5 plain S (part 3, 5.2-5.4) uses local versions of the iterands, and L(v) with v cut off at a countable ordinal is not a complete suborder in an evident way.

## 8. G1, side "N fails": from T and t=aleph1, b=aleph1 or d=aleph1
By 7.2 and 7.4, **T and t=aleph1 do not refute N**, whether cov(M) or s is aleph1 or not. For the rows with d=aleph1 I tried to repeat theorem S(b).
*Attempt.* X(T) is built by adding level η, partitioning Y_η into clopen sets Q_l. An infinite D⊆Y_β must get an accumulation point. At a later stage η let K_m be an exhaustion of Y_η by compact open sets. If D is still closed and discrete, D\K_m has points in J_{f(m)}, for a function f=f_{D,η} and a fixed partition of Y_β into compact open J_j grouped by a function of a dominating family. If j_m>=f(m) for infinitely many m, in the sense that D meets a finite union of J_j outside K_m read off from j_m, these finite unions minus K_m are locally finite, and Q_0 may contain infinitely many of them completely. So **all D whose f_{D,η} lies below one of countably many given functions can be caught at stage η** (PROVED HERE, as a choice for countably many infinite families; it does not need to know D).
*Failure.* With a dominating family (g_ξ : ξ<w1) let ξ_D(η) be the least ξ with f_{D,η}<=*g_ξ. D is caught if ξ_D(η)<η for one η. For limits η of points with ξ_D(η')<η, f_{D,η} is put together from the f_{D,η_k} and the points n_k from which they are below g_{ξ_k}. This sequence (n_k) is a new real, and its bound may have an index above η. So a guess is needed (a diamond for w^w with "not dominated"), and d=aleph1 alone does not give one by this route. This agrees with the values known: N fails where such guesses exist.

## 9. Other groups
Not worked on. G4 rests on one paper: Eisworth, *CH and first countable, countably compact spaces*.

## 10. State and times
**New: N true in 2B plain T (7.2), 1 Q T and 5 Q T (7.4), all unread by a second reader.** G1 goes from 44 to 41 rows. All three have b>aleph1; for no row with b=aleph1 and a Souslin tree is N known to hold.
| Work | Start | End |
|---|---|---|
| grouping, rereading parts 1 and 3 | 02:43:28 | 02:43:47 |
| N holds: 7.1, 7.2 | 02:43:47 | 02:46:07 |
| N holds, further rows (7.3), and then N fails (8); no `date` between them | 02:46:07 | 02:48:06 |
| N holds: 7.4 | 02:48:18 | 02:49:41 |

This is far below 30 minutes per side. G1 is therefore not exhausted: the side "N fails" had under 2 minutes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
