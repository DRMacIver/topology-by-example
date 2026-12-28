# Report on property-I-4.md

I did not write any of the manuscripts. Read in full: property-I-2, -3, -4, -check-2; in part: property-I, -check-3. Nothing here is checked in Lean. My own results (section 2)
have had a second reader; Lemmas 5-8 are given in the corrected form. Labels as in the [README](README.md). The codes X, I, C, ... of the table are in `notes/forcing/universe-properties.yaml`.

## 0. Errors first

1. **(KH) of Proposition 4.6 is FALSE under p > aleph1, for every admissible base X^0 and at every stage** (Theorem 2 below). So under MA(aleph1) + c = aleph2 the implication "(KH) => not I" is true
   but empty. The claims in 4.6, C16 and C18 that these rows "reduce to (KH)" must be withdrawn. Remark (b) after 4.6 saw this only for chains of length 0. But the proof of 4.6 itself uses
   trivial steps ("otherwise do nothing"), and a chain of omega trivial steps over X_Gamma has cofinality omega, so Proposition K already refutes (KH) as stated. For bases of weight aleph1 it is false in *every* row with
   s > aleph1 (Theorem 1). A repaired principle (KH*) is in section 1.
2. **4.5, 4.5' and P.7 are correct but their conclusions are nearly trivial.** Point resolutions with finite fibres keep character <= aleph1 through any chain of length < omega2. Under p > aleph1 every infinite compactum of character
   <= aleph1 has a nontrivial convergent sequence (their own 4.1). So *every* X^lambda, lambda < omega2, has one, whatever is resolved. The codings of C5, C10, C14-C17 and P6-P13 cannot protect any stage. The only thing that matters is the limit of length omega2.
3. **C19 recommends a model in which the question is already settled.** After a countable-support iteration of omega^omega-bounding posets over CH, d = aleph1. As s <= d, also s = aleph1, D is true, and not I holds by the Lean rule `D, ~BN => ~I`.
   This is not in cells 2, 2B or 4. For those one needs unbounded reals without Cohen reals (Laver property: Mathias or Laver type).
4. **The proof that the uniformisation poset has property K contains a false step** ("on a club of eta, rho_eta is below the new delta's of p_eta"). Repair in section 1.
5. **4.17 (C14) is not proved as stated** ("eventually 0 on N_delta"), and it contradicts the repair of C5 on the special bit. Repair in section 1.
6. **4.9 is a triviality**: nonempty open sets U_k converging to x form a countable local pi-base at x. So *no* point of uncountable pi-character is a limit of open sets; the map h is not needed.
7. **The frame of the question.** I is not "a theorem when s = aleph1 or CH". CH gives I. s = aleph1 *without* CH gives not I. Also s < c and s < aleph_omega gives not I (Lean rule `SL => ~I`), even with s > aleph1. The unsettled hypothesis is
   **s = c > aleph1 (or s >= aleph_omega)**, not s > aleph1. One of the 33 rows, MA(aleph1), has not I by Model 10, where s = aleph2 < c.
8. C18-C20 are remarks, not attempts.

## 1. Verdicts

| Item | Verdict |
|---|---|
| P1 (Lemma P.1) | **CORRECT AFTER REPAIR** of (e) |
| P.4, P.4' | **CORRECT** |
| P.6, P.6' | **CORRECT**, but the conclusion is trivial (error 2) |
| P.7 | **CORRECT**, trivial. The "correction" after it (the coding bites at X^{omega+1}) is **FALSE**, see below |
| Uniformisation poset, property K | **CORRECT AFTER REPAIR** |
| Split_omega in ZFC | **CORRECT**. Moore's theorem read and confirmed; it is not needed, an elementary proof is below |
| 4.5' | **CORRECT** (first part trivial; the part with an arbitrary last round follows from Theorem 2) |
| 4.6 as an implication | **CORRECT** (with its marked repair). As a reduction for rows with t > aleph1: **FALSE** (vacuous). Repair: (KH*) |
| C14 (4.17) | **CORRECT AFTER REPAIR** |
| C15 | **CORRECT** |
| C16 | the two starred computations are correct; "the most promising form for (KH), every proof found so far fails there" is **FALSE** (Theorem 2 covers all fibres) |
| C17 | correct inside the simplified model, with one **GAP** for all j at once (repaired below). It has no consequence for X_Gamma |
| C18 | first bullet **CORRECT AFTER REPAIR**; second bullet **FALSE** as a reduction |
| C19 | first bullet **CORRECT**; second correct as an implication, its suggested model is **FALSE** (error 3) |
| C20 | **CORRECT** as a conditional statement; no new content |

**P1.** (a)-(d) reconstructed. (a) preimage of C^{omega1} and Zorn. (b) h^#(U) contains a cylinder, so the clopen sets h^{-1}(C) are a pi-base; points d_n over a countable dense set are dense. For a local pi-base (V_n) at x the sets h^#(V_n) form one at h(x). (c) K has no isolated point, so the trace on D minus {x} has the strong finite intersection property.
(d) an unsplit J. (e) says "weight c" for closed subspaces of an arbitrary counterexample X. (d) gives only weight >= s, and X may have weight > c. *Repair:* weight >= s in X; weight exactly c for closed subspaces of the separable K when s = c.

**P.4.** All four steps check. In (3), T upward well-ordered gives the first member of D_n above d; maximality of A_n makes t' of height >= alpha comparable with a member a of A_n, and t' > a is impossible by height. (4) a dense subset of C gives the same extensions as C. For P.4', the image of a well-ordered chain under U -> int cl U is well-ordered, and RO(K) = RO(2^{omega1}) by irreducibility.

