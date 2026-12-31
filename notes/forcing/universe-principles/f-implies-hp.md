# Does F imply Hp?

Labels, codes, F, F+, Hp as in [normality.md](normality.md) ("N1"); UC, UF as in [normality-2.md](normality-2.md) ("N2"); "N3" is [normality-3.md](normality-3.md).
**Update.** The [proof for all Corson compacta](../topological-models/first-countable.md)
now gives F ⇒ Hp in Lean. This manuscript records the earlier partial results.

F => Hp is proved here in ZFC for several classes of compacta, and for all completely normal Corson compacta if s1 < b(omega1) (Part II, Theorem 4). Part I has the results by filtrations and those for b = aleph1, Part II describes a counterexample by compact G_delta sets around the tips, and Part III gives a normal form and three further approaches.
Within each part the numbers of sections and theorems refer to that part. The proofs of Part I were read by a second person ([normality-check-8.md](normality-check-8.md), whose repairs are included); those of Parts II and III have had no second reader.
Theorem 5 of N2 is false as stated ([normality-check-6.md](normality-check-6.md), section 7), and Theorems 4 and 5 of N2 are not used in Part I. Step 1 of the proof of N2, Theorem 1 (reduction to weight aleph1) is used.

# Part I. Filtrations, and b = aleph1

## 0. Results

Let X be an open subspace of a Corson compactum K. A *filtration of X of length n* is a sequence X = L_0 > L_1 > ... > L_n = empty of closed subsets of X; the *strata* are S_i = L_i \ L_{i+1}.

* **Theorem A (ZFC).** F implies: if X is normal and has a finite filtration with **locally metrizable** strata, then X is paracompact.
* **Theorem B (ZFC).** F implies: if K is completely normal and X has a finite filtration with **locally ccc** strata, then X is paracompact. If b > aleph1, normality of X is enough.
* **Theorem B' (ZFC).** Assume F, and let K be a completely normal Corson compactum such that, outside a finite set, K is a countable union of open sets with finite filtrations of this kind. Then K is hereditarily paracompact. This includes K scattered of height at most omega + 1.
* **Theorem C (principle LU, section 5).** F + LU implies: if X is normal and **scattered**, of any height, then X is paracompact. LU holds together with F in some models, among them the library model of cell 1, plain S, in which F+ fails.
* **Corollary (the class for which F => Hp is proved in ZFC).** Assume F. Let K be a completely normal Corson compactum with a finite filtration whose strata are locally ccc. Then K is hereditarily paracompact. This covers K scattered of finite height, K with a finite filtration into locally metrizable strata, and K which is locally ccc outside a finite set or outside a closed set of this kind.
  *Proof.* A filtration of K induces one of each open subspace. A space whose open subspaces are paracompact is hereditarily paracompact. QED
* **Corollary, for models.** Suppose F holds and Hp fails. Then some completely normal Corson compactum K has a non-paracompact open subspace X without a finite filtration with locally ccc strata. If b = aleph1, Theorem F says more. So a scattered example separating F from Hp needs b > aleph1.
* **Theorem E (b = aleph1; in particular under CH).** Assume F and b = aleph1. If X is normal and each point p of X has an open neighbourhood O with O \ {p} paracompact, then X is paracompact. So every completely normal **scattered** Corson compactum is hereditarily paracompact.
* **Theorem F (b = aleph1).** Assume F and b = aleph1. (i) If X is normal, L is closed in X, and L and X \ L are paracompact, then X is paracompact. So finite filtrations with **paracompact strata** are enough. (ii) If Hp fails, then there is a nonempty completely normal Corson compactum in which **no nonempty open subset is hereditarily paracompact**. So no nonempty open subset of it is ccc or scattered.
* **Proposition 7 (ZFC)** says how a counterexample must look near its tips: each countable part of the neighbourhoods can be removed, and the tips are still not separated in what remains.

The tool is a lemma (section 2) by which the approximating points y(e,m) can be moved into smaller and smaller closed sets. It uses normality for closed sets which are not subsets of D.

## 1. Setting

Suppose X is as above and not paracompact. X is locally compact and metalindelof, so by Gruenhage-Koszmider, Main Result (a) (PUBLISHED; statement read) some closed discrete D = {d_a : a < omega1} in X is not separated. By N2, Theorem 1, Step 1, we may assume that K is contained in the Sigma-product of [0,1]^omega1, so w(K) <= aleph1.
*Filtrations survive this step.* There K is replaced by K_N = {x in K : supp x contained in N}, N an elementary submodel of size aleph1 with omega1 contained in N, and K_N is a retract of K by r_N(x) = x|N. We take the filtration in N. Closed subspaces of locally metrizable or scattered spaces are of the same kind. For locally ccc strata let x be in S_i n K_N. Take a compact C in N, C = {o >= t} with o continuous on K and in N, contained in X, with x in {o > t}.
As in (1.3) below there is a box b in N around x whose closure misses the compact set C n L_{i+1}. So cl b n C n L_i is a compact subset of S_i, it is covered by finitely many open ccc subsets of S_i, and U = b n {o > t} n L_i is ccc. The retraction r_N maps U onto U n K_N, which is therefore a ccc neighbourhood of x in S_i n K_N.

*Notation (as in N2).* For a < omega1 let o_a : K -> [0,1] be continuous, o_a(d_a) > 0, O_a = {o_a > 0} with closure in X and O_a n D = {d_a}. C(a,n) = {o_a >= 1/(n+1)}, V_e = union of O_a, a < e. Let F0 = K \ X.
Let (M_e) be a continuous elementary chain of countable submodels containing all this; we only consider e with M_e n omega1 = e. "Almost all e" means: all e in a club. K_e = cl(K n M_e) = {x in K : supp x contained in e}, r_e : K -> K_e, r_e(x) = x|e (0 elsewhere). A *box* is a finite set of conditions x(xi) in I, I a rational interval open in [0,1]; it is in M_e iff its coordinates are below e.

(1.1) If Q in M_e is a compact subset of K, then r_e[Q] = Q n K_e. *Proof.* For x in Q, finitely many coordinates below e and an error, elementarity gives a point of Q n M_e close to x there; its support is contained in e. So r_e(x) is in cl(Q n M_e). QED
In particular r_e maps C(a,n) n L into itself for a < e and L in M_e closed in X.
(1.2) If b is a finite union of boxes with coordinates below e, then x in b iff r_e(x) in b, and the same for cl b.
(1.3) If Q in M_e is compact and z in K_e \ Q, then there is a box b in M_e with z in b and cl b n Q empty. *Proof.* Otherwise, by compactness, some q in Q has q|e = z|e, so r_e(q) = z is in Q by (1.1). QED

**Heavy sets.** For L closed in X let S(L) = {e : d_b in cl(V_e n L) for some b >= e}. L is *heavy* if S(L) is stationary. By the stationary reduction (N1, section 2) X is heavy. The empty set is not heavy. The notion refers to the fixed sets O_a.

**Lemma 1.** If L is not heavy, there are open G_a containing d_a such that, with Z = L u D, the family (G_a n Z) is discrete in X and its members are pairwise disjoint.
*Proof.* Let C be a club containing 0 which misses S(L). For successive members c < c' of C and b in [c,c') we have d_b not in cl(V_c n L). By normality the countable closed discrete set {d_b : c <= b < c'} is separated. So there are open G'_b containing d_b, contained in O_b, disjoint from V_c n L, and pairwise disjoint for b in the same block. If b < b* are in different blocks, then G'_b is contained in V_c for the block [c,c') of b*, so G'_b n G'_{b*} n L is empty. In D the set G'_b contains d_b only. So the sets G'_b n Z are pairwise disjoint.
By normality let U be open, D contained in U, with cl U disjoint from the closed set Z \ union of the G'_b. Put G_b = G'_b n U. A point of Z in some G'_b has a neighbourhood meeting only G_b n Z, and a point of Z in no G'_b is not in cl U. As Z is closed in X the family is discrete in X. QED

## 2. The displacement lemma (ZFC)

**Lemma 2.** Let L' be closed in X. Suppose that for stationarily many e there are b(e) >= e and points y(e,m) in V_e (m < omega) which converge to d_{b(e)}, with **r_e(y(e,m)) in L'** for all m. Then L' is heavy.
*Proof.* Suppose not. Let E be the stationary set. Shrinking it by a club we may assume that b(.) is injective on E. Take G_a, Z = L' u D from Lemma 1. Choose a(e,m) < e and n(e,m) with y(e,m) in C(a(e,m),n(e,m)).
*Step 1.* Let W0 be open, D contained in W0, cl_X W0 disjoint from Z \ union of the G_a. For each (a,n) the compact sets cl W0 n C(a,n) and C(a,n) n Z \ union of the G_h are disjoint. So there is a finite union B0(a,n) of boxes containing the first, whose closure misses the second. The compact set cl B0(a,n) n C(a,n) n Z is covered by the G_h, h in a finite set H(a,n).
For almost all e in E the coordinates of B0(a,n) and the elements of H(a,n) are below e for all a < e. Fix such an e. For almost all m, y(e,m) is in W0, hence in B0(a,n) for (a,n) = (a(e,m),n(e,m)). By (1.1) and (1.2) y'(e,m) = r_e(y(e,m)) is in B0(a,n) n C(a,n) n L'. So it is in G_h for a unique h = h(e,m), and **h(e,m) < e**.
*Step 2.* Define A contained in omega1 by recursion, for the remaining e in E: b(e) is in A iff it is not true that h(e,m) is in A for almost all m. This is possible as h(e,m) < e <= b(e), and b is injective; let the other ordinals be outside A.
*Step 3.* The sets P = union of cl(G_a n Z), a in A, and P' = union of cl(G_a n Z), a not in A, are closed in X and disjoint, since the family is discrete. They contain {d_a : a in A} and {d_a : a not in A}. Let W, W' be open, containing P, P', with disjoint closures in X. For each (a,n) choose a finite union B(a,n) of boxes with cl W n C(a,n) contained in B(a,n) and cl B(a,n) n cl W' n C(a,n) empty.
Take e in E such that the coordinates of all B(a,n), a < e, are below e. For almost all m: y(e,m) is in B(a,n) if b(e) is in A, and outside if not, where (a,n) = (a(e,m),n(e,m)). By (1.2) the same holds for y'(e,m). But y'(e,m) is in G_{h(e,m)} n Z n C(a,n), so it is in B(a,n) if h(e,m) is in A, and outside if not. Hence: if b(e) is in A, then h(e,m) is in A for almost all m; if b(e) is not in A, then h(e,m) is not in A for almost all m. Both contradict the definition of A. QED

