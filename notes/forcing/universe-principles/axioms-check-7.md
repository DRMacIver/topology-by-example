# Referee report on sections 0b, 1 and 2 of `axioms-4.md` (Tr in the random model)

Read: the version of 01:58 UTC, 23 December 2026. Section 3, added later, is not refereed (two remarks in 6.6).
Read for this report: Brian-Dow, arXiv 2603.07214 (introduction, 2.1, end of section 3); the survey arXiv 2201.11618
(6.7, 7.5); Shelah-Steprans, math/9308214, Lemma 1.1; Fremlin, *Measure Theory* 3, section 333; Dow-Fremlin, "Compact
sets without converging sequences in the random real model", section 2. Tr in Lean says that every autohomeomorphism
of the remainder is induced by a bijection of cofinite sets; by Stone duality this is the statement studied.
Notation: V satisfies CH, W = V[G] has aleph2 random reals, M_alpha are the stages, r|k is a string of k bits.

## 0. Errors first

1. **Lemma R2, Theorem R (i)=>(ii), 1.4(b): "random forcing keeps the ground reals nonmeagre" is false.** One random
   real makes the ground reals meagre: with N a null comeagre set coded in V, r is in no translate x + N for x in V, so
   V cap 2^omega misses the comeagre set r + N. It also contradicts 2.4 of the same note (non(M) = aleph2, while
   V cap 2^omega has size aleph1). The results survive: replace category by measure (2.1).
2. **Theorem S: no automorphism of C need carry the name of s to the name of r_0.** If s is r_0/2, then [[s < 1/2]] = 1
   and [[r_0 < 1/2]] is not 1. The name of s has an absolutely continuous distribution, not Lebesgue measure. One must work
   below a condition and rescale. Repair in 2.5, with the exact theorem of Fremlin.
3. **Theorem N, details of the back step: the argument is impossible as written.** It makes w cap d an infinite set
   that meets every member of A finitely. A is MAD, so no such set exists. The sketch above the details has the right
   idea, but removing the tails of the z_m can destroy the traces. Repair in 2.3. A must also be infinite.
4. **Corollary R3, (i)=>(ii) is not trivial.** Phi is induced by some e in M[H]; one must find such an e in M. Repair in 2.1.
5. **2.2, "for the Cohen algebra the analogous statement holds by Brian-Dow":** their theorem extends Psi to the full
   Cohen extension; it does not say that the extension maps M[c], c one Cohen real, onto itself. Unsupported as stated.
6. cof(J_0) = aleph2 is proved in 2.4, not 2.8.

## 1. Verdicts

| Result | Verdict |
|---|---|
| Lemma R1 | CORRECT |
| Lemma R2, Corollary R3 | CORRECT AFTER REPAIR (2.1) |
| Lemma M'' (1.3) | CORRECT |
| Lemma G, Corollary G' (1.7) | CORRECT |
| Theorem N (1.9) | CORRECT AFTER REPAIR (2.3) |
| Random-indestructible MAD family, Corollary N, check against Cohen | CORRECT |
| Proposition B (1.9b) | CORRECT; also for f coded in V[G] |
| cof(J_0) = aleph2 | CORRECT |
| Theorem S, its strengthening, Corollary S' | CORRECT AFTER REPAIR (2.5) |
| Theorem R | CORRECT AFTER REPAIR (2.6); it simplifies to alpha = 0 |
| 0b and the six variants | CORRECT, one source text to amend (section 3) |

## 2. The proofs

### 2.1 R2 and R3 by measure
**Fact (F).** V cap 2^omega is not null in a random extension V[G]. A null set of V[G] is inside a null Borel set with a
code in V[r], r random, so inside a section N_r of a Borel N in V with null sections. By Fubini almost every x has x in N_z for
almost no z. Take such an x in V; r is random over V, so x is not in N_r. QED

**R2.** Let e_alpha, e_beta differ at infinitely many points. Thin to disjoint pairs {n, m_n} with e_beta(n) = e_alpha(m_n),
m_n != n. For a uniformly random A the events "n in A, m_n not in A" are independent with probability 1/4, so the set of A for
which only finitely many happen is null. By (F) some A in V has infinitely many. Then e_beta(n) is in e_beta[A] and
not in e_alpha[A] for these n, against e_alpha[A] =* Phi(A) =* e_beta[A]. The rest of the author's proof stands. QED