**4.5'.** Reconstructed. J_k must be unsplit by the aleph1.m sets on the y side and the aleph1.m sets on the z side together. f is evaluated only at points different from its centre, because y_j^delta != y_j (repair of C5) and y_j^delta != z_delta (z_delta|delta = z|delta and delta >= delta0). In the last round only "V splits finitely many fibres" is used. If a fibre has fewer than i points for infinitely many j, these j do not have code i, so they are dropped with finitely many exceptions.

**P.7 and the sentence after it.** The proof is right (a clopen set of X^omega comes from some X^n, so the intersection of the Delta_k is never needed). But the text then says that the coding does protect X^{omega+1}. It does not: X^{omega+1} has character <= aleph1 < p. Choose the shifted points inside X^omega, not over the old shifted points of X^0; then no coding can touch them (Theorem 2).

**4.6.** Checked: (1) irreducibility passes to limits, pi-chi(f(x)) <= pi-chi(x). (2) Theorem C with tau = aleph2 = cf(omega2) is its case (iii); a closed subspace of X^0 mapping onto 2^{omega2} would contain a closed subspace with pi-character >= aleph2 at each point (Shapirovskii), against character aleph1. (3) |X^zeta| <= 2^{aleph1} = aleph2; code a point of X by the function zeta -> index of its projection. No coherence of the enumerations is needed, only that alpha is closed for the values.
Shelah's theorem applies since cofinality omega differs from cf(omega1).
*Repair.* **(KH*)** *There is a nonempty class 𝒞 of good chains of length < omega2 over one X^0, closed under unions of increasing sequences of length < omega2, such that for every chain in 𝒞 and every nontrivial convergent sequence of its last space there is an end-extension in 𝒞 in whose last space no sequence of lifts converges.*
(KH*) and 2^{aleph1} = c = aleph2 imply not I: follow the proof of 4.6, and at a correct guess alpha run the whole extension (fewer than omega2 steps) before resuming; the chain has reached length alpha at club many alpha. QED

**Uniformisation poset.** *The false step:* take p_delta = {(delta,0)} for all limits delta. Then rho_eta = sup of the earlier delta's *equals* the new delta for club many eta, L_delta cap rho_eta is infinite, and nothing is regressive.
*Repair.* The new parts are pairwise disjoint finite sets, so thin out once more by recursion such that rho_eta < min(new part of p_eta) for *every* eta < omega1. Now each L_{delta'} cap rho_eta (delta' new in p_eta) is finite. On the club where rho_eta = eta its maximum is < eta, and Fodor gives zeta. The rest is right:
a conflict alpha in L_delta cap L_delta' has alpha < delta <= rho_eta, so alpha < zeta; if delta, delta' have different positions it is copied into p_eta, and if they have the same position the patterns give equal colours. Property K of finite-support products and the density argument are correct.

**Split_omega.** I read Moore, *A solution to the L space problem and related ZFC constructions* (arXiv math/0501524). Theorem 1.10: there is f: [omega1]^2 -> omega1 such that for uncountable A, B and xi < omega1 there are alpha in A, beta in B with alpha < beta and f(alpha,beta) = xi (also Theorems 5.1, 5.2). So the recollection is exact, and the Fodor argument from it is correct; it needs only one set P_delta.
*Elementary proof (PROVED HERE).* Let r_alpha (alpha < omega1) be distinct members of 2^omega and P^i_delta = {alpha < delta: r_alpha(i) = 1}. If A is unbounded, some i has both {alpha in A: r_alpha(i) = 0} and {alpha in A: r_alpha(i) = 1} uncountable; otherwise, after removing countably many members, all r_alpha (alpha in A) would be equal. For club many delta both sets are cofinal in delta. QED
Here P^i_delta is the trace of one set. So Split_omega, with its countably many sets, is much weaker than Moore's theorem.