*Remark.* This is a theorem about all failures of paracompactness, with no hypothesis on the universe. It says that in passing from y(e,m) to its trace below e one never reaches a closed set in which D is separated.
*Example (direct argument, same reason).* Let each level x < omega1 be a Cantor set R_x together with isolated points (t,1) for aleph1 many t in R_x, topologised as in the Alexandroff duplicate, and let tip e be the limit of points (t(e,m),1) at levels h_e(m), t(e,m) different for different e. The tips have pairwise disjoint neighbourhoods. But D and the union of the R_x are disjoint closed sets.
If W contains D and cl W misses all R_x, then W has finitely many points in each level, while by Fodor uncountably many tips have a point of W in one level. So the space is never normal when the tips are indexed by a stationary set. UC and UF, which speak only of subsets of D, do not see this.

**Lemma 3 (ZFC).** (i) For almost all e: r_e(d_b) is not in X, for every b >= e.
(ii) If F holds, then for almost all e, d_b is not in K_e, for every b >= e.
*Proof.* (i) F0 = K \ X is compact, and in M_e. If z = r_e(d_b) is in X, then by (1.3) there is a box in M_e around z whose closure misses F0. If this happens for stationarily many e, one box serves for uncountably many e, and it contains the corresponding d_{b(e)} by (1.2). So the compact set cl b n K, a subset of X, contains infinitely many points of D (b(e) >= e takes uncountably many values), a contradiction.
(ii) Let {q_i : i < omega1} be the union of the sets K n M_e. For almost all e, K n M_e = {q_i : i < e}. Suppose that for stationarily many e there is b(e) >= e with d_{b(e)} in K_e. Corson compacta are Frechet-Urysohn, so there are i(e,m) < e with q_{i(e,m)} converging to d_{b(e)}. Shrink the set of e so that b is injective. Put N(e,k) = {q_{i(e,m)} : m >= k}.
This is an omega-system: the N(e,k) for different tips have disjoint members since K is Hausdorff. It is normalised, since X is normal and all subsets of D are closed. If p separated it, then e -> i(e,p(e)) would be regressive, so constant on a stationary set by Fodor, and two of the sets N(e,p(e)) would meet. So F fails, by N1, section 2. QED

## 3. Proof of Theorem A

Suppose F holds and X is not paracompact. Use the setting of section 1, with the filtration in all M_e. Let r be the largest index such that L_r is heavy. For stationarily many e there is b(e) >= e with d_{b(e)} in cl(V_e n L_r) and not in cl(V_e n L_{r+1}); by the Frechet-Urysohn property choose y(e,m) in V_e n L_r converging to d_{b(e)}, all in S_r. Let y'(e,m) = r_e(y(e,m)), a point of L_r by (1.1).
*Case 1:* for stationarily many e infinitely many y'(e,m) are in L_{r+1}. Then L_{r+1} is heavy by Lemma 2, a contradiction.
*Case 2:* for stationarily many e almost all y'(e,m) are in S_r. Let y(e,m) be in C = C(a,n), a < e. By (1.3) there is a box b in M_e with y'(e,m) in b and cl b disjoint from C n L_{r+1}. Then Q = cl b n C n L_r is a compact subset of S_r, so it is metrizable, being compact and locally metrizable. It has a countable dense set, so the supports of its points lie in one countable set of coordinates. As Q is in M_e, this set is contained in e.
So Q is contained in K_e. By (1.2) y(e,m) is in Q. Hence y(e,m) is in K_e for almost all m, and d_{b(e)} is in K_e. This contradicts Lemma 3 (ii). QED

## 4. Proof of Theorem B

**Lemma 4 (convergent open sets; ZFC).** Let K be a compact space, d in K, K \ {d} normal, and let y_m in K \ {d} converge to d. Then there are open T_m containing y_m such that every neighbourhood of d contains T_m for almost all m.
*Proof.* We may assume that the y_m are different; otherwise use one set for equal points, each value being taken finitely often. {y_m : m < omega} is closed and discrete in the normal space K \ {d}. A countable closed discrete set in a normal space has a discrete open expansion: so there are open T_m containing y_m which form a discrete family in K \ {d}. If W is an open neighbourhood of d, then K \ W is a compact subset of K \ {d}, so it meets only finitely many T_m. QED

This is where complete normality of K is used, and not only normality of X. It replaces the choice of a function dominating aleph1 functions, at which the Fin x Fin systems of N2 and N3 stop.

*Proof of Theorem B.* Assume F, let K be completely normal, and suppose that X is not paracompact. In section 1 K is replaced by a closed subspace, which is completely normal. Let r be the largest index such that L_r is heavy. As in section 3 choose for stationarily many e some b(e) >= e and y(e,m) in V_e n S_r converging to d_{b(e)}. By Lemma 2, as in Case 1 of section 3, we may assume that almost all y'(e,m) = r_e(y(e,m)) are in S_r.
*Ccc pieces.* Let y(e,m) be in C(a,n), a < e. By (1.3) there is a box b(e,m) in M_e with y'(e,m) in b(e,m) and cl b(e,m) disjoint from C(a,n+1) n L_{r+1}. Let Q(e,m) = b(e,m) n {o_a > 1/(n+2)} n L_r, an open subset of L_r. By (1.2) it contains y(e,m). Its closure is contained in cl b(e,m) n C(a,n+1) n L_r, a compact subset of S_r, so it is covered by finitely many ccc open subsets of S_r. Hence Q(e,m) is ccc. It is given by a code below e.
*The system.* K \ {d_{b(e)}} is normal. Take T_m from Lemma 4 for the sequence (y(e,m))_m and put T(e,m) = T_m n Q(e,m), a nonempty open subset of Q(e,m). Every neighbourhood of d_{b(e)} contains T(e,m) for almost all m. We may assume that b(.) is injective on the set E of these e. Let N(e,k) = union of the T(e,m), m >= k, for e in E.
For different tips some of these sets are disjoint. The system is normalised: given A contained in E, separate {d_{b(e)} : e in A} from {d_{b(e)} : e in E \ A} by open subsets of X. By F and N1, section 2, it is separated by some p : E -> omega. By Fodor there is a stationary E' contained in E on which p(e) = m and Q(e,m) = Q are constant. The sets T(e,m), e in E', are nonempty, open in Q and pairwise disjoint. This contradicts the ccc of Q.
*If only X is normal and b > aleph1.* The points of countable character are dense in every locally compact subspace of a Corson compactum (standard; for instance, if a compact set in a Sigma-product had no G_delta point, one could choose closed G_delta sets Z_i, i < omega1, decreasing, and new coordinates at which the points of Z_{i+1} have one constant value v_i > 0, and a point of the intersection would have uncountable support). So choose the y(e,m) of countable character in L_r at the beginning, before Lemma 2 is used, since the traces of new points could lie in L_{r+1}. This is possible: V_e n S_r is open in L_r, so the points at which L_r has countable character are dense in it, and K is Frechet-Urysohn. Take decreasing bases (u_j(e,m))_j of open subsets of L_r contained in Q(e,m). d_{b(e)} has a neighbourhood base of size at most aleph1.
For each member W of it let j_W(m) be the least j with u_j(e,m) contained in W, for almost all m. One function j_e dominates all j_W, and T(e,m) = u_{j_e(m)}(e,m) has the required property. The rest of the proof is the same. QED