**R3, (i)=>(ii).** Let Psi in M extend to Phi in M[H]. By (i) some e in M[H] induces Phi. It has a name e(s), s random over M,
and some condition p forces e(s)[A] =* Psi(A) for A in M. Let s, s' be mutually random below p. Both e(s), e(s') induce Psi on
M, so e(s) =* e(s') by the proof of R2, using (F) for M in M[s, s']. Hence for almost all s' in p, e(s)(n) = e(s')(n) for
almost all n for almost all s in p. The function e'(n) = the value taken on more than half of p (0 if none) is in M and
e' =* e(s') for almost all s'. So e' induces Psi. QED

### 2.2 Lemma M'', Lemma G, Corollary G'
**M''.** For s random over N[C, codes], s and s Delta C are random over N, so for some n, m: Phi(s) =* F_n(s),
Phi(s Delta C) =* F_m(s Delta C), and the symmetric difference represents Phi(C). So U, the union of the H_nm, contains every such s. If the
complement of U, coded in K = N[C, D, codes], were positive it would contain a real random over K, hence over N[C, codes].
So U is conull, some H_nm is positive, and the Lebesgue density vote gives theta_(n,m,s)(C) =* Phi(C). All C are served by
countably many Borel maps, so the comeagre set of Lemma 1.1 of Shelah-Steprans is everything. (They credit it to
Velickovic; I read the statement, not his proof.) The hypothesis for N = M_alpha holds as the author says. QED

**G.** Members of L lie in J_x: they are generators of J_x, and l_n almost contained in l_n. The possible values lie in a
countable E in M. For e = l_n, r is in B_e, coded in M, so B_e is not null. The nodes t_k can be chosen: a point y of B_e has all
but finitely many nodes of A_y outside e. Then sum 2^(-d_k) < infinity puts a into J_x, and a minus e is infinite for each e
in E with B_e not null. QED