**C14.** The bound n_sigma(y_j^{delta'}) >= min e_delta^{-1}[delta',delta) shows n -> infinity as delta' -> delta. It does not make {n_sigma(y_j^{delta'}): delta' <= xi} finite, so continuity at delta says nothing about those members of N_delta. *Correct statement:* if y_j^{delta'} -> y_j^delta, there is xi < delta such that g_sigma(n_sigma(y_j^{delta'})) = the special bit of y_j^delta at delta, for all delta' in (xi,delta).
(With the repair in C5 that bit is 1 - s_{y_j}(delta), and not always 0 as the proof says.)

**C17.** N_delta as the set of records is right, and so is the pressing-down argument against A* cap [xi,delta) inside L_delta. *Gap:* the sets A*_j = {eta: r_z(eta) = r_{y_j}(eta)} are not free: y_j -> z forces every eta into almost all A*_j. One f^{-1}(0) for all j does not do that.
*Repair under MA(aleph1):* partition a stationary co-stationary set into stationary S_n (n < omega). Uniformise the colouring with value n + 1 on L_delta (delta in S_n) and 0 on the other ladders by F: omega1 -> omega, and let A*_j = {F <= j}. These sets increase to omega1, are unbounded, and A*_j is almost disjoint from L_delta for delta in S_j. QED (still the simplified model). By error 2 nothing depends on it.

**C18.** "The final model always has Souslin trees" needs, besides Shelah's theorem on one Cohen real, that the tree survives the tail; it does, because the tail is a finite-support iteration of sigma-centred posets. The second bullet falls with (KH).

**Spot checks outside the list.** 4.1, 4.7 correct. "Special class" after P5 correct. P5's obstruction rests on the remark after Theorem 3.3 of Dow-Shelah, which I read: the space there does not map onto 2^{omega1}. P9-P13 were read, not refereed.

## 2. My own attempt: hyperspace limits of G_delta cells

The approach (Vietoris limits of the G_delta cells around y_j) is in none of the files.

*Setting.* Y zero-dimensional compact, no point of countable pi-character, y_j -> u, y_j != u, every point of character <= aleph1. (N^j_alpha: alpha < omega1) is a clopen base at y_j and G_j^delta the intersection of the N^j_alpha, alpha < delta (0 < delta < omega1). Standard facts used: s <= d, t = p.

**Theorem 1 (PROVED HERE; s > aleph1 and w(Y) <= aleph1).** There is an infinite J such that for each delta and each clopen c, G_j^delta meets c for almost all or for almost no j in J. Fix such a J and let H_delta = {v: every clopen c containing v meets G_j^delta for almost all j in J}. Then
(a) a clopen c is disjoint from H_delta iff c misses G_j^delta for almost all j in J; u is in H_delta.
(b) No point of H_delta has a countable local pi-base in H_delta. So H_delta is crowded, and some closed subset of it maps onto 2^{omega1}.
(c) If Z is closed, V is clopen in Y minus Z, y_j is not in Z for almost all j in J, and V splits (y_j: j in J) into two infinite parts, then Z contains some H_delta.
*Proof.* J is a set not split by aleph1 given sets. (a) compactness. (b) Let O_n (n < omega) be clopen sets meeting H = H_delta such that every clopen N containing v has some n with O_n cap H inside N. Then O_n minus N misses H, so by (a) O_n cap G_j is inside N for almost all j in J, and it is nonempty for almost all j.
O_n cap G_j is the intersection of a decreasing sequence of clopen sets U_{n,j,m} (m < omega). So there is f_N with U_{n,j,f_N(j)} inside N for almost all j. There are aleph1 < s <= d functions f_N, so some f is dominated by none of them. Then each N contains some U_{n,j,f(j)}, a nonempty open set, and v has a countable local pi-base in Y. Contradiction.
(c) For almost all j some N^j_{alpha_j} lies in V or in Y minus (V u Z). Let delta be above all alpha_j. If v in H_delta minus Z, a clopen neighbourhood of v lies on one side and meets G_j^delta for almost all j in J, but for infinitely many j G_j^delta lies on the other side. QED

**Theorem 2 (PROVED HERE; p > aleph1, no hypothesis on w(Y)).** There is an infinite J such that no clopen subset of Y minus {u} splits (y_j: j in J) into two infinite parts.
*Proof.* Let (N_alpha) be a clopen base at u, closed under finite intersections. For infinite I and any delta some {j in I: G_j^delta not inside N_alpha} is infinite; otherwise the G_j^delta (j in I) converge to u, and as in (b) (aleph1 < d) u has a countable local pi-base. By recursion, with pseudointersections at limits, get J_delta decreasing mod finite and alpha(delta) with G_j^delta not inside N_{alpha(delta)} for j in J_delta.
Let J* be a pseudointersection of them (t > aleph1), y_j^delta in G_j^delta minus N_{alpha(delta)} for almost all j in J*, U a nonprincipal ultrafilter containing J*, and z_delta = U-lim y_j^delta. Then z_delta != u. As characters are <= aleph1 < p, one infinite J inside J* has y_j^delta -> z_delta along J for all delta.
Let V be clopen in Y minus {u}. For delta above countably many bounds, y_j^delta is in V iff y_j is. V is constant near z_delta, so it contains almost all or almost none of the y_j, j in J. QED

**Corollary A.** Let (X^zeta) be a good chain in the sense of 4.6, lambda < omega2. X^lambda has character <= aleph1 (a base at a point of a resolution with finite fibres is indexed by a base below; at limits take unions) and no point of countable pi-character. So under p > aleph1 Theorem 2 and Lemma 4.7 refute (KH) at X^lambda, for every base and every lambda. If w(X^0) <= aleph1 and at most aleph1 points are resolved at each step, Theorem 1(c) with Z = {u} refutes it from s > aleph1 alone.
Bases of weight aleph1 are no loss: Lemma 3 holds for *every* X_Gamma, Gamma closed under restriction (its proof changes only a free bit), so |Gamma| <= aleph1 is allowed.

**Corollary B.** This supplies a proved form of the remark at 4.3 of property-I-2.md. If Clop(K_M), |M| = aleph1, is a quotient of a counterexample as in P2, then an element b which splits (y_j: j in J) *without splitting infinitely many of the fibres over the y_j themselves* must split every fibre over a closed set that maps, on a closed subset, onto 2^{omega1}.

**Theorem 3 (PROVED HERE; s > aleph1).** Let Y = X^0 have weight <= aleph1 and J be as in Theorem 1. Let X be the last space of *any* good chain over Y, of any length (also omega2), and F_j the fibre of X over y_j. Then
(i) for every clopen b of X the set {j in J: F_j meets b} is finite or cofinite in J. So the F_j converge in the Vietoris topology to a nonempty closed set F inside the fibre over u.
(ii) If F has a point which is a G_delta point of F, then some points x_j in F_j (all j in J) converge in X to one point.
*Proof.* For clopen b of X let Z_b be the set of y in Y whose fibre is split by b. *Z_b is closed and scattered:* induction on the length of the chain. Limits: b comes from an earlier stage. Successor: b splits finitely many fibres over the previous stage; away from the images in Y of these points b comes from the previous stage, so Z_b minus a finite set is locally scattered.
Let V_b be the open set of y whose fibre lies in b. X -> Y is irreducible, so F_j meets b iff y_j is in cl V_b; and cl V_b minus V_b is inside Z_b.
*Claim: if y in cl V_b and G is a countable intersection of clopen neighbourhoods W_n of y (decreasing), then G meets V_b.* Otherwise L = the intersection of the cl(V_b cap W_n) lies in cl V_b minus V_b, so it is scattered and nonempty; take v isolated in L and a clopen O with O cap L = {v}. Then the nonempty open sets O cap V_b cap W_n converge to v, against uncountable pi-character.
Suppose I = {j in J: F_j meets b} and J minus I are infinite. For j in J minus I a neighbourhood of y_j misses cl V_b, so for some delta all G_j^delta, j in J minus I, miss V_b. By the definition of H_delta, H_delta misses V_b. For j in I choose (claim) a clopen O_j inside V_b meeting G_j^delta. Choose an infinite I' inside I such that the G_j^delta cap O_j have a limit H' as in Theorem 1.
H' is nonempty and inside H_delta cap cl V_b, hence inside Z_b, so it has an isolated point. But the proof of (b) applies to H' (only closed G_delta sets are used). Contradiction. Convergence to F follows by compactness.
(ii) Let {x} be the intersection of F with clopen b_0, b_1, ... (decreasing). Choose x_j in F_j cap b_{n(j)} with n(j) -> infinity. By (i) every cluster point of (x_j) is in F, and it is in all b_n, so it is x. QED

**Corollary C.** Countably many further rounds never kill such a J: the fibre over u is then metrizable, so F has G_delta points. If the final space X refutes I, then F is an infinite compactum with no nontrivial convergent sequence and no G_delta point, and no closed subspace of F maps onto 2^{omega1} (Theorem C with tau = omega1 for the fibre over u).
So **a chain construction over a base of weight aleph1 can succeed only if there is an infinite compactum without nontrivial convergent sequences that does not map onto [0,1]^{omega1}** (Nyikos's Problem 3, section 3). Under b = c Dow-Shelah's space is one, so this is a requirement, not a refutation. It has to be met over the limit of every such sequence at every stage of weight aleph1.

**The hypothesis on J in Theorem 3 is needed, and gaps are the mechanism (PROVED HERE, ZFC).** Let (A_alpha, B_alpha), alpha < omega1, be a Hausdorff gap (increasing mod finite, A_alpha cap B_alpha empty). Let N be the Stone space of the algebra on D = {p_j, q_j: j < omega} generated by the finite sets and c_alpha = {p_j: j not in B_alpha} u {q_j: j not in A_alpha}. Its remainder is a copy of omega1 + 1, with top point t in all c_alpha.
Let Z = 2^{omega1} x N, and let Y be the quotient of Z that identifies (0,p_j) with (0,q_j) to a point y_j and {0} x (N minus D) to a point u. Z is the last space of a good chain over Y: first resolve all y_j into two points, then the point over u which contains (0,t) by c_alpha, for alpha < omega1. Y has weight aleph1 and no point of countable pi-character (sets {r(eta) = 0} x N are saturated).
y_j -> u in Y. *No choice of lifts x_j in {(0,p_j),(0,q_j)}, j < omega, converges in Z.* A limit (0,t) makes E = {j: x_j = (0,p_j)} fill the gap; any other limit is outside some c_alpha, so almost all j would be in A_alpha u B_alpha, whose complement is infinite. QED
So one sequence can be killed for all lifts by omega1 rounds. By Theorem 3 this cannot happen in this form on the J of Theorem 1, where the clopen sets of Y see A_alpha u B_alpha.

**Where the attempt stops.**
* *Counterexample side.* The local task is **(Sel)**: a compactum N, the closure of a disjoint union of clopen T_j, obtained from a point by a good chain on each T_j and on the remainder F, such that T_j -> F in the Vietoris topology and N has no nontrivial convergent sequence. The Vietoris condition costs nothing at a single step: to split x_j -> t along A, given clopen U_j containing x_j with U_j -> t, use U_j for j in A and a small clopen U'_j in T_j missing x_j for the other j.
  *Exact point of failure:* finding U_j -> t when the x_j have uncountable character. One needs to bound aleph1 members of the product of the neighbourhood filters of the x_j modulo finite, and b > aleph1 does this only for filters with countable bases. Dow-Shelah avoid it by the tree structure of T-algebras; I did not carry that over. After (Sel) one still has to do it for all aleph2 sequences at once.
* *Proof side.* Keep J fixed and choose threads x_j|alpha (alpha < omega2) such that all countable families of neighbourhoods N_j of x_j|alpha keep crowded common limits along any two infinite subsets of J. At a successor each of the aleph1 cells delta allows some choice of sides e in 2^J, but the sets of allowed e decrease with delta and I cannot show that they have a common member; this is an omega1-gap problem, and MA does not fill Hausdorff gaps.
  At stages of cofinality omega the N_j may come from unboundedly many earlier stages, and the induction hypothesis does not cover such families. Letting J shrink instead gives a tower of length omega2 = c = t, which need not have a pseudointersection.
* PFA gives nothing more here than MA(aleph1) that I could find: a pseudointersection for the final space needs aleph2 dense sets, and Corollary C shows the requirement is met by a space that exists under b = c.

**2.1 Three more rows with not I (PROVED HERE on paper, from the library's constructions and the Lean rule SL => ~I).** property-I.md left as an unchecked lead that the iterations could be lengthened to omega3. The right length is the ordinal omega3. omega2. Over GCH take a finite-support iteration of that length of ccc posets of size aleph1, treating in each block of length omega3 all posets (of the class wanted) in the model at the start of the block, and adding a Cohen real at each stage.
Then c = 2^{aleph1} = aleph3. A poset of size aleph1 with aleph1 dense sets appears before the end, since the cofinality is omega2. The Cohen reals added along a cofinal set of type omega2 form a nonmeagre set, so s <= non(M) <= aleph2 < c. Hence **not I**.
* Class "sigma-centred", ground model with a Souslin tree: t = aleph2, the tree survives, MA(aleph1) fails. This is the row *t > aleph1 with a Souslin tree* (21 below).
* Class "keeps a given f filling" (the mixed iteration; `notes/forcing/universe-combinations.md`; its limit step has no bound on the length in the note; the Lean lemma `fillsRel_limit` is stated only for stages up to omega2, but its Delta-system proof does not appear to use the length): t > aleph1, no Souslin tree, no MA(aleph1) (row 22).
* Class "P x S is ccc" for a coherent Souslin tree S, then force with S. S adds no reals, so s <= aleph2 < c stays. This is cell 1, plain, without Souslin trees (row 20).
The details, and what is in Lean, are in property-I-5.md, section 1.1.

**2.2 A way past the gaps at one kind of point (PROVED HERE), and where it stops.** Look at (Sel) with finite T_j. A splitting step at t needs sets U_j inside T_j, for *almost all* j, converging to t, with |U_j| -> infinity (otherwise F gets a G_delta point and Theorem 3 (ii) gives a convergent sequence).
**Lemma 4 (MA(aleph1) for sigma-linked posets).** Let 2^{-j}|T_j| -> infinity and let R_xi (xi < omega1) be subsets of the union of the T_j with |R_xi cap T_j| <= 2^{-j}|T_j| for almost all j. Then there are U_j inside T_j with |U_j| -> infinity and |U_j| <= 2^{-j}|T_j| for all j, whose union is almost disjoint from every R_xi.
*Proof.* Conditions (s,n,a): s = (U_j: j < n), a finite subset of omega1, |a| <= 2^{n-3}, and the bound for R_xi, xi in a, holds from n on. Extensions choose the new U_j (as large as the bound allows, up to a fixed slow function) outside the R_xi, xi in a. Two conditions with the same s, n and |a| are compatible: 2|a| sets remove at most a quarter of each T_j, j >= n; take a common extension to a larger n. So the poset is sigma-linked. Increasing n first makes any xi addable. QED
So a point t that is reached by *removing* small sets has the needed U_j at every stage < omega2, and no Hausdorff gap arises there. The complementary case is a point reached by *entering* the sets U omega1 times: its neighbourhoods are a decreasing tower of type omega1 of sets (T^xi_j)_j modulo finite. Countable towers are handled by diagonalisation.
In a fixed model a lower bound that is nonempty for almost all j need not exist: finite intersections of the T^xi_j can be empty at different j for different pairs, and a Hausdorff gap can be coded this way. In a forcing construction the designer can avoid this:
**Lemma 5 (PROVED HERE; a direct forcing).** Let P_alpha be a finite-support iteration of ccc posets, (alpha_eta: eta < omega1) increasing, continuous and cofinal in alpha, and T_j finite sets. Suppose that for each eta < omega1 the iterand at alpha_eta is the countable poset C_eta of pairs (s,a), where
s = (s_j: j < n), each s_j is a nonempty subset of T_j, a is a finite subset of eta, and the sets W^xi_j (xi in a) have nonempty intersection for each j >= n; extensions choose the new s_j inside the intersection for a. W^eta = (W^eta_j)_j is the generic sequence. Then in V[G_alpha] the poset Q of pairs (s,F), F a finite subset of omega1, defined in the same way, is ccc. It adds nonempty U_j such that for each eta, U_j is inside W^eta_j for almost all j.
*Proof.* By induction, xi < eta gives W^eta_j inside W^xi_j for almost all j (lengthen s until the finitely many earlier sets are nested, then add xi to a). So by lengthening s, conditions of Q are strengthened to (s,F) with W^{max F}_j inside W^xi_j for xi in F, j >= |s|. Two of these with the same s and maxima xi, eta are compatible if W^xi_j meets W^eta_j for all j >= |s|.
If Q is not ccc there are m and an uncountable set Gamma such that any xi < eta in Gamma *conflict*: W^xi_j and W^eta_j are disjoint for some j >= m. For club many delta, Gamma cap delta is in V[G_{alpha_delta}] and Gamma cap delta is unbounded in delta. For such delta let eta = eta(delta) = min(Gamma minus delta).
Some r in G forces over V[G_{alpha_delta}] that eta conflicts with every member of Gamma cap delta. This is a statement about the model of stage alpha_eta + 1, so we may replace r by its restriction to alpha_eta + 1, in the quotient over V[G_{alpha_delta}]. Working downwards from the largest coordinate, strengthen r inside G until there is a finite set D in [delta,eta] containing eta such that r decides its coordinate (s^zeta,a^zeta) at each C_zeta in its support from delta on, these zeta form D, and each a^zeta is inside D u delta. (Each new coordinate is smaller than the one that calls for it, so this stops.)
Let c be the union of the sets a^zeta cap delta. For a large n put w^zeta = W^zeta|n and a*^zeta = c u (D cap zeta). If n is large, (w^zeta,a*^zeta) is in the generic filter of C_zeta for all zeta in D, and the sets W^xi_j (xi in c) are nested for j >= n. (A pair (W^zeta|n,a) is in the generic filter iff W^zeta_j lies in the intersection for a for all j >= n: such a pair is compatible with every member of the filter.)
Replace the coordinates of r at D by these: the result r* is a condition in G below r. (That each coordinate is a condition is forced by the coordinates below it, since for j >= n the sets W^zeta_j, zeta in D, are forced to decrease in zeta and to lie inside the intersection for c.)
c = c_delta is a finite subset of delta, so by Fodor c, n, m, |D| and the sequence of the w^zeta are the same for all delta in a stationary set. Take delta1 < delta2 in it with xi = eta(delta1) < delta2, and let eta = eta(delta2). Then W^xi|n = w^eta, and for j >= n W^xi_j lies inside the intersection for c.
Hence xi may be added to all the sets a*^zeta in r*_{delta2}, and the result is still a condition. It forces W^eta_j inside W^xi_j for j >= n and W^eta_j = W^xi_j for j < n. So it forces that xi and eta do not conflict, although r forces that they do. Contradiction. QED
**Lemma 6 (PROVED HERE by the same argument; all branches of one stage, any length below omega2).** Let P_alpha be a finite-support ccc iteration, cf(alpha) = omega1. Let E_t (t in I) be cofinal subsets of alpha with pairwise bounded intersections, all in V[G_alpha]. Suppose that at each cell coordinate zeta there is a set E^zeta in V[G_zeta] such that W^zeta is added by the poset of pairs (s,a), a a finite subset of E^zeta, as in Lemma 5; that zeta in E_t implies E^zeta = E_t cap zeta; and that zeta' in E^zeta implies E^{zeta'} = E^zeta cap zeta'. Then the finite-support product of the posets Q_t (t in I) is ccc.
*Proof, changes only.* By the Delta-system lemma I may be taken finite. Fix in each E_t a cofinal sequence of type omega1; lengthening s, all maxima may be taken from it. Then each coordinate of an uncountable family of conditions is constant (no conflict there) or unbounded in alpha after thinning out. *For club many delta, E_t cap alpha_delta is in V[G_{alpha_delta}].* Let e^t_i (i < omega1) be the chosen cofinal sequence in E_t. E_t cap e^t_i = E^{e^t_i} has a P_{e^t_i}-name in the ground model. By the ccc the function i -> (this name) has only countably many possible values at each i, so for club many delta its restriction to delta is in V[G_{alpha_delta}].
Take such a delta above the bounds of the intersections E_t cap E_t', and strengthen r at the start so that, for the maximum eta_t of the condition at t, it forces E^{eta_t} cap alpha_delta to be this set. Let D_t be the closure of {eta_t} under zeta -> a^zeta from alpha_delta on. By the coherence of the sets E^zeta, r forces D_t cap zeta and E_t cap alpha_delta to be inside E^zeta for zeta in D_t. The D_t are disjoint; the other cell coordinates of r are not changed.
c^t_delta is now a finite subset of the possibly uncountable set E_t cap alpha_delta. Add to it a member e of the cofinal sequence above all its members, and enlarge n so that W^e_j is inside the intersection for c^t_delta when j >= n. Fodor is applied to e only. For delta1 < delta2, W^{xi_t}_j is inside W^e_j, which is inside the intersection for c^t_{delta2}, j >= n. So xi_t can be added for every t at once. QED
Posets for towers of countable cofinality are sigma-centred. So an iteration of length omega2 can add cells along *all* branches that exist at the respective stage, together with all posets needed for MA(aleph1): Lemmas 5 and 6 put no condition except ccc on the other iterands.
**Branches that appear later.** Q_t must be used at stage alpha: a later ccc poset may add an uncountable set of pairwise conflicting cells. So a tower that appears only after stage alpha would be a problem. If all other iterands have property K, there is none:
**Lemma 7 (PROVED HERE).** Let an iteration of length omega2 as in Lemma 6 consist of cell posets (used at a point that exists at that stage), of the full products of the Q_t (at each alpha with cf(alpha) = omega1, over all points t of stage alpha whose set E_t of resolved stages is cofinal in alpha), and of posets with property K. Then every point of stage alpha with E_t cofinal in alpha that lies in a later model already lies in V[G_alpha].
*Proof.* (i) *The square of each tail P_{alpha,beta} is ccc over V[G_alpha].* Take two mutually generic copies and induct on beta. A poset Q with property K keeps it in the extension by a ccc poset R: if r_i decides the i-th member of an uncountable family in Q as q_i, uncountably many q_i are pairwise compatible, and some condition forces uncountably many of the corresponding r_i into the filter. So iterands with property K from the two copies have a product with property K over the model generated by both copies.
*Cell posets* are sigma-centred. This is clear if the tower below zeta has countable cofinality. If it has cofinality omega1 with supremum alpha' < zeta, then by the lemma for alpha' the point was present at stage alpha', so Q_t was used there and gave nonempty U_j inside W^eta_j for almost all j, for each eta of the tower. The conditions (s,F) with U_j inside W^xi_j for all xi in F and j >= |s| are dense, and those with one s are centred. If alpha' = zeta, order the stage so that the product of the Q_t comes first. For products of Q_t from both copies, use the proof of Lemma 6 in the product iteration: towers of the two copies have disjoint sets of coordinates from alpha on.
Lemma 6 is also needed for one tower taken twice (Q_t x Q_t). There D contains both maxima, xi < xi' say, of the pair for delta1, and W^{xi'}_j is inside W^xi_j for j >= n; so adding xi' suffices.
(ii) *If P x P is ccc, P adds no new cofinal branch to a tree of height omega1.* Let b be a name for one. For eta < omega1 choose x_eta and conditions q^0_eta, q^1_eta that force b|eta = x_eta and decide b|gamma_eta in two different ways, eta < gamma_eta. Thin out so that gamma_eta < eta' for eta < eta'. Some pairs (q^0_eta,q^1_eta), (q^0_eta',q^1_eta') are compatible, and then both values of b|gamma_eta equal x_eta'|gamma_eta. Contradiction.
(iii) Let t be a point as in the lemma. For zeta in E_t the point t|zeta was resolved at stage zeta, so it lies in V[G_zeta]. So t is a cofinal branch, all of whose initial segments are in V[G_alpha], of a tree in V[G_alpha] of height alpha, cf(alpha) = omega1. By (i) and (ii) t is in V[G_alpha]. QED
**Lemma 8 (PROVED HERE; generic cells split all selectors at once).** Let the conditions of the cell posets and of the Q_t also carry a number k, with |s_j| >= k for all new j, and require that the intersection for a has more than k members for all j >= |s|. If the sets of the tower at t have sizes tending to infinity, then so has the new cell U, and Lemmas 5-7 remain true.
If moreover x_j in T_j (j in J', J' infinite) is any sequence in the current model that converges to t, then {j in J': x_j in U_j} and {j in J': x_j not in U_j} are both infinite.
*Proof.* In Lemma 5 let zeta_1 < ... < zeta_l be the members of D and K the largest of the finitely many numbers k in r, and give the coordinate of r* at zeta_i the number K + l + 1 - i. (One number for all of D would not do: the intersection at zeta_i, i > 1, is W^{zeta_{i-1}}_j, which must have more members than the number at zeta_i.) Take n so large that for j >= n W^zeta_j (zeta in D) has more than K + l + 1 members and the intersection for c more than K + l. Then r* is a condition.
Make K and l constant in the Fodor step. For delta2 the intersection at zeta_1 with xi added is W^xi_j, with more than K + l members, so xi can be added as before. *Conflict* now means |W^xi_j cap W^eta_j| <= k for some j >= m. For j < n the two cells are equal and have more than k members, as this is part of the conditions of Q; for j >= n one is inside the other, and r still forces it to have more than k members. For the second part: given (s,a,k), where we may take k >= 1, x_j lies in the intersection for a for almost all j in J'. That intersection has more than k members, so at such a j the new s_j may be chosen with x_j or without it. QED
So the cell need not be told which sequence to split; prescribing the set A in advance is what would spoil the chain condition.
*What this gives.* Hausdorff gaps are not an absolute obstruction. In a finite-support iteration of length omega2 over GCH with all property K posets of size aleph1 (so t > aleph1, c = aleph2, and a ground-model Souslin tree survives property K posets), towers of type omega1 along entered cells stay fillable by ccc posets, and each new cell splits every selector converging to its point.
*Where this stops (exact).* (1) For full MA(aleph1) the other iterands are only ccc, and (i) of Lemma 7 fails. (2) A point may be left through the *complement* of a cell. If this happens at almost all steps of a branch, Lemma 4 applies instead, and it needs sizes that shrink by a factor 2^{-j} each time; I have not found size functions for which both kinds of step can alternate omega2 times.
(3) These cells converge to t, so they do not split a sequence of points of F itself. For F to have no convergent sequence one needs cells that contain neighbourhoods of infinitely many points of F; this is where Dow-Shelah use the tree structure under b = c. (4) The local solution must be run over the limits of aleph2 sequences in one chain over Y, with infinite T_j in the end.
I did none of (1)-(4). This is the most promising route I see to a *consistency* proof of not I with t > aleph1 and s = c = aleph2; it decides nothing under PFA.

The second interval includes writing this file, one short literature check, and a look at the Lean source of the mixed iteration.

## 3. Literature

| Source | What it states | Read? |
|---|---|---|
| Pearl (ed.), *Problems from Topology Proceedings* (2003, arXiv math/0312456), Contributed Problems C52 | The question I itself, attributed to B. Shapirovskii. **No note or solution is printed**, in contrast to C51 and C53-C57 | read |
| same volume, B3 (Yu. M. Smirnov) | Does every compact space contain a copy of N* or a point of countable pi-character? | read |
| same volume, Nyikos, *Dichotomies in compact spaces and T5 spaces*, Problem 3 | Is there an infinite compact T2 space that does not map onto [0,1]^{omega1} and has only trivial convergent sequences? (complementary to I) | read (problem list) |
| Hart, *Efimov's problem* (Open Problems in Topology II, 2007, 171-177) | Question 1: does MA + not CH, or PFA, imply that a compactum without convergent sequences contains beta N? Question 2: ... or at least maps onto the omega1-cube? Question 3 (from Dow): is it consistent, or a consequence of PFA, that every limit of *simple* extensions has a convergent sequence? | read, chapter except references |
| Dow, *Efimov spaces and the splitting number* (2005) | source of that question; Koppelberg's theorem for simple extensions | first two pages read |
| Dow-Shelah, *An Efimov space from Martin's Axiom* (2013) | b = c gives an Efimov space from a minimally generated algebra. After Theorem 3.3: its Stone space does not map onto 2^{omega1} | introduction and that remark read |
| Hart-van Mill, *Problems on beta N* (arXiv 2205.11204), Problem 41 | Is it consistent that every compact space contains a convergent sequence or beta N? Stated as open there; reports that Dow-Shelah answers Hart's Question 1. pi-character is not mentioned in this connection | Problem 41 and comments read |
| Dow, *An Efimov space with character less than s* (arXiv 2012.02758); Brian-Dow, *Small cardinals and small Efimov spaces* (1901.06055) | a text search found no statement about maps onto 2^{omega1} or pi-character | introduction of the first; text search of both |
| Moore, *A solution to the L space problem and related ZFC constructions* (math/0501524) | Theorem 1.10, used for Split_omega | statements read, not the proof of Lemma 4.1 |

* *KH-like principles.* The nearest published relative that I found is Hart's Question 3 (Dow's question). Dow-Shelah's minimally generated space appears to answer it negatively under b = c, in particular under PFA; this is my inference, which I did not see stated. It concerns simple extensions over a base that does not map onto 2^{omega1}, so it does not touch (KH*). I found no statement of (KH), (KH*) or (Sel).
* *Status of I with s = c > aleph1.* Eight web searches (not all aimed at this question) found no answer and no discussion since 2003. That is a small search. It supports "we found no answer", not "open".
* Dow-Shelah also answers Nyikos's Problem 3 under b = c. So the two halves of Efimov's problem separate there: the half "without a map onto the omega1-cube" is refuted under b = c, and the half "with a map onto it" is I.

## 4. The attempts and their points of failure

* **Counterexample side.** Four different approaches: MA fragments and single posets (4.1, 4.8, 4.11); diamond on S^2_0 with G_delta cells (4.2, 4.3, C3, C13, C4); point resolutions (C5-C7, C14-C17); converging clopen sets (C9). *Points of failure:* exact for C1, C4, C8, C9, C11 and C3/C13.
  For C5, C10 and C14-C17 the stated point of failure (continuity of shifted paths) is **not** the real one: by Theorem 2 the shifts can be chosen afresh at every stage. For C6 the stated point of failure, (KH), is a false statement under p > aleph1.
* Cells 2, 2B, 3 and 4 have no real attempt in this file beyond C12 (cell 3). For cells 2, 2B and 4 there is only a reduction, and its suggested model has s = aleph1.
* **Proof side.** P1-P5 and P10 are different in kind and have correct points of failure (P2: the unsplit J is outside M; P5: the Dow-Shelah space under PFA). P6-P9 and P11-P13 are one approach, inside the special class of chains over X_Gamma, and most of it analyses a question that Theorem 2 makes irrelevant.
  PFA proper was hardly tried (P5, last part of P11). No attempt starts from a proper poset.
* So for rows with t > aleph1 both sides have real attempts. For cells 2, 2B, 4 the standard of a concerted effort is **not met**, and for cell 3 it is met on the counterexample side only in part.

## 5. The question in its sharpest form

> **Is it consistent with not CH that every infinite compact Hausdorff space contains beta N, a point of countable pi-character, or a nontrivial convergent sequence? That is: is I equivalent to CH?**

What is known: CH => I. If not CH and (s < c and s < aleph_omega), then not I. So for c < aleph_omega the open hypothesis is exactly s = c > aleph1. There not I is consistent (Theorem A: t = aleph1, b = s = cov(M) = c = aleph2), and no model of I + not CH is known here.
*Equivalent form (Shapirovskii, and the cube characterisation of beta N):* must a compactum without nontrivial convergent sequences that maps onto [0,1]^{omega1} map onto [0,1]^c?
*Smallest test case:* **MA(aleph1) + c = aleph2 (or PFA): is there a separable compactum K with an irreducible map onto 2^{omega1}, without nontrivial convergent sequences, of weight c, and without a map onto [0,1]^c?** By P.1 (with r. 4.1 of property-I-2.md) this is exactly not I, up to the passage to zero-dimensional spaces, which is a restriction only for proofs of I.

**Rows governed.** `python -m topology_by_example.universes undecided` prints only totals: for I, 68 forced, 0 both, 4 one value, 29 neither. The code behind it (level paper) gives these 33 rows, all with not CH, D false (s > aleph1), Me, M true and Pa false. "Q" is an uncountable Q-set, "plain" is 2^{aleph1} = c without one, "power" is 2^{aleph1} > c. T/S: with/without Souslin trees.

| Cell | Hu (b > aleph1) | R (cov(M) > aleph1) | Z (Borel conj.) | C (t > aleph1) | Rows | Status of I |
|---|:-:|:-:|:-:|:-:|---|---|
| 1 | T | T | F | T | Q,S,MA(aleph1) | not I seen (Model 10) |
| 1 | T | T | F | T | Q,T; Q,S without MA(aleph1) | **not I by 2.1** (second reading: property-I-5.md 1.1) |
| 1 | T | T | F | F | Q,T; plain,T; power,T | not I seen (Theorems A, A_Q) |
| 1 | T | T | F | F | plain,S | **not I by 2.1** (second reading: property-I-5.md 1.1) |
| 1 | T | T | F | F | Q,S; power,S | neither |
| 2 | T | F | F | F | Q, plain, power, each T and S (6) | neither; no model of the row is given either (blank in the table of universe-combinations.md) |
| 2B | T | F | T | F | the same 6 | neither |
| 3 | F | T | F | F | the same 6 | neither |
| 4 | F | F | F | F | the same 6 | neither |

So after 2.1 there are 26 rows without any value of I, and **no row has a model of I**. The value I itself is unknown in all 33. Models with aleph1 < s < c < aleph_omega would give not I in further rows without any work on compacta. For cells 1 and 3 that is the cheapest next step, and it should come before more work on (KH*). It cannot answer the sharp question.

## 6. What to do with the manuscript

1. Replace (KH) by (KH*), delete the claims about rows with t > aleph1 in C16, C18, and correct the model in C19.
2. Mark C5 (remark), C10, C14, C16, C17 and P6-P13 as superseded by Theorem 2.
3. Do not record any value of I from property-I-4.md. The three rows of 2.1 can be recorded once the lengthened iterations have been checked against the Lean files.
4. The question must not yet be listed as open for cells 2, 2B, 4 under the project's rule.

*This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