**Proposition 7 (ZFC).** Assume F, let K be completely normal of weight at most aleph1, and let X, D, (O_a), (M_e) be as in section 1, D not separated. Let delta : omega1 -> omega1 take values in {M_e n omega1}, with delta(b) >= b and supp d_b contained in delta(b). Then there are neighbourhoods O'_b of d_b and a closed subset L of X which contains D, is heavy, and satisfies **L n K_{delta(b)} n O'_b = {d_b} for all b < omega1**.
*Proof.* *Open sets.* Let P_b = K_{delta(b)} n {o_b >= t_b}, where 0 < t_b < o_b(d_b). It is compact and metrizable. Let rho be a metric on it, bounded by 1, and P_{b,m} the set of x in P_b with 2^-(m+1) <= rho(x,d_b) <= 2^-m. The P_{b,m} with m even form a discrete family of closed sets in the normal space K \ {d_b}, and so do those with m odd. A countable discrete family of closed sets in a normal space has a discrete open expansion.
So there are open T_{b,m} containing P_{b,m}, contained in O_b, such that each neighbourhood of d_b contains T_{b,m} for almost all m, by the argument of Lemma 4. By compactness we may take T_{b,m} to be the trace on O_b of a finite union of boxes, not containing d_b. The sets N(b,k) = union of the T_{b,m}, m >= k, form an omega-system which is normalised, as X is normal. By F there is p such that the sets V'_b = N(b,p(b)) are pairwise disjoint. V'_b is determined by countably many coordinates, and it contains no point of D.
Let O'_b be the trace on O_b of a box around d_b, so small that O'_b n K_{delta(b)} is contained in V'_b u {d_b}. Let L = X \ union of the V'_b. It is closed in X, contains D, and has the property displayed.
*L is heavy.* The stationary reduction for the neighbourhoods O'_a gives for stationarily many e some b = b(e) >= e and y(e,m) in the union of the O'_a, a < e, converging to d_b. For almost all e the coordinates which determine O'_a and V'_a, a < e, are below e, and (V'_a), (O'_a) are in a countable elementary submodel M' with M' n omega1 = e and K_e = cl(K n M'). Replace y(e,m) by its image under r_{delta(b)}. It is still in the same O'_a, since e <= b <= delta(b), and the new sequence converges to r_{delta(b)}(d_b) = d_b. So we may assume that y(e,m) is in K_{delta(b)}, and hence, for almost all m, in O'_b n K_{delta(b)}, and in V'_b, as O'_a does not contain d_b.
Let z = r_e(y(e,m)). It is in X by (1.1). Suppose that z is in V'_c. A basic part of V'_c containing z meets K_e, so it contains a point of K n M'. Since the V'_a are pairwise disjoint, c is definable in M' from this point, so c < e. Then V'_c is determined by coordinates below e, so y(e,m) is in V'_c, by (1.2). But y(e,m) is in V'_b and c < e <= b, a contradiction. So z is in L. The y(e,m) are in V_e, as O'_a is contained in O_a. By Lemma 2 L is heavy. QED

The same proof works inside a heavy closed set L0 in place of X, if the chain (M_e) and the function delta are chosen after L0. So one can repeat the step finitely often, with larger and larger delta.

**Lemma 8 (ZFC).** Let X be a normal open subspace of a Corson compactum and X the union of open subspaces U_n (n < omega) which are paracompact. Then X is paracompact.
*Proof.* By Gruenhage-Koszmider (a) it is enough to separate a closed discrete D in X of size aleph1. Let D_n be the set of points of D which are in U_n and in no U_i, i < n. The D_n form a discrete family of closed sets, so by normality they have pairwise disjoint open neighbourhoods G_n. By normality there is an open W_n with D_n contained in W_n and cl W_n contained in U_n. cl W_n is closed in U_n, so it is paracompact, and D_n is separated in it. Intersect the separating sets with W_n n G_n. Together they separate D. QED

**Theorem B' (ZFC).** Assume F. Let K be a completely normal Corson compactum with a finite subset P such that K \ P is a countable union of open subsets, each of which has a finite filtration with locally ccc strata. Then K is hereditarily paracompact. In particular this holds if K is scattered of height at most omega + 1.
*Proof.* Let X be open in K. X \ P is paracompact by Theorem B and Lemma 8. Let D be closed discrete in X of size aleph1; we may leave out the finitely many points of P. Then D is contained in an open W with cl_X W disjoint from P n X. So D is separated in cl_X W, a closed subspace of X \ P. By Gruenhage-Koszmider (a) X is paracompact.
If K is scattered of height at most omega + 1, let P be the set of points of rank omega. It is compact and discrete, so finite. The set of points of rank at most n is open, and its strata are discrete. (If the height is finite use Theorem B.) QED

## 5. Uniformisation on a club, the principle LU, and Theorem C

N2 (Q4) concludes not F from a system which is normalised for tips in a club depending on A. This is a gap: F speaks of systems normalised at all tips. Eklof, Mekler and Shelah (*Uniformization and the diversity of Whitehead groups*, arXiv math/9204219, Theorem 16; statement and proof read) show for a stationary S: if **every** ladder system on S has uniformisation on a club for omega-colourings, then every ladder system on S has it everywhere.
Their proof applies the hypothesis to a second ladder system, built from the club. For one given system with constant colourings, which is what a failure of Hp provides, it does not apply. I use a principle instead.

**LU (ladder bounding).** For all strictly increasing cofinal h_e : omega -> e and all f_e : omega -> omega (e in Lim, the countable limit ordinals) there is psi : omega1 -> omega such that for every e: f_e(i) <= psi(h_e(i)) for almost all i.

**Lemma 5.** Assume LU. Let E contained in Lim be stationary and c_e : omega -> omega1 with c_e(m) < e (e in E). Suppose that for each A contained in E there are r : omega1 -> 2 and a club C such that for all e in E n C: r(c_e(m)) = 1 for almost all m if e is in A, and r(c_e(m)) = 0 for almost all m if not. Then F fails.
*Proof.* Fix ladders l_e, strictly increasing and cofinal in e. Let c*_e(m) = (c_e(0),...,c_e(m); l_e(0),...,l_e(m)) and N(e,k) = {c*_e(m) : m >= k}. Different ladders l_e, l_e' have different limits, so c*_e(m) = c*_e'(m) for finitely many m only. So this is an omega-system. It is not separated: c*_e(p(e)) is coded below e for almost all e, so it is constant on a stationary set by Fodor.
*It is normalised.* Let A, r, C be given, with 0 in C, and let (g_i : i < omega1) be the increasing enumeration of C. For i < omega1 let B_i = E n (g_i,g_{i+1}], a countable set. The other members of E are limit points of C; call them good.
For good e the set of i such that ran l_e meets [g_i,g_{i+1}) is infinite, of order type omega. Let f_e(i) be the largest m with l_e(m) in [g_i,g_{i+1}) for such i. The corresponding g_i, in increasing order, form a ladder on e. By LU there is psi with psi(g_i) >= f_e(i) for all but finitely many of these i, for every good e.
Define p. For e' in B_i choose p(e') > psi(g_i), larger than all m with l_e'(m) < g_i, and such that the sets N(e',p(e')), e' in B_i, are pairwise disjoint; the last is possible by enumerating B_i and letting p(e') exceed all m at which c*_e' agrees with an earlier member. For good e let p(e) be such that r(c_e(m)) is the correct value for m >= p(e), and such that p(e) > f_e(i) for the finitely many i with psi(g_i) < f_e(i).
Let e be in A and e' in E \ A, or conversely, and suppose that c*_e(m) = c*_e'(m) with m >= p(e), p(e'). If both are good, r(c_e(m)) has two values. If both are in one B_i, this contradicts the choice of p. If they are in B_i and B_j, i < j, then l_e(m) is in [g_i,g_{i+1}) and l_e'(m) is in [g_j,g_{j+1}), which are disjoint. Let e be good and e' in B_i (or conversely). Then l_e(m) = l_e'(m) is in [g_i,g_{i+1}), so m <= f_e(i). If psi(g_i) >= f_e(i) this contradicts m >= p(e') > psi(g_i), and otherwise it contradicts m >= p(e) > f_e(i).
So the system is normalised and not separated, and F fails. QED

*Proof of Theorem C.* Assume F and LU, let X be scattered, and suppose that it is not paracompact. Use the setting of section 1.
*Claim.* If Q in M_e is a compact subset of X, then Q n K_e is contained in M_e. Let x be in Q n K_e, and let rho be the Cantor-Bendixson rank in Q. For a box b in M_e containing x let t(b) be the largest rank of a point of cl b n Q; it exists by compactness, and the points of cl b n Q of this rank are finitely many, since they form a compact set which is discrete. Choose b with t(b) least. The finitely many points of rank t(b) are in M_e by elementarity. If x is none of them, then x can be separated from them by a box in M_e, contained in b, and this box has a smaller t. So x is in M_e.
*The codes.* K n M_e = {q_i : i < e} for almost all e, with q_i as in Lemma 3. For stationarily many e let b(e) >= e and y(e,m) in V_e converge to d_{b(e)}, with y(e,m) in C(a(e,m),n(e,m)). By (1.1) and the claim, applied to C(a(e,m),n(e,m)), r_e(y(e,m)) = q_{i(e,m)} with i(e,m) < e. Let c_e(m) < e be a code of (a(e,m),n(e,m),i(e,m)).
Given A, let W, W' be open sets with disjoint closures containing {d_{b(e)} : e in A} and {d_{b(e)} : e in E \ A}, let B(a,n) be as in Step 3 of Lemma 2, and let r(a,n,i) = 1 iff q_i is in B(a,n). By (1.2) the hypothesis of Lemma 5 holds. So F fails, a contradiction. QED

**Proposition 6.** (i) MA(aleph1) implies LU. (ii) If LU holds in V, it holds after adding any number of random reals. (iii) **So F and LU hold together** in the extension of a model of MA(aleph1) by aleph2 random reals.
*Proof.* (i) Conditions are pairs (s,Phi), s a finite partial function from omega1 to omega, Phi a finite subset of Lim. (s',Phi') <= (s,Phi) if s' and Phi' extend s and Phi, and s'(h_e(i)) >= f_e(i) for all e in Phi and i with h_e(i) in dom s' \ dom s. Each x can be put into dom s, with a value above finitely many requirements, and each e into Phi. A filter meeting these aleph1 dense sets gives psi: if e enters at (s,Phi), then only the finitely many points of dom s can be wrong.
*Ccc.* Given uncountably many conditions, pass to a Delta-system for the domains and for the Phi, with the same function on the root. Pick x_0, x_1, ... such that the parts of dom s_{x_n} outside the root are pairwise disjoint. Let g be a countable ordinal above all their domains and all Phi_{x_n}, and let y be such that dom s_y and Phi_y have nothing in [0,g] outside the roots. The points of dom s_y outside the root lie above max Phi_{x_n}, so they are on no ladder of a member of Phi_{x_n}.
The ladders of the finitely many e in Phi_y outside the root have finitely many points below g, so they miss dom s_{x_n} outside the root for almost all n. The ladders of the finitely many e in the root of the Phi form a countable set. Only countably many of the pairwise disjoint parts of the domains outside the root meet it, and we remove these conditions at the start. Then (s_{x_n} u s_y, Phi_{x_n} u Phi_y) extends both conditions for almost all n.
(ii) Let h_e, f_e (e in Lim) be named, and in V fix a ladder (g_k) on each e, with g_0 = 0. Given e and k, find in V a finite set R_k contained in [g_k,g_{k+1}) and a number n_k such that with probability at least 1 - 2^-k: ran h_e n [g_k,g_{k+1}) is contained in R_k and f_e(i) <= n_k whenever h_e(i) is in this interval. By the Borel-Cantelli lemma this holds, with probability 1, for almost all k. These choices are made in V for all e. Apply LU in V to the increasing enumeration of the union of the R_k (add a point to each, so that it is infinite) and the bounds n_k. The psi obtained works for h_e, f_e in the extension.
(iii) F, and even F+, holds by N1, Theorem A (1). QED

(iv) **F and LU hold, and F+ fails, after forcing with S over a model of MA_aleph1(S)** (S a coherent Souslin tree; the library model `realised_all_large_noTree`, cell 1, plain S, is of this kind, see N1, section 6). *Proof.* F: N1, Theorem C.
*LU in V.* Let Q be the poset of (i) for ladders and bounds in V. The proof of its ccc in (i) is a ZFC proof, and it applies in V[g], g generic for S, where omega1 is preserved. So S forces Q to be ccc, and as S is ccc, Q x S is ccc. Q has size aleph1. So MA_aleph1(S) gives a filter as in (i).
*LU in V[g].* Let h_e, f_e be named. S adds no countable sequences, so for each e there are countably many pairs (h^n,f^n), n < omega, in V, one of which is (h_e,f_e). Fix in V a ladder (g_k) on e with g_0 = 0, and let R_k be a finite nonempty subset of [g_k,g_{k+1}) which contains the points of ran h^n in this interval for n <= k. Let the bound on R_k be the maximum of the f^n(i), n <= k, h^n(i) in R_k. Almost all points of ran h_e are covered. A psi for these data in V works for h_e, f_e.
*F+ fails:* Dow and Tall, *Normality versus paracompactness in locally compact spaces*, arXiv 1607.04364, Theorem 6.1 (PUBLISHED; statement and proof read): MA_aleph1(S)[S] implies that there is a normal space of character aleph1 which is not aleph1-cwH. QED

So F does not imply F+, and Theorem C is not a case of F+ => Hp (N1, Corollary 2). In the models of (iii) and (iv) Hp itself is already known, by N1 and by N2, Theorem 1. I did not decide whether F + LU implies Hp in general.

## 6. A principle between F and F+, and spaces which are locally hereditarily paracompact

**Ffin.** Let P(a,x) (a, x < omega1) be subsets of a set Z with P(a,x) n P(a,x') empty for x =/= x'. For a finite set s let N(a,s) be the union of the P(a,x), x not in s. *If this system is normalised, it is separated.* (Normalised and separated are as in N1, section 2, with finite sets s as indices; as there, it is part of the notion of a system that for a =/= b some N(a,s), N(b,t) are disjoint.)

F+ => Ffin => F. *Proof.* The first is N1, section 2. For the second let N(a,k) be an omega-system; multiplying Z by omega as in N1 we may assume that the N(a,k), k < omega, have empty intersection. Put P(a,k) = N(a,k) \ N(a,k+1), and P(a,x) empty for x >= omega, and pass between a finite set s and an integer k > max s. QED

**Theorem D (ZFC).** Ffin implies: let X be a normal open subspace of a Corson compactum such that each point d of X has an open neighbourhood O with O \ {d} paracompact. Then X is paracompact.
*Proof.* Let D = {d_a} be closed discrete in X; as in section 1 we may assume that K has weight at most aleph1. (The hypothesis passes to X n K_N, a closed subspace of X.) Choose a compact neighbourhood B_a of d_a contained in such an O with B_a n D = {d_a}. B_a \ {d_a} is closed in O \ {d_a}, so it is locally compact and paracompact. So it is a topological sum of sigma-compact spaces U_{a,i}. There are at most aleph1 of them, by the weight.
Write U_{a,i} as the union of compact C_{a,i,n}, each contained in the interior of the next, and take as the P(a,x) the sets C_{a,i,n} \ C_{a,i,n-1}. If W is a neighbourhood of d_a, then B_a minus the interior of W is a compact subset of B_a \ {d_a}, so it is covered by finitely many C_{a,i,n}, and W contains all but finitely many of the P(a,x). Conversely {d_a} u N(a,s) contains B_a minus a compact subset of B_a \ {d_a}, so it is a neighbourhood of d_a. Hence the system is normalised, since X is normal. By Ffin it is separated, and so is D. Use Gruenhage-Koszmider (a). QED

**Corollary 9.** Assume Ffin, and let K be a completely normal Corson compactum.
(i) If K is scattered, then K is hereditarily paracompact.
(ii) In general let K* be the set of points of K without a hereditarily paracompact neighbourhood. K* is closed. It is empty iff K is hereditarily paracompact, and otherwise it has no isolated points.
*Proof.* *(ii)* Let X be open in K and disjoint from K*. Each point has a hereditarily paracompact neighbourhood, so X is paracompact by Theorem D. If K* is empty this holds for all X. Suppose that d is isolated in K*, and let O be an open neighbourhood of d with O n K* = {d}. Let V be an open subset of O. V \ {d} is paracompact, by what has been shown. Hence V is paracompact, by the argument for Theorem B'. So O is hereditarily paracompact, a contradiction.
*(i)* K* is closed in a scattered space, and has no isolated points, so it is empty. QED

**So for scattered K the question is exactly how much of Ffin follows from F.** The systems which matter can be thinned.

**Lemma 10 (ZFC).** Let P(a,x) be a normalised system as in Ffin, and let f : omega1 -> [omega1]^{<omega}. Suppose that for stationarily many e there are b(e) >= e, a(e,m) < e, x(e,m) not in f(a(e,m)), and different y(e,m), such that P(a(e,m),x(e,m)) meets P(b(e),y(e,m)) for all m. Then for almost all these e: x(e,m) < e for almost all m.
*Proof.* Otherwise, passing to subsequences, there is a stationary E with x(e,m) >= e for all m, and we may assume that b is injective on E. Let A be such that for e in E: b(e) is in A iff it is not true that a(e,m) is in A for almost all m. Let g : omega1 -> [omega1]^{<omega} normalise A. For almost all e in E, g(a) is contained in e for all a < e, so x(e,m) is not in g(a(e,m)). For almost all m, y(e,m) is not in g(b(e)). So a(e,m) and b(e) are on the same side of A for almost all m. This contradicts the choice of A. QED

If the system is not separated by f, the stationary reduction gives such data. (If the y(e,m) took one value y infinitely often for given e and b(e), add y to f(b(e)); this leads to the same reduction with a larger f.) Let R_e be the set of the pairs (a(e,m),x(e,m)), a countable subset of e x e. For each A some g : omega1 -> [omega1]^{<omega} satisfies: for all e, x is in g(a) for almost all (a,x) in R_e for which a and b(e) are on different sides of A.
If for each a only countably many P(a,x) are nonempty, the system is an omega-system and F applies. **A direct proof of F => Ffin stops at two points.** (1) If uncountably many x occur for one a, they have to be replaced by integers. A finite-to-one map from a countable set of x to omega depends on the countable set, and coherent finite-to-one maps e_c : c -> omega do not help, since the finitely many corrections add up over the infinitely many a in one R_e.
(2) The sets R_e depend on f. Any omega-system made from one choice of the R_e may be separated, and then one gets a larger f and new sets R_e.
Section 7 gets round both points, for the systems of Theorem D, if b = aleph1.

## 7. F with b = aleph1

b = aleph1 is used in this form:
**(Sb)** There are r_x : omega -> omega (x < omega1) such that for each g : omega -> omega the set {x : r_x(n) < g(n) for all n} is countable.
It follows from b = aleph1: let {g_x : x < omega1} be unbounded, and choose r_x by recursion, eventually greater than g_x and than each r_y, y < x. If uncountably many r_x were below one g, then g would dominate all r_y, and so all g_y. (Conversely (Sb) gives b = aleph1, since a bound mod finite for all r_x gives a bound everywhere for uncountably many.)

**Lemma 11 (ZFC).** Assume F. Let P(a,x) be a normalised system as in Ffin. For all functions k_a : omega1 -> omega (a < omega1) there is p : omega1 -> omega such that P(a,x) n P(b,y) is empty whenever a =/= b, k_a(x) >= p(a) and k_b(y) >= p(b).
*Proof.* Let N(a,i) be the union of the P(a,x) with k_a(x) >= i. If s is finite and i is greater than k_a(x) for all x in s, then N(a,i) is contained in N(a,s). So the N(a,i) form a normalised omega-system, and by F it is separated. QED

The functions k_a are arbitrary, and in particular need not be finite-to-one. If k_a is injective on a countable set Q_a, the lemma says that the pieces with index in Q_a become disjoint from each other after removing finitely many for each a.

**Theorem 12.** Assume F and b = aleph1. Let X, D, B_a and P(a,x) be as in the proof of Theorem D. Then D is separated. Hence Theorem E holds.
*Proof.* Call (a,x,b,y) a *conflict* if a < b and P(a,x) meets P(b,y).
*(1) For given a < b there are only finitely many conflicts.* P(a,x) is contained in a compact subset C of B_a \ {d_a}, which does not contain d_b, and all but finitely many P(b,y) are contained in the neighbourhood X \ C of d_b. So each P(a,x) meets only finitely many P(b,y), and conversely. There are finite s, t such that N(a,s) and N(b,t) are disjoint, so each conflict has x in s or y in t. Hence there are finitely many.
*(2)* So the set Y_b of the y for which there is a conflict (a,x,b,y) with some a < b is countable. Let i_b be an injection of Y_b into omega. *In every conflict (a,x,b,y), y is in Y_b.* (x need not be in Y_a, and for one a uncountably many x may occur.)
*(3)* For each n let k_a(x) = r_x(n) for x not in Y_a, and k_a = i_a on Y_a. Let q_n be the function given by Lemma 11. So for each conflict (a,x,b,y) with x not in Y_a, and each n:  **r_x(n) < q_n(a), or i_b(y) < q_n(b)**.
Let Z_a be the set of x not in Y_a with r_x(n) < q_n(a) for all n. It is countable by (Sb). For x outside Y_a u Z_a let v_a(x) be the least n with r_x(n) >= q_n(a).
*(4)* Let Q_a = Y_a u Z_a, a countable set. Let j_a be an injection of Q_a into omega, and apply Lemma 11 to k_a = j_a on Q_a, and k_a = v_a outside Q_a. Let q be the function obtained. So for a conflict (a,x,b,y) with j_b(y) >= q(b): if x is in Q_a then j_a(x) < q(a), and if x is not in Q_a then v_a(x) < q(a).
*(5) The sets D_m = {d_a : q(a) = m} are separated.* For b with q(b) = m let f(b) be the set of y in Q_b with j_b(y) < m, or with y in Y_b and i_b(y) < q_n(b) for some n < m. **This set is finite.** Suppose that (a,x,b,y) is a conflict with q(a) = q(b) = m, x not in f(a) and y not in f(b). By (2) y is in Y_b, so in Q_b, and j_b(y) >= m = q(b).
If x is in Q_a, then j_a(x) < q(a) = m by (4), so x is in f(a), a contradiction. If x is not in Q_a, then n = v_a(x) < m by (4), and r_x(n) >= q_n(a). By (3) i_b(y) < q_n(b) with n < m. So y is in f(b), a contradiction.
So the neighbourhoods given by the finite sets f(a), q(a) = m, are pairwise disjoint.
*(6)* D is the union of the D_m, m < omega, which form a discrete family of closed sets. By normality they have pairwise disjoint open neighbourhoods. So D is separated. By Gruenhage-Koszmider (a) X is paracompact.
*The statements on K* follow as in Corollary 9, with this theorem in place of Theorem D. QED

*Remarks.* (i) The idea is to apply F countably many times, to partitions of the aleph1 pieces at each tip into countably many classes. A scale turns these into countable sets. The integer q(a) then splits D into countably many parts, on each of which only finitely many of the applications are needed.
(ii) The proof uses normality of X, and complete normality of K only to have O \ {p} paracompact.
(iii) **Where it stops for b > aleph1.** Then for any r_x, x < omega1, some g bounds uncountably many of them everywhere, so Z_a can be uncountable. With aleph1 many colourings in place of countably many, each x outside a finite set has a good index xi(a,x) < omega1. But then tip b has to bound the position of xi(a,x), in an enumeration of a countable set which depends on b, by an integer known to a. This is again a ladder bounding problem as in LU.
(iv) **Where it stops for arbitrary K.** In general Lemma 11 holds for functions k_a : B_a \ {d_a} -> omega which are bounded on compact sets, by the same proof. B_b n (union of the B_a, a < b) is contained, apart from d_b, in a sigma-compact open subset U_b of B_b \ {d_b}, since each B_a n B_b is a compact set without d_b. One needs k_b on B_b \ {d_b}, bounded on compact sets, such that {k_b < n} n U_b lies in a compact set for each n. If U_b is contained in a clopen sigma-compact subset of B_b \ {d_b}, as for paracompact B_b \ {d_b}, there is such a k_b.
If the closure of U_b in B_b \ {d_b} is not sigma-compact, the natural k_b on U_b is unbounded on compact sets which meet the boundary of U_b.

**Theorem 13.** Assume F and b = aleph1. Let X be a normal open subspace of a Corson compactum and L closed in X, with L and X \ L paracompact. Then X is paracompact.
*Proof.* By Gruenhage-Koszmider (a) it is enough to separate a closed discrete D = {d_a : a < omega1} in X. As in section 1 we may assume w(K) <= aleph1: X n K_N, L n K_N and (X \ L) n K_N are closed in X, L and X \ L. The sets D n L and D \ L are closed and disjoint, so they have disjoint open neighbourhoods. D \ L is a closed discrete subset of the paracompact space X \ L, so it is separated. It remains to separate D n L; so let D be contained in L.
L is paracompact and D is closed discrete in L. So there are relatively open G_a in L containing d_a which form a discrete family in L, and so in X. Let B_a be a compact neighbourhood of d_a in X with B_a n L contained in G_a, and A_a = B_a n L, a compact set. The union of the A_a, a in A, is closed for each A contained in omega1.
B_a \ A_a is closed in X \ L, so it is locally compact and paracompact. Divide it into pieces P(a,x), x < omega1, as in the proof of Theorem D: each P(a,x) is contained in a compact subset of B_a \ A_a; if W is open and contains A_a, then W contains all but finitely many P(a,x); and A_a u N(a,s) is a neighbourhood of d_a for finite s.
*The system is normalised.* Given A, the unions of the A_a, a in A, and of the A_a, a not in A, are disjoint closed sets. They have disjoint open neighbourhoods W, W', which contain suitable N(a,s). For a =/= b some N(a,s), N(b,t) are disjoint, for the same reason.
Now use the proof of Theorem 12. In step (1) the compact subset C of B_a \ A_a containing P(a,x) is disjoint from L, so X \ C is an open set containing A_b, and conversely. Steps (2) to (5) speak only of the pieces. They give a partition of omega1 into sets I_m and finite sets f(a) such that the N(a,f(a)), a in I_m, are pairwise disjoint. The A_a are pairwise disjoint, and disjoint from all pieces. So the sets A_a u N(a,f(a)), a in I_m, are pairwise disjoint neighbourhoods of the d_a. Step (6) is as before. QED

*Proof of Theorem F.* (i) is Theorem 13, with induction on the length of the filtration: L_1 is a closed subspace of X, normal and of the form (open) n (closed) in K, so an open subspace of the Corson compactum cl L_1.
(ii) For a completely normal Corson compactum H let H* be the closed set of points without a hereditarily paracompact neighbourhood in H. By Theorem E, H \ H* is hereditarily paracompact. Let K be completely normal and not hereditarily paracompact, so K* is not empty. Let X be open in K with X n K** empty, K** = (K*)*. Then X n K* is open in K* and disjoint from (K*)*, so it is paracompact; X \ K* is paracompact. By Theorem 13 X is paracompact. So K \ K** is hereditarily paracompact, and it is contained in K \ K*. Hence K** = K*.
So in the compactum K* no nonempty open set is hereditarily paracompact. The last statement of (ii) follows from Theorem B, Theorem E and (i). (A locally ccc open set has the filtration of length 1.) QED

The same proof gives, in ZFC, the conclusions of Theorem F from Ffin in place of F and b = aleph1: replace steps (1) to (5) by Ffin.

**Proposition 14 (2^omega < 2^aleph1; in particular CH).** Let X be normal and not paracompact, with the setting of section 1, and let y(e,m) in V_e converge to d_{b(e)}, b(e) >= e, e in a stationary set E on which b is injective. Then for almost all e in E: for each g < e only finitely many m satisfy r_e(y(e,m)) in K_g. (F is not used.)
*Proof.* Otherwise, by Fodor, there are g and a stationary E' contained in E such that for e in E' infinitely many z = r_e(y(e,m)) are in K_g. The space K_g n (union of all O_a) is separable metrizable, so it is covered by countably many of the sets {o_a > 1/(n+2)}, (a,n) in J. We may assume J in all M_e. If z is in such a set, then so is y(e,m), since o_a depends on countably many coordinates, all below e.
For A contained in E' choose B_A(a,n), (a,n) in J, as in Step 3 of Lemma 2, for the sets C(a,n+1) and the tips d_{b(e)}, e in A and e in E' \ A. The points z = r_e(y(e,m)) are in X by (1.1), so each lies in some {o_a > 1/(n+2)} with (a,n) in J. For almost all e in E', and m in the infinite set for which z is in K_g: y(e,m) is in W or W', and (1.2) applies. So e is in A iff infinitely many of these z lie in B_A(a,n) for some (a,n) in J with o_a(z) > 1/(n+2). Hence B_A determines A up to a nonstationary set. J is countable, so there are at most aleph1^omega = 2^omega functions B_A. But E' is the union of aleph1 disjoint stationary sets, so there are 2^aleph1 subsets of E' which differ pairwise by stationary sets. Contradiction. QED

## 8. The variants of the question

* *In ZFC, F => Hp:* not settled. Proved for the classes in Theorems A, B, B' and in Theorem 6 of Part II.
* *With b = aleph1 (so also with CH):* F implies that completely normal scattered Corson compacta are hereditarily paracompact, and Theorem F reduces the question to compacta in which no nonempty open subset is hereditarily paracompact. Not settled for those.
* *With b > aleph1:* only the ZFC results, and Theorem 4 of Part II. The scattered case is not settled.
* *With no uncountable Q-set:* I found no use for this hypothesis as such.

## 9. Where the approaches stop

1. *A first countable unseparated subspace or system made directly from K.* A system with points coded in the models M_e contradicts F only if the tips are in K_e, and Lemma 3 (ii) excludes this. The traces r_e(d_b) are outside X.
2. *Displacement into smaller closed sets* (Lemma 2, Theorems A, B, B', Lemma 8). Stops, without b = aleph1, at filtrations of length greater than omega with the tips in a limit level: each L_n is heavy and the intersection is not.
3. *Complete normality of K at the tips* (Lemma 4, Proposition 7). Stops because delta has to be chosen before F gives the sets O'_b, while the new approximating points lie outside K_{delta(b)}.
4. *Ladder systems, UC and UF* (Lemma 5, Theorem C, Proposition 6). Stops without LU: a failure of Hp gives normalisation only on a club which depends on A.
5. *Ffin, the scattered case and scales* (Theorems D, E, F, 12, 13). Stops at b > aleph1 (section 7, remark (iii)), and for K without hereditarily paracompact open subsets at remark (iv).
6. *Counting under 2^omega < 2^aleph1* (Proposition 14). Stops at traces whose supports are cofinal in e: these are uniformised with real parameters only.

*Sources.* G. Gruenhage and P. Koszmider, Main Result (a) (statement read; their introduction names normality with respect to D and closed sets disjoint from D as the new idea, which is also the idea of Lemma 2). P. Eklof, A. Mekler and S. Shelah, arXiv math/9204219, Theorem 16 (read). A. Dow and F. Tall, arXiv 1607.04364, Theorem 6.1 (read).

# Part II. Compact G_delta sets around the tips

## II.1 Setting

K is a Corson compactum in the Sigma-product of [0,1]^omega1, X is open in K and normal, F0 = K \ X, D = {d_b : b < omega1} is closed discrete in X and not separated. (By Part I, section 1, a failure of Hp gives this, with K completely normal; here only normality of X is used.) (M_e), r_e, K_e as in Part I, section 1. By Part I, Lemma 3 (i), there is a club C of e = M_e n omega1 with

(1) r_e(d_b) is in F0 for all e in C and b >= e.

Let Delta be the set of functions delta : omega1 -> C with delta(b) > b and supp d_b contained in delta(b). If delta is in Delta and delta <= delta', delta' with values in C, then delta' is in Delta. For delta in Delta let

  A_b^delta = {z in K : z|delta(b) = d_b|delta(b)}.

It is a compact G_delta subset of K which contains d_b, and it shrinks when delta(b) grows. Every neighbourhood of d_b contains A_b^delta if delta(b) is large, since a box restricts finitely many coordinates.

**Definition.** e is *active for delta* if there are a tip d_c with c >= e, ordinals c_n < e strictly increasing with supremum e, and points w_n in A_{c_n}^delta n X converging to d_c. Act(delta) is the set of active e.

## II.2 The main lemma

**Lemma 1 (ZFC).** Assume F. Let S be contained in omega1 and let A'_b (b in S) be compact G_delta subsets of X, pairwise disjoint, with d_b in A'_b. Suppose that no d_c, c in S, is an accumulation point of the family (that is, each d_c has a neighbourhood meeting only finitely many A'_b). Then {d_b : b in S} is separated.
*Proof.* Let H be the set of points of X at which the family is not locally finite. It is closed, and disjoint from D_S = {d_b : b in S}. Let f : X -> [0,1] be continuous, 1 on D_S and 0 on a neighbourhood of H. The sets A''_b = A'_b n {f >= 1/2} are compact G_delta sets containing d_b. The family is locally finite at points outside H, and points of H have a neighbourhood missing all of it. So it is a discrete family of compact sets.
In a locally compact space a compact G_delta set has a countable base (W_k(b))_k of open neighbourhoods, which we take decreasing. The sets N(b,k) = W_k(b) form an omega-system. It is normalised: for T contained in S the unions of the A''_b over T and over S \ T are disjoint closed sets, and separating open sets contain some W_k(b) for each b, by compactness. By F it is separated (N1, section 2), and so is D_S. QED

**Theorem 2 (ZFC).** Assume F. Then **Act(delta) is stationary for every delta in Delta**.
*Proof.* Suppose that a club C' misses Act(delta). Shrink C' so that it consists of limit points of C, contains 0 (as a formal first element), and is closed under delta: delta(b) < g for b < g in C'. For g in C' let g' be the next element. The set of tips d_b, g <= b < g', is countable, closed and discrete, so by normality there are compact neighbourhoods B_b of d_b in X, g <= b < g', forming a discrete family.
Let D^n consist of the n-th tip in each block [g,g'), in fixed enumerations. If each D^n is separated then so is D, since the D^n are countably many disjoint closed sets with discrete union. So fix n with D^n not separated, let S be its index set, and A'_b = A_b^delta n B_b, b in S. (Take B_b to be a zero set, so that A'_b is a compact G_delta.)
*Disjointness.* Let b < b* be in S. They are in different blocks, so delta(b) is an element of C below or equal to b*. If z is in both sets, then r_{delta(b)}(z) = r_{delta(b)}(d_b) = d_b is in X; but delta(b) <= b* < delta(b*), so r_{delta(b)}(z) = r_{delta(b)}(d_{b*}) is in F0 by (1). Contradiction.
*No accumulation at tips.* Suppose that every neighbourhood of d_c, c in S, meets infinitely many A'_b. As K is Frechet-Urysohn, and d_c is in the closure of the union of the A'_b, b =/= c, and each A'_b is closed, there are different c_n in S and w_n in A'_{c_n} converging to d_c. We may assume that c_n is strictly increasing. Let e be its supremum. It is a limit of elements of C', because S has one point in each block, so e is in C'.
For g in C below e we have g <= c_n for almost all n, so r_g(w_n) = r_g(d_{c_n}) is in F0. By continuity r_g(d_c) is in F0. The elements of C below e are cofinal in e, so r_e(d_c) is in F0 too. If c < e, then delta(c) < e and r_{delta(c)}(d_c) = d_c would be in F0. So c >= e, and e is in Act(delta) n C', a contradiction.
So Lemma 1 applies, and D^n is separated, a contradiction. QED

**Theorem 3 (ZFC).** Assume F.
(i) The sets Act(delta), delta in Delta, together with the clubs, generate a **normal filter** G on omega1 (proper, and containing all clubs).
(ii) For each T contained in omega1 there is delta_T in Delta such that for all e in Act(delta_T): every witness (c,(c_n),(w_n)) has: c_n is in T for almost all n if c is in T, and c_n is not in T for almost all n if not.
*Proof.* (i) If delta(b) <= delta'(b) for all b >= g, then Act(delta') \ (g+1) is contained in Act(delta), since A_b^{delta'} is contained in A_b^delta for b >= g. Given delta_x, x < omega1, let delta(b) be the least element of C which is at least delta_x(b) for all x < b. If e is in Act(delta) and x < e, then almost all c_n are above x, so e is in Act(delta_x). So the diagonal intersection of the Act(delta_x) contains Act(delta) up to a countable set. With clubs one argues in the same way. By Theorem 2 the filter is proper.
(ii) Let W, W' be disjoint open sets containing {d_b : b in T}, {d_b : b not in T}. Choose delta_T(b) so large that A_b^{delta_T} is contained in W or W' respectively. If c is in T, then w_n is in W for almost all n, so c_n is in T. Likewise for c not in T. QED

So a failure of Hp under F yields a structure on omega1 alone: a directed system of ladder systems such that each T is respected from some delta on. Note that the ladders depend on delta, and cannot be fixed before T is given.

## II.3 A sufficient condition

A *ladder system with tops* is a triple (E,c,(c_n)): E stationary, c : E -> omega1 injective with c(e) >= e, and (c_n(e))_n strictly increasing with supremum e. T *splits* it if for stationarily many e in E it is not true that for almost all n: c_n(e) in T iff c(e) in T.
Let **s1** be the least size of a family of subsets of omega1 such that each ladder system with tops is split by a member. (P(omega1) is such a family: define T recursively, so that c(e) is in T iff not almost all c_n(e) are in T.) Let b(omega1) be the least size of a family of functions omega1 -> omega1 which is not bounded modulo countable sets.

**Theorem 4 (ZFC).** If F holds and s1 < b(omega1), then Hp holds.
*Proof.* Suppose not, and let J be a splitting family of size s1. Let delta in Delta dominate all delta_T, T in J, modulo countable sets. By Theorem 2 choose for each e in Act(delta) a witness; as c(e) >= e, c is injective on a stationary subset E. Some T in J splits (c(e),(c_n(e))), e in E. But for e in E above the countable set where delta < delta_T, the witness is one for delta_T too, so T is respected at e by Theorem 3 (ii). Contradiction. QED

*What this condition needs.* **s1 >= aleph2**: given T_x, x < omega1, let (M_e) be a chain of countable elementary submodels containing the sequence. For e = M_e n omega1 and finitely many x < e the set of b with the same position as e with respect to these T_x is in M_e and contains e, so it is unbounded in e. Hence there is a ladder c_n(e) which has almost everywhere the same position as c(e) = e for all T_x, x < e. So Theorem 4 needs b(omega1) >= aleph3 and 2^aleph1 >= aleph3. It says nothing under 2^aleph1 = aleph2. I did not check that the hypothesis is consistent with F, nor whether UC already fails under it (N2 then gives Hp without F).

## II.4 What a witness looks like, and a class without witnesses

**Lemma 5 (ZFC).** Let (c,(c_n),(w_n)) be a witness for delta at e, with e in C and delta(c_n) <= e for all n (both hold for all e in a club). Then d_{c_n} converges to r_e(d_c), which is in F0. So supp d_c is not contained in e, and w_n is d_{c_n} together with a part supported in [delta(c_n),omega1) which converges to d_c - r_e(d_c), not 0.
*Proof.* For x < e we have x < delta(c_n) for almost all n, so d_{c_n}(x) = w_n(x), which converges to d_c(x). For x >= e, d_{c_n}(x) = 0. By (1), r_e(d_c) is in F0, and d_c is not. QED

**Theorem 6 (ZFC).** Assume F. Let K be a compact subset of the Sigma-product of [0,1]^omega1 such that for all x < omega1 and t > 0 the set {z|x : z in K, z(x) >= t} is **finite**. Then every normal open subspace X of K is paracompact. In particular Hp holds for all completely normal compacta of this kind.
*Proof.* Suppose not; use sections 1 and 2 with any delta in Delta. (K has weight at most aleph1 already.) Let e in Act(delta) be as in Lemma 5, with a witness. Choose x >= e with d_c(x) > 0 and 0 < t < d_c(x). For almost all n, w_n(x) >= t. The w_n|x lie in a finite set and converge to d_c|x, so w_n|x = d_c|x for almost all n.
As delta(c_n) <= e <= x, d_{c_n} = w_n|delta(c_n) = r_{delta(c_n)}(d_c), and this is in F0 by (1), since delta(c_n) is in C and c >= e >= delta(c_n). But d_{c_n} is in X. Contradiction. QED

**Corollary 7 (path spaces of trees).** Let T be a tree without uncountable chains and K a closed subspace of the path space of T (the set of all chains closed under predecessors, in 2^T). If F holds and K is completely normal, then K is hereditarily paracompact.
*Proof.* If not, take N as in N2, Theorem 1, Step 1. The traces on N of the paths are paths of the tree T n N, which has size at most aleph1 and countable sets of predecessors. Enumerate it in type at most omega1 so that predecessors come first. If z is a path and x is in z, then the members of z with smaller index than x are exactly the predecessors of x: those above x come later. So the set in Theorem 6 has at most one element. QED
There is no restriction on the height or the branching of T.

**Proposition 8 (ZFC; no axiom, only normality of X).** Let E be stationary, c injective on E, and let y(e,m) in V_e converge to d_{c(e)}, V_e as in Part I, section 1. Let L_m be the set of q in X each neighbourhood of which contains y(e,m) for stationarily many e in E, and Q the closure of the union of the L_m in X. Then d_{c(e)} is in Q for almost all e in E.
*Proof.* Otherwise E' = {e in E : d_{c(e)} not in Q} is stationary. By normality there is an open U containing d_{c(e)} for e in E', with cl U disjoint from Q. For e in E' let y(e,m) be in U for m >= p(e). On a stationary set p(e) = p, and by Fodor, y(e,p) is in one compact set C(a,n) for e in a stationary E''. The nonstationary ideal is countably complete, so by compactness some q in C(a,n) has y(e,p) in each of its neighbourhoods for stationarily many e in E''. Then q is in L_p and in cl U. Contradiction. QED

## II.5 Other approaches, and where they stop

**(i) b = aleph1, K without hereditarily paracompact open part.** The chain is (K_e), closed metrizable subsets with union K. The ladder structure on it is Section 2: tips d_c above e, approximated from A_{c_n}, c_n -> e.
*Stops:* the proof for scattered K (Part I, Theorem 12) applies F to functions k_b on B_b \ {d_b} which are bounded on compact sets. Here the natural function is the distance k_b from A_b^delta. It is unbounded on compact sets which meet A_b^delta \ {d_b}, and these sets do accumulate at other tips by Theorem 2. A scale handles countably many functions for each tip; it does not replace the aleph1 many values of delta(b).

**(ii) CH, or 2^omega < 2^aleph1.** *Weak diamond.* Whether e is active for delta, and which T n e are respected there, depends only on delta|e, T n e and the space. Let R(T n e, delta|e) = 1 if there is a witness at e and almost all its c_n are in T. Suppose that Phi holds modulo the filter G of Theorem 3: for each R there is h : omega1 -> 2 such that for each g the set {e : R(g|e) = h(e)} is G-positive.
Take this h, and T = {b : h(b) = 0}, g = (T,delta_T). At a G-positive set of e, so at some e in Act(delta_T), h(e) = R(g|e). **If the tops satisfy c(e) = e**, then e is in T iff R(g|e) = 1 iff h(e) = 1 iff e is not in T, a contradiction. (In general put h(e) for the top c(e), which is possible if c(e) can be chosen independently of delta.)
*Stops:* 2^omega < 2^aleph1 gives the weak diamond on omega1, that is, modulo the club filter. For a normal filter G it need not follow: if G is the club filter restricted to a stationary S, one needs Phi(S), and CH does not give Phi(S) for each stationary S (Devlin and Shelah, recalled, not checked here).
In the usual proof one decodes h from countably many g_n at the points of the intersection Y of countably many sets of the filter, going from each point of Y to the next. At a limit of points of Y one has to decode again, so Y must be closed. The sets Act(delta) are not closed.
*Second attempt under CH:* a chain (delta_x : x < omega2), increasing modulo countable sets, where delta_{x+1} is chosen so that a chosen ladder at each e in Act(delta_x) is no longer a witness. Each e has aleph1 ladders under CH, so the sets of witnesses at e would become constant below omega2, a contradiction, if they were decreasing for all e above one countable ordinal. *Stops:* the exceptional countable set depends on the pair x < y, and it cannot be uniformly bounded on a cofinal set of x: otherwise the values delta_x(b) would be nondecreasing omega2-sequences of countable ordinals, so constant from some x on.

**(iii) F+.** **F+ => Hp is proved in full** (N1, Corollary 2; the reduction to weight aleph1 is N2, Theorem 1, Step 1; the last step is Gruenhage-Koszmider, Main Result (a)): X has weight at most aleph1, so its points have character at most aleph1, F+ separates D, and X is paracompact.
*When does F give F+?* Not in ZFC: Part I, Proposition 6 (iv), by the example of Dow and Tall. For a normal space of character aleph1 the sets A_b^delta have an analogue, the closed G_delta sets Z_b^delta, intersections of countably many basic neighbourhoods. Lemma 1 **fails at one step**: Z_b^delta need not have a countable base of neighbourhoods, unless the space is locally compact and Z_b^delta is compact. So the system N(b,k) = W_k(b) need not be normalised.
In the space of Dow and Tall each tip has a countable neighbourhood, so {d_b} is a G_delta set, but it has no countable base. So a proof of F => Hp has to use local compactness, and Theorem 2 is a place where it does. By Lemma 1, F does separate each closed discrete D in a normal locally compact space whose points d_b lie in pairwise disjoint compact G_delta sets A'_b which do not accumulate at D.

**(iv) A first countable witness.** By Lemma 1 and its converse (trivial): collapsing compact G_delta sets around the tips turns an unseparated part of D into a first countable (at the tips) normal example iff that part has a discrete expansion by compact G_delta sets. So F excludes this, and Theorem 2 says how the sets A_b^delta then accumulate.
*Resolutions.* Let p : Y -> X be perfect and onto, Y first countable. The fibre of d_b is not a G_delta in Y if d_b has uncountable character: a compact G_delta fibre has a countable base of neighbourhoods, and a perfect map sends it to one at d_b. If Y is normal, F separates each set {y_b : b < omega1} of points y_b in the fibres. *Stops:* what is needed is a separation of the fibres, and no single point of a fibre represents it.
*Pixley-Roy type spaces.* Points are finite sets of tips, and neighbourhoods [s,U], U open in X. *Stops:* the character of s is that of the tips in it, so aleph1. Replacing the neighbourhoods U by W_k(A_b^delta) makes the space first countable, but then normality fails for the reason in (iii): W_k(b) is not contained in a given neighbourhood of d_b.

**(v) Countable in place of finite in Theorem 6**. *Stops:* if {z|x : z(x) >= t} is countable and infinite, the w_n|x can converge nontrivially to d_c|x, and the Cantor-Bendixson rank of d_c|x gives no regressive function which could be made constant, since x >= e.
**(vi) Killing the active points one at a time.** For each e the countable set {d_b : b < e} has a discrete open expansion in X, so there are ordinals delta^e(b), b < e, for which the sets A_b, b < e, do not accumulate at any tip. *Stops:* one delta would have to be at least delta^e on almost all of the c_n, for a set of e which is positive for G. By Theorem 2 this is impossible under F, so for G-almost all e the values delta^e(b) lie above every delta(b) fixed in advance. I found no contradiction with F in this.

*What this gives.* If F holds and Hp fails, Theorems 2 and 3 and Lemma 5 describe the counterexample. A model of F with ~Hp has to produce, for every delta, stationarily many active e, while each T is respected from some delta_T on.

# Part III. A normal form, and three further approaches

Sigma is the Sigma-product of [0,1]^omega1, 1_c (c < omega1) is the point with value 1 at c and 0 elsewhere.

## III.1 Reflection to weight aleph1, and a normal form

**Lemma 1 (ZFC).** If Hp fails, it fails for a completely normal Corson compactum of weight aleph1, with a closed discrete set of size aleph1 which is not separated in some open subspace.
*Proof.* This is N2, Theorem 1, Step 1. In short: let X be open in K and not paracompact. By Gruenhage-Koszmider, Main Result (a), some closed discrete D in X, of size aleph1, is not separated. Let N be an elementary submodel of size aleph1 containing K, X, D and omega1 as a subset. Restriction to the coordinates in N is a retraction r of K onto K_N = {x in K : supp x contained in N}, of weight at most aleph1, and D is contained in K_N.
Closed subspaces of completely normal spaces are completely normal. If disjoint open G_a separated D in X n K_N, the sets X n r^{-1}(G_a) would separate D in X. A compactum of countable weight is metrizable and has no such D. QED

So the restriction to weight aleph1 changes nothing. One can reduce much further.

**Theorem 2 (normal form; ZFC).** Hp is equivalent to the statement:
 (*) if K is a compact, completely normal subset of Sigma which contains 0 and all 1_c, c < omega1, then the points 1_c have pairwise disjoint neighbourhoods in K \ {0}.
*Proof.* Hp => (*): the only accumulation point of the 1_c is 0, so they form a closed discrete subset of K \ {0}. If this space is paracompact, they are separated.
(*) => Hp: suppose that Hp fails, and take K, X, D = {d_b : b < omega1} from Lemma 1. Let F0 = K \ X. It is not empty, since X is not compact.
*Step 1: F0 becomes a point.* Let K1 be the quotient of K in which F0 is one point p. The quotient map is closed. Closed continuous images of completely normal spaces are completely normal. K1 is Corson, since continuous images of Corson compacta are Corson (Gul'ko; Michael and Rudin; PUBLISHED, statement seen in later papers only, for instance arXiv 2107.02513). Its weight is at most aleph1. X is K1 \ {p}, and D is not separated in it.
*Step 2: p becomes 0.* Let K1 be contained in Sigma. Replace each coordinate x by the two coordinates max(x - p(x),0) and max(p(x) - x,0), where p(x) is the coordinate of p. This is an embedding; supports stay countable, as p has countable support; and p is sent to 0.
*Step 3: disjoint supports.* Let (M_e) and r_e be as in Part I, section 1, for K1. By Part I, Lemma 3 (i), r_e(d_b) is not in X, so r_e(d_b) = 0, for almost all e and all b >= e. So there is a club C, containing 0, with supp d_b contained in [g,g') whenever g < g' are successive in C and g <= b < g'. Divide D into countably many sets, each with at most one point for each block [g,g'). One of them, {d_b : b in S}, is not separated, since otherwise D would be (Part I, Lemma 8, last part). S is uncountable, and the supports of the d_b, b in S, are pairwise disjoint.
*Step 4: one coordinate for each tip.* As d_b is not 0, choose x_b with d_b(x_b) > 0. Let f : K1 -> [0,1]^S, f(z)(b) = min(z(x_b)/d_b(x_b), 1). Then f(0) = 0 and f(d_b) = 1_b, because the supports are disjoint. K2 = f[K1] is compact, contained in the Sigma-product, and completely normal as a closed image.
If the 1_b had pairwise disjoint neighbourhoods in K2 \ {0}, open there, their preimages would be pairwise disjoint open neighbourhoods of the d_b in K1 \ f^{-1}(0), an open subset of X. So D would be separated. Hence K2 contradicts (*), after S is identified with omega1. QED

**Reformulation.** For K as in (*), the 1_c are separated iff omega1 is a countable union of sets S_n, for each of which there are finite sets F_c not containing c (c in S_n) such that no z in K satisfies, for two different c, c' in S_n: z(c), z(c') > 1 - 1/n and z < 1/n on F_c and on F_c'.
*Proof.* The sets {z : z(c) > 1 - 1/n, z < 1/n on F} form a base at 1_c. A closed discrete set which is a countable union of separated sets is separated in a normal space. QED
If all coordinates have only the values 0 and 1, K is a compact family of countable subsets of omega1 containing the empty set and all singletons. Then normality of K \ {0} at the tips says: *for each T there are finite F_c (c not in F_c) such that for each A in K the set {c in A : F_c n A empty} is contained in T or disjoint from T.* Separation says: *there are finite F_c such that this set has at most one element for each A in K.*
F enters through the **functions k_c on {z in K : z(c) > 1/2} \ {1_c} with values in omega which are bounded on compact sets**: for all such choices there is p : omega1 -> omega with no z in the domain of k_c and of k_c' for which k_c(z) >= p(c) and k_c'(z) >= p(c') (c =/= c'). (Same proof as Part I, Lemma 11.)

*The witnesses of Part II in the normal form.* 1_c is the limit of points w_n in K which agree with 1_{c_n} below delta(c_n), where c_n < e <= c increases to e. So w_n = 1_{c_n} + u_n, with u_n supported above delta(c_n) and converging to 1_c.

*Where the normal form stops.* Weight aleph1 is no restriction, so it gives no easier case. In the normal form the tips and their neighbourhoods are explicit, and all difficulty is in the points z with infinitely many large coordinates. With b = aleph1 and r_x : omega -> omega as in Part I, section 7, the functions k^n_c(z) = min over x =/= c of max(r_x(n), 1/z(x)), taken together with 1/(1 - z(c)), are bounded on compact sets.
So F gives p_n(c). But the coordinate x at which the minimum is taken may change with n if z has infinitely many nonzero coordinates, and then no countable set of coordinates is found, as in Part I, section 7.

## III.2 The weak diamond modulo the filter G, with delta guessed as well

Let G be the normal filter of Part II, Theorem 3, for a counterexample under F, and Phi(G) the statement: for each R from functions of countable length to 2 there is h : omega1 -> 2 such that for each g : omega1 -> omega1 the set {e : R(g|e) = h(e)} is G-positive. A pair (T,delta) is coded by one g, so delta is guessed together with T. A version which needs one e only is
 Phi1(G): the same, with "there is e in Y_g with R(g|e) = h(e)", where Y_g is a set in G depending on g, given in advance. (g may also code a club.)
Phi(G) implies Phi1(G), since a G-positive set meets each set of G. For the contradiction in Part II, section 5 (ii), Phi1(G) with Y_g = Act(delta_T) is enough, if the tops are independent of delta.

**Proposition 3 (ZFC).** If F holds and Hp fails, then for the filter G of the counterexample **Phi(G) is false, and so is Phi1(G) for a suitable choice of the Y_g**.
*Proof.* Let E0 be the set of e such that d_b is in cl V_e for some b >= e, and fix one such b = c(e) for each e in E0. If delta(b) is so large that A_b^delta is contained in {o_b > 0}, for all b, then Act(delta) is contained in E0. So E0 is in G. By the proof of N2, Theorem 4 (i), there are data (E0,c,Z) for UC in which the colour of e is that of the tip c(e), after E0 is restricted to a club. Let R(r|e) = 1 iff r(c(e,m)) is in Z(e,m) for almost all m.
Given h, let T = {e in E0 : h(e) = 0}. UC gives r and a club C_r such that for e in E0 n C_r: R(r|e) = 1 iff e is in T iff h(e) = 0. So the set {e : R(r|e) = h(e)} misses E0 n C_r, a member of G. For Phi1(G) let g code r together with a club C', let R ignore C', and put Y_g = E0 n C'. For the given h, the g which codes r and C_r has no e in Y_g with R(g|e) = h(e). So Phi1(G) fails for these Y_g. QED

*Where the weak diamond stops.* Here is a definite obstacle for the method: no form of the weak diamond on a set which belongs to G can be used, whether delta is guessed or not, because the counterexample itself refutes it. This is so under CH too. CH gives the weak diamond on omega1, so only the following.

**Corollary 4.** Assume 2^omega < 2^aleph1. In a counterexample to Hp (with or without F), E0 is not in the dual filter of the ideal of small sets of Devlin and Shelah; so omega1 \ E0 is stationary, and the tips have no approximations from below at stationarily many heights.
*Proof.* By Proposition 3's proof (which uses F only to have G) the weak diamond fails on E0, so E0 is small. By Devlin and Shelah (recalled, not read here) the small sets form a normal ideal, which is proper if 2^omega < 2^aleph1. So the complement of E0 is not small, hence stationary. QED
So under CH, F would have to be used at the heights in E0, and it was not possible to transfer the weak diamond from the complement of E0 to E0.

## III.3 First countable subspaces, preimages and quotients

**Quotients.** Let q : X -> Y be perfect and onto. The point q(d) has countable character in Y iff q^{-1}(q(d)) is a compact G_delta set in X (a compact G_delta in a locally compact space has a countable base of neighbourhoods, and perfect maps carry such bases in both directions). So a quotient which is first countable at the tips, with different tips not identified, is the same as a family of pairwise disjoint compact G_delta sets A_b containing d_b, to be collapsed.
The images of the tips are closed discrete in Y, so the family is discrete, and F separates it. *Stops:* so under F no such quotient exists for an unseparated D. Part II, Theorem 2, gives the reason: the A_b accumulate at tips.

**Perfect preimages.** Let q : Y -> X be perfect and onto, with Y normal and first countable. The fibres over D form a discrete family of compact sets which is not separated, while by F every set consisting of one point from each fibre is separated (also every closed discrete set with finitely many points in each fibre). *Stops* at passing from points to fibres. Even if the fibres M_b are metrizable, with countable dense sets {m_b^i : i < omega}, F gives for each i neighbourhoods of the m_b^i, but the radii may tend to 0 with i, and finitely many i need not cover M_b. A fibre over a tip of uncountable character is not a G_delta set, so its neighbourhoods are not given by countably many choices.
I also have no argument that such a Y exists and is normal: normality need not pass to perfect preimages.

**Proposition 5 (subspaces; ZFC).** Assume F, X normal and open in a Corson compactum, D = {d_b : b < omega1} closed discrete in X. Let P be a subset of X such that each d_b has a neighbourhood containing only countably many points of P. Then D is separated in D u P: there are open G_b in X containing d_b such that no point of P is in two of them.
*Proof.* Let O_b be a neighbourhood of d_b with O_b n D = {d_b} and O_b n P countable. The points of O_b n (P u D) have supports in one countable set, so this space is metrizable and d_b has a countable base (W_k)_k in it. Put N(b,k) = W_k, a decreasing base. These sets form an omega-system, and it is normalised because X is normal. By F it is separated. QED
So **no subspace that is first countable at the tips in this way witnesses that D is not separated.** *Stops* there: for a counterexample under F, each set P which approximates the tips in the sense of the stationary reduction for all choices of neighbourhoods has uncountably many points near uncountably many tips.

## III.4 An attempt in the normal form (sets)

Let K be a compact family of countable subsets of omega1 as after Theorem 2, and Z_c = {A in K : min A = c}. K \ {empty set} is the disjoint union of the Z_c. *Idea:* c has a countable set of predecessors, with an enumeration i_c, and k_c(A) = min i_c[A n c] measures how soon A is caught below c. If F could be applied to these functions, one would get finite F_c contained in c such that each A has at most one member c > min A with F_c n A empty.
Then every member of A would be joined to min A or to this one c by a finite descending path x -> x' in F_x n A, and only the pairs (min A, c) would have to be treated further.
*Stops:* k_c is not bounded on compact sets which do not contain {c}. The sets A containing c and a fixed x > c, with k_c(A) tending to infinity, converge to members of Z_c containing x. So F cannot be applied to k_c alone. It can be applied to min(k_c(A), min over x in A, x > c, of r(x)) for any r : omega1 -> omega, but then the upper members of A enter again.
In the language of Part II: F applies to the k_c iff the Z_c can be normalised, and Theorem 2 of Part II says that such sets accumulate at tips.

This file was written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