**G'.** J destroyed by a Cohen real, X infinite and orthogonal to J in the aleph2-Cohen extension, Phi extending Psi there:
Phi(X) is infinite, orthogonal to Psi[J], and lies in M[c'] for one Cohen real c'. The remark on MAD families needs both kinds
under CH. The destructible kind also exists: refine to a maximal almost disjoint family inside the tall Cohen-destructible ideal
{a : a cap A_y is finite for comeagre many y}. QED

### 2.3 Theorem N
Assume A infinite; otherwise K is improper and the theorem fails for proper J.

*Forth.* I rebuilt the author's y with Y1, Y2, Y3, R and the tails. Points to watch: at stage i the points of Y3 avoid
z_0..z_i and those of R avoid z'_0..z'_i; Y3 and R are chosen disjoint; k_m lies above all points of earlier stages. Then
y cap z_m is finite; z'_n is almost in y, because its tails z_m minus k_m miss it for m >= n and R cap z'_n is finite;
y cap g_j is in J, because the parts from Y1 with n >= j lie in c_j, Y2 cap g_j is a finite union of sets h_n cap g_j in J, and Y3 is in J;
h_n minus y is in J in the same way; Y3 cap p and R cap q are infinite. CORRECT.

*Back (repaired).* Let z_m (z'_m) enumerate the d in D with phi(d) cap z = 0 (phi(d) minus z = 0).
**Lemma.** If d minus (z_0 cup ... cup z_i) is not in K for every i, then for infinitely many a in A the set
d cap a minus (z_0 cup ... cup z_i) is infinite for all i.
Proof. Suppose only the members of a finite F have this. Let d' = d minus the union of F. Then d' minus (z_0 cup ... cup z_i) is
infinite for all i, so there is an infinite S contained in d' almost disjoint from every z_m. A is MAD, so S cap a is infinite for some a in A.
Then a is in F, but S misses a. QED

If d is in Q0 the hypothesis holds: phi(d) minus the images of the z's contains phi(d) cap z mod finite, which is not in J.
The same for Q1 and the z'. Now choose:
- for each p in D with phi(p) cap z != 0 an infinite S_p in p almost disjoint from all z_m, inside one member a_p of A
  (a trace of S on a member, by maximality); for each q with phi(q) minus z != 0 likewise T_q, almost disjoint from all z'_m,
  inside a_q; then replace these countably many sets by pairwise disjoint infinite subsets;
- for each d in Q0 infinitely many members a, all different and different from all a_p, a_q, and an infinite u inside
  d cap a almost disjoint from all z_m (Lemma); for each d in Q1 likewise sets v almost disjoint from all z'_m, in further members.
The countable families {z'_m, S_p, u} and {z_m, T_q, v} are orthogonal: the u, v, S, T are pairwise almost disjoint and
z_m cap z'_n =* 0; for S_p against z_m and T_q against z'_m use the choice. Two countable orthogonal families are separated by some w.
The type of w is right. For d in Q0, w cap d has infinite intersection with infinitely many members of A, so it is not in K:
a set almost covered by finitely many members meets only those infinitely. The same for d minus w and Q1. This is
the invariant for <D, w> in contrapositive form. QED

*Indestructible MAD family.* Start with an infinite partition. For a pair (p, f) either f(x) meets some c_n infinitely on a positive
subset of p, or the finite sets F_n catch f(x) for all n outside a set of measure at most mu(p)/2. In both cases p does not force f to be
almost disjoint from A. *Corollary N* follows as written. J_0 is a tall P-ideal: (i)-(iii) are correct. *Cohen check:*
correct; it uses only that Cohen forcing is countable.

### 2.4 Proposition B and cof(J_0)
**B.** For a in M_alpha (alpha above the root) all but aleph1 of the xi in I have (r_xi, u_xi) random over M_alpha. If a is in J_f,
f(r_xi) cap a is finite for these, so Phi(a) misses h(r_xi, w, u_xi) mod finite. If {(x,u) : Phi(a) cap g(x,u) infinite} were positive,
coded in M_beta, then of countably many of the points with xi above beta, which are independent over M_beta, one would lie in it.
The converse is the same with the roles exchanged. A code of f in V[G] has countable support, which goes into the root.
Every J_f is Exh of the submeasure mu{z : a meets f(z)}, so an analytic P-ideal, not only for f of branch type. QED

**cof(J_0).** Take the pieces of each U_n pairwise incomparable. A branch in infinitely many pieces lies in infinitely many U_n, a
null event, so a_N is in J_0. A branch y in N has a piece t_n of U_n below it with 2^(-|t_n|) < 2^(-n), so
infinitely many different pieces. Hence cof(J_0) >= cof(N) >= non(M) >= cov(N) = aleph2 = c. QED

### 2.5 Theorem S
**Source for the relative Maharam theorem (read).** Fremlin, *Measure Theory* 3, 333C(b): for totally finite measure
algebras A, B, a closed subalgebra D of A and a measure-preserving homomorphism phi : D -> B, if the relative Maharam types of A_a over D
and of B_b over phi[D] agree for all nonzero a, b, then phi extends to a measure isomorphism A -> B. If D is countably
generated and A is homogeneous of uncountable type kappa, the relative type is kappa everywhere (argument of 333D). The special case of a
free product is 333E-333G. The author's citation is right in substance, but it asks for phi to preserve measure.

**Proof.** C is the measure algebra in W_0 = V[G|R], homogeneous of type kappa, |R| < kappa. Statements with
parameters in W_0 are decided by 1, so 1 forces that psi(., p) defines an automorphism, and the name of Phi is invariant
under *every* Boolean automorphism of C in W_0, measure-preserving or not. For r_0 the author's argument is correct: H(r_0, u) and
H(r_0, u') both represent Phi(r_0), and for almost all (x, u') the measure of {u : H(x,u), H(x,u') differ beyond n} tends
to 0, so F(x) =* H(x,u'). So 1 forces Phi(r_0) =* F(r_0).
Now let s be random over W_0 and q in G' force this. Then nu(E) = mu(q meet [[s in E]]) is absolutely continuous; let rho be its
density. As rho(s) is finite, some q_1 = q meet [[rho(s) <= m]] is in G'; shrink it so that its measure is below 1. Its density rho_1 is
<= m. With another coordinate t_1, uniform in [0,1], put q_2 = [[t_1 < rho_1(r_0)/(2m)]]. Then
mu(q_2 meet [[r_0 in E]]) = mu(q_1 meet [[s in E]])/(2m) for all Borel E. So q_1 meet [[s in E]] -> q_2 meet [[r_0 in E]] is an
isomorphism of countably generated closed subalgebras of C_(q_1), C_(q_2), measure-preserving after rescaling. By 333C(b) it
extends to C_(q_1) -> C_(q_2). The complements are nonzero and homogeneous of type kappa, so isomorphic (331I). The union is a
Boolean automorphism pi of C with pi(q_1) = q_2 and pi(s) = r_0 below. Apply pi^(-1): q_1 forces Phi(s) =* F(s).
So one Borel map serves all reals random over W_0, and Lemma M'' applies. QED
**S'** follows, with parameter Psi; "Psi has exactly one extension" is decided by 1.

### 2.6 Theorem R
(i)=>(ii): the inducing e has e[c] =* c for c in V, and R2 by measure (2.1), applied to e and the identity, gives e =* id.
(ii)=>(i): as written, with S' repaired. Nontriviality of Psi is not used. QED
**Simplification.** An automorphism that fixes the sets of M_alpha fixes those of V. So (ii) for alpha = 0 implies (ii) for all alpha, and
Theorem R reads: Tr holds in the random model iff no automorphism other than the identity fixes every ground set.

### 2.7 Other statements of sections 1 and 2
Checked and correct: 1.1 (the claim on L), the Delta-system of 1.4, the necessary condition of 1.7, 1.8, the omitted type in 2.2,
2.6, the thick-part lemma of 2.7, 2.8(i), the slalom remark of 2.10, the correction to 2.16. Rightly marked as guesses: 2.8(iii), 2.12, 2.16.
Not re-proved: the quoted theorems of 2.9.

## 3. Section 0b and `values-axioms.yaml`

- The summary of `axioms-check-5.md` is accurate.
- The six `axioms3-cell11-*` entries carry the values of `axioms-check-5.md` 3.5 without change: the common part (~BN, D, ~Hu, ~Me, ~R, M,
  ~C, ~Co, ~Pa, C2, ~TC, ~Tr, ~OC, ~PF, ~O1) and X, E, O by row (power T, S: X, E; plain T, S: ~X, E; Q T, S: ~X, ~E; O only in the S rows).
  ~Z is not listed but follows from ~Hu by the Lean rule Z => Hu.
- **Plain T and plain S (repair 3.3 of the last report): I reconstructed it, CORRECT.** The collapse is closed under aleph1 steps, so no
  new subsets of omega1, reals, or sets of aleph1 reals appear. aleph1 and aleph2 survive and 2^aleph1 = c = aleph2. The invariants are aleph1 or c and
  are decided by families of size aleph1. An uncountable Q-set contains one of size aleph1, so E stays true. Souslin trees and partitions
  into aleph1 closed sets are coded by subsets of omega1. The automorphism group of P(omega)/fin has no new trivial members, so ~Tr stays. Both
  entries can be marked `checked: true`, relative to the power models of 3.2.
- **To amend:** the source of `axioms3-cell11-qset-souslin-not-tr` says "CH ground with the Souslin pair" and the promise iterands, as for row T.
  In row S the trees must be killed: `axioms-check-5.md` 3.1 uses the version with trees (`supplies_tree_slalom`). The values are right.
- Run read-only on the work copies with the other current files: consistent, 101 exact rows. The figure is now 66860 combinations; the
  figure 68396 and the four Tr counts of 0b belong to the files of 01:17 and could not be reproduced.
- `notes/forcing/universe-principles/values-axioms.yaml` still lacks the six variants and the two `checked` marks.

## 4. Literature

- Brian-Dow, Question 3.4 (read): "Are there nontrivial automorphisms of P(omega)/Fin in the random real model? What about the kappa-random
  real model for kappa >= aleph3?" Introduced as open, with no partial result. Their method needs (omega, omega)-gaps.
- Survey, 6.7 (read): open for random reals and for other standard c = aleph2 models from a single Suslin forcing.
- Farah-Shelah (survey 7.5, read): random reals with creature forcings and a measurable cardinal give Tr. The creature forcings make the ideal of trivial
  sets dense. This says nothing about random reals alone.
- Dow-Fremlin (section 2 read): random reals add no nontrivial converging sequence to a compact F-space of the ground model; every infinite
  set of new points is separated by a *ground* sequence of disjoint clopen sets. This bears on the question (5.1); the note does not cite it.
- Web searches (02:00, 02:07) found no answer and no later paper. I have not shown that there is none.

## 5. An attempt on the sharpened question (02:06:06 to 02:22:48)

M is a stage, r random over M, X_a = {k : r|g(k) in a_k} for a in M, a_k a set of strings of length g(k). Every set of M[r] is
=* some X_a (approximate by clopen sets, Borel-Cantelli). Theta fixes every set of M.

### 5.1 The Cohen/random difference for pointwise maps
If c_k -> c are Cohen over M, then {k : c in E_k} -> {k : c_k in E_k} is well defined mod finite and fixes ground sets: whether c is in a ground Borel
set is decided by a finite part of c. For random reals the same formula needs r_k -> r in the Stone space of the ground measure algebra. That algebra is
complete, so by Dow-Fremlin there is no such sequence, except an eventually constant one.

### 5.2 Rigidity of pointwise maps, level by level (PROVED)
**Theorem D.** Let Theta : P(omega)^(M[r])/fin -> P(omega)^W/fin be a homomorphism fixing M. If for every g in M some rho_g in W has
Theta(X_a) =* {k : rho_g(k) in a_k} for all a in M of level g, then Theta is the identity.
Proof. Let rho = rho_g0 differ from r|g0 on an infinite Z, g0 increasing, Delta_k the first difference, k in Z. Constants give Delta_k -> infinity.
Random forcing is bounding, so some increasing h in M has, for almost all n, at least 4^n points k of Z in [n, h(n)) with distinct
Delta_k < h(n). Let g = max(g0, h), n_(j+1) = h(n_j), I_j = [n_j, n_(j+1)), G_j = n_(j+1). By (F) rho_g(k) extends rho(k) for almost all k. For almost all j the
strings rho_g(k)|G_j, k in I_j, take at least 4^j values. Choose W_j, a set of strings of length G_j, each with probability 2^(-j). Almost surely |W_j|
<= 2^(1-j) 2^(G_j) and W_j contains one of these values, for almost all j. By (F) a sequence (W_j) in M does this. Let a_k be the
strings extending W_j, k in I_j. Then X_a is finite and {k : rho_g(k) in a_k} is infinite. Contradiction. QED
**Corollary.** Theta cannot be compatible with ground finite-to-one maps. If Theta_T on P(T_g), T_g = {(k, s) : |s| = g(k)}, fixes ground sets and
satisfies Theta_T(q^(-1)[Z]) = q^(-1)[Theta(Z)] for the projection q, then the image of the graph of r|g is the graph of a function mod
finite (a double or empty fibre over infinitely many k is pulled back to a contradiction), so rho_g exists. So a natural family of such maps is the identity.

### 5.3 A partial map that moves r (PROVED), and one that cannot be extended (PROVED)
Let flip(s) change the last bit of s.
**Proposition.** X_a -> {k : flip(r|k) in a_k}, a_k a set of strings of length k, is a well-defined automorphism of the algebra
{X_a : a in M} (size aleph1, it contains P(omega) cap M). It fixes P(omega) cap M and sends r to its complement (up to a shift of the index).
Proof. Given r|(k-1), each child has probability 1/2. By Levy's conditional Borel-Cantelli lemma, r|k is in a_k infinitely often iff
r|(k-1) has a child in a_k infinitely often iff flip(r|k) is in a_k infinitely often. QED

**Theorem E.** Let the index set be D = {(n, q) : n in I_N, |q| = m_N}, with I_N consecutive intervals, |I_N| = 8^N, m_N > max I_N. The same
map at level l(n, q) = n, {(n,q) : r|n in a_(n,q)} -> {(n,q) : flip(r|n) in a_(n,q)}, is also a well-defined automorphism of its algebra
over M. It has **no** extension to an automorphism Theta of P(D)/fin of M[r] (or of W) that fixes the ground sets.
Proof. Suppose a condition forces that Theta is one; take probabilities relative to it. Let U = {(n,q) : q initial in r}, V = Theta(U).
(1) U is contained in {(n,q) : q|n = r|n}, a set of level l, so for almost all (n,q) in V, q|n = flip(r|n).
(2) For an infinite ground c, U has infinitely many points over c, so V has too. If the probabilities that V has a point over n had lim inf 0, a ground c
with summable probabilities would contradict this. So they are >= delta > 0 for almost all n.
(3) So with probability >= delta/2, V has a point (n, q_n) over at least (delta/2) 8^N of the n in I_N. By (1) q_n first differs from r at its n-th bit, so
these q_n are distinct.
(4) Choose sets A_N of strings of length m_N, each string with probability 2^(-N). For large N some choice in M has measure <= 2^(2-N) and contains one of the q_n
with probability >= delta/4. Let a = {(n,q) : n in I_N, q in A_N}, a ground set. U cap a is finite by Borel-Cantelli, but V cap a is infinite with
positive probability. Contradiction. QED
So a partial automorphism over M with an uncountable domain, preserving all types over M, need not extend, even to one more set.

### 5.4 One wall can be passed (PROVED), and where this stops
In the first Proposition (one index at each level) let I_n be blocks and let b_k, k in I_n, be one ground set B_n of strings of length G_n > max I_n, with G_n
below I_(n+1) and density 1/n in the cone of every string of length max I_n. For a given pointwise rule "flip(r|k), then
some tail", suitable ground sets B_n of density 2^(-n), with 8^n points in I_n, refute it as in Theorem D. But an image of X_b exists for density 1/n: put I_n into Y iff an event t_n of
probability 1/n, on bits of r after G_n and before I_(n+1), happens. For a in M let e_n (e'_n) say that X_a (its image) meets I_n. Then X_a cap X_b is infinite iff the sum of e_n/n diverges, and
the image condition is that the sum of e'_n/n diverges. These agree almost surely, since conditional probabilities of e_n and e'_n given r|(min I_n - 1) differ at
most by a factor 2. So the flip extends over X_b, not pointwise.
*Stops at:* extending the flip over an arbitrary X_b. In finite form: given y uniform in 2^d and a random set J(y) of levels, find for r uniform a random set Z(r)
of levels such that {flip(r|k) : k in Z} and {y|k : k in J} hit every set of strings with probabilities within a constant factor C, and the same for the
complements, with C independent of d. Linear programs gave as the largest least C 2.00 for d = 2 (about 1350 choices of J, with hill climbing) and 2.2 for
d = 3 (23 choices only). This is no
evidence about growth. Theorem E shows that with many indices at one level the constant is unbounded.
So neither side is settled. A non-identity Theta must be non-pointwise at some level (Theorem D) and cannot extend a flip of a level used by many indices (Theorem E).

Time by `date`: 02:06:06 to 02:22:48, 16.7 minutes. This includes about 10.5 minutes of waiting for the linear programs, during which nothing
else was done. Theorem D, 5.1 and 5.3 (Proposition) were found just before 02:06, while the proofs of section 2 were being checked.

## 6. The logged attempts

1. **Side Tr: real and different.** The Sigma^1_2 suggestion (refuted), the Delta-system on the coordinates (four variants), the transposed Silver argument, the
   functional equation, gaps and the ideals J_f. Each stops at a stated step, and the stated steps are correct.
2. **Side not Tr: real, but fewer than nine.** C1, C3 and C9 stop at one obstacle, a B-linear extension of the Boolean power. C2, C5 and 2.8 are one approach,
   coherent families over J_0. C4 is one line. C6 is a review of literature. C7 is separate. C8 is a sketch with a guess at its main step. So
   there are about four different approaches.
3. **Time.** The log gives 27.5 minutes (Tr) and 21 minutes (not Tr), and itself removes a sleep of 150 seconds. The file times agree with it.
4. Theorem R is the main gain: it turns the question into one about automorphisms fixing the ground sets.
5. The question remains open here. Neither side should get a value in the yaml.
6. *On section 3, seen at 02:16 and not refereed.* Its Theorem L is my Theorem D and its Proposition W is close to 5.3; I had both before I read
   them. Proposition V (3.1) repeats the false statement on nonmeagre ground reals; the measure argument of 2.1 repairs it. Theorem E above is
   different from its Theorem O: no further sets have to be fixed.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
