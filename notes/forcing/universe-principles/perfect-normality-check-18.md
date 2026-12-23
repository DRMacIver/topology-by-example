# Check 18: `perfect-normality-15.md`, sections 1 and 2, and `perfect-normality-check-19.md`, sections 4 and 5

Hostile second reading, 23 December 2026. Notation of the two files. "Part n" is `perfect-normality-n.md`.
Labels: PROVED HERE = argument written out below; read = I read the source named; from memory = not looked up.

## 1. Verdict
* **No error that touches a theorem was found.** Theorem 2.7 (N in 4 Q T and 9 Q T), the statement of section 1 (N with CH and no Souslin tree), and theorem 4.2 of check 19 (N in 8 Q S, 8 Q T, 7 Q T) stand.
* Four places are too short to be used as written: R1 (what a guess must satisfy at a stage), R2 (the bookkeeping at the stages λ), R3 (the coding needed for the isomorphism condition), R4 (check 19: the property (J) has to be carried along the generic conditions). The repairs are written out in full; none changes a value.

## 2. Part 15, section 2

**2.1. Correct.** (F1): the sets F_n\U_a are closed, decreasing and nonempty for every a. (F2): choose y_ξ∈F outside larger and larger U_a; this right-separated set is hereditarily separable by part 1, 1(b), and a countable dense subset E of it has cl(E) not small. E can be taken outside U_c, since F\U_c is again not small.
(G1): below a condition which forces F_n∈𝓖 for all n choose E_0>=E_1>=... with cl(E_n)⊆F_n and a lower bound; 𝒵 adds no sequence of ordinals, so the sequence (F_n) is in V. (G2) and its corollary for finite unions are right.
A closed set outside 𝓖 is nowhere treated as compact. What is used is only that it misses a member of 𝓖.

**2.2. Correct.** E(p)\U_a is in 𝓖: otherwise by (G2) it misses some cl(E'), and we may take cl(E')⊆E(p); then cl(E')⊆U_a, a contradiction. For s in the reduced tree and y∈E(p)\U_a the members of p near y lie in V, so the reduced tree is a condition. Hence B⊆*V_{a,n}∩D for all a, n.

**2.3 (near extensions). Correct**, checked in this order.
1. The rank is well defined: p is countable, so if Y(s)∈𝓖 the ranks involved have a supremum and s gets a rank. So Y(s)∉𝓖 for s without rank.
2. By (G2) each Y(s), s∈p', misses a member of 𝓖; by (G1) one member {z_j}⊆E(p) has closure disjoint from all of them.
3. At s∈p' some neighbourhood of z_j contains no u for which s∪u has a rank, and it contains u with s∪u∈p. So q is built inside p', and E(q)⊇{z_j}, so q∈P.
4. If r<=q is in Δ, then st(r)∈p' and r⊆p[st(r)]; so st(r) is settled, a contradiction. Only density of Δ is used here. Openness is used in the last paragraph, for the step inside r_t when t is settled.
5. In the last paragraph the ranks decrease, so the walk stops. The union u of the steps is nonempty, lies in W, has min u>max t, and t∪u∈p. K⊆acc(C) and acc(C) is closed, so acc(C)∈𝓖.
That one step u is a union of several steps of p is allowed, because a condition need not keep intermediate nodes. For trees of the Laver kind the lemma would fail.

**2.4 (fusion). Correct.** Numbers in different blocks are different, so a node t' of q determines the chain of its blocks, and t⊏t' implies that t' comes from t. So q[t]⊆r_t. A condition below q contains nodes of every depth, since E≠∅ gives proper extensions at each node.
*Transfer:* E∈𝓖∩N gives y_j∈cl(E), as {y_j} lies in all closed members of 𝓖∩N. The set C may be outside N, but the r_u must be in N; this holds in all four uses.

**2.5 (e) (the Souslin tree). Correct.** T is Souslin in V', as 𝒵 is σ-closed.
1. If T' (closed downwards) is unbounded, some v_0 has its whole cone in T': otherwise the complement of T', which is closed upwards, is dense; a maximal antichain in it is countable, so all nodes above some level are outside T', and T' is bounded.
2. Forcing with T below v_0 over V' the sets C_v along the branch increase and are subsets of a countable set; w1 is kept, so they become constant. Some v_1>=v_0 decides from where on, and the value; each v>=v_1 lies on some branch. So C_v=C_{v_1} for all v>=v_1.
3. Δ={r' : some v>=v_1 has r'⊩v∈O} is open and dense, as O is dense. If some r_u∈Δ has stem t∪u, then u∈C_v for its v. So C(r,t,Δ)⊆C_{v_1}, and 2.3 gives acc(C_{v_1})∈𝓖, against v_1∈T'.
4. T'∈N is bounded below δ. For x∈T_δ take v<x in N above the bound; C_v∈N, so all y_j∈acc(C_v), and the r_u can be chosen in N. The nodes of T_δ and the names O∈N are countably many tasks.
So every maximal antichain of T with a name in N is contained in T_{<δ}.

**2.5 (a)-(d).**
* *(b) Laver property: correct.* If v⊂v', then C^{v'}⊆C^v, so the values v with acc(C^v)∈𝓖 form an infinite, finitely branching tree. Along a branch of q with nodes t_0,t_1,... the r at t_{k+1} decides f up to m(t_{k+1}) as f_{t_k}; so for m(t_k)<=n<m(t_{k+1}) we get f(n)=f_{t_k}(n), with m(t_k)<=n.
  Let the k-th value m(t) (k=0,1,...) be so large that c(n)>=k+1 for n>=m(t). All widths and all finite bounds are covered, so `LocalizesIn` holds for every class (read in Lean: `Class.lean`).
* *(c) almost bounding: correct*, and in the form of `AlmostBounding` (read): g is chosen before A. A quintuple of number e uses k∈A with k>=e, so the value is <=g(k). The numbers k increase along each branch.
* *(d) rows: correct.* The set W={k(u_m,m) : m<w} is in N and meets all rows, so it meets H. So e∈acc(C_H) for each e∈E, and the transfer applies. That H is closed under shrinking is not needed, so P satisfies the stronger `RowPreservingFor`.
* *From P to 𝒵*P.* 𝒵 adds no reals. So a condition E decides the real g in (c); N[𝓖] and N have the same reals for generic conditions, which gives (b) and (d). (Not said in the text.)

**R1. 2.6, the requirements on a guess** (PROVED HERE; replaces "if the guess satisfies the above").
Take the sets W^y_i regular open, with cl W^y_{i+1}⊆W^y_i. This is possible as X is regular. Let w(y,i)=W^y_i∩D. *Then e∈W^y_i iff w(e,k)⊆w(y,i) for some k*: if this inclusion holds, then W^e_k⊆cl(w(y,i))=cl W^y_i, so e is in the interior of cl W^y_i. So membership is given exactly, not only up to a shift of i, by the traces.
In W_λ the guess is a set Y with |Y|=aleph1, reals w(y,i), sets U_a⊆Y (a<w1), and an ordinal c. Write e∈N(y,i) for "w(e,k)⊆w(y,i) for some k". *Use 𝒵*P at λ iff in W_λ:*
1. the N(y,i) are a decreasing base at y of a topology on Y; the U_a are open and increasing with union Y, and no U_a is Y; for y∉U_c and finite a⊆w some w(y,i) misses a;
2. let 𝒞 be the least class of closed sets which contains all cl(E) for countable E⊆Y, all acc(C) for C⊆[w]^{<w}, and all Y\U_a, and is closed under countable intersections; then (F1) holds for decreasing sequences in 𝒞, and each non-small F∈𝒞 contains a countable E⊆Y\U_c with cl(E) not small.
The proofs in 2.1-2.5 use closed sets of 𝒞 only (cl(E)∩F, cl(E)\U_a, E(p), Y(s), and the intersections in (G1)), and 1, 2, CH and nothing else. So 𝒵*P has properties (a)-(e) at each stage where it is used, whether the guess is right or not.
*A right guess satisfies 1 and 2.* Let M be as in 2.6, Y=X∩M. Sequences of reals and countable subsets of λ in W_λ are in M. So each member of 𝒞 has the form F∩M with F∈M closed in X. As w1⊆M, F∩M⊆U_a iff F⊆U_a. (F1) and (F2) for the sets F hold in W, so the solutions E can be found in M, and they are in W_λ.
*B.* For a<w1 and n the real V_{a,n}∩D is in M, and each y∈Y\U_a has some w(y,i)⊆V_{a,n}. This is absolute, so the density argument of 2.2 works in W_λ, and B⊆*V_{a,n} for all a, n. An accumulation point of B in X would lie in no U_a.
*The restricted code is in W_λ:* by the aleph2-chain condition the code has a name of size aleph2, and for λ of cofinality w1 in a club its part for λ is a P_λ-name. Diamond guesses these names. Diamond on {λ<w2 : cf λ=w1} holds in L (from memory); it is not claimed from GCH.

**R2. 2.7, the bookkeeping** (PROVED HERE). `exists_book` may put tasks on the stages λ, and replacing Q_Y there by 𝒵*P could lose them. Take a book b' which has the value ∅ at limits and, at successors, takes each small value, ∅ included, cofinally often (move the values of b to successors). It satisfies the hypothesis `hbs` of `last_model`.
Let T use 𝒵*P at the good λ and Miller forcing, respectively the good families, at all other stages without a task. Then Q_Y is used for each task, unbounded, respectively unsplit, reals are added cofinally, and the λ are free.

**R3. Isomorphism condition** (PROVED HERE). "Size aleph1 and proper" gives it if the isomorphisms h:N≅N' fix the conditions. Countable subsets of λ need not be fixed. So transfer Y to w1 by a bijection in W_λ. Conditions (E,p) with E⊆w1 countable and p a real are dense (𝒵 adds no reals), are hereditarily countable, and are fixed by h (`IsoPair.fix`, read). Then h is the identity on the conditions in N, so N and N' contain the same conditions of this dense set, h[G∩N]=G∩N' there, and an N-generic condition is as required.

**The thirteen values.** Read in Lean: `CreatureModel/{Iteration,Model,Final}.lean`, `FiniteNorm/{Iterand,Alternate,AlternateModel}.lean`. The partner of the Q-set posets may be any iteration with the isomorphism condition, localization, small names, and rows (cell 9) or almost bounding (cell 4).
* *9 Q T:* Q-set, cov(M)=aleph1<non(M), 2^{aleph1}=c=aleph2 and s=b=aleph1 from `last_model`; d>aleph1 from the Miller stages; T from (e) and `souslin_iteration_of_step`.
* *4 Q T:* the same with b=aleph1 from (c), s=aleph2 from the good families, so d, non(M)>aleph1.
* In both: ~Z, ~C and ~Co from b=aleph1; ~Pa from d>aleph1; ~BN; ~X; ~E; ~O. With T also ~L, ~K. The two yaml entries agree with this.

*Consistency tests that I tried.* (i) P destroys the full spaces of part 4, which survive all posets satisfying 2.2(1) there; no conflict, since P treats only sets C⊆N with y_j∈acc(C), not arbitrary dense subsets of N∩P. (ii) CH and T refute N at the stages λ; no conflict, the later stages destroy the new spaces. (iii) WB and T refute N; the Q-set refutes WB.

## 3. Part 15, section 1: CH without a Souslin tree   (correct)
*Source:* I read the introduction, 7.1-7.3, the construction, and theorem 5 with its proof in the authors' version dated 23 May 2002 (people.math.sc.edu/nyikos/finalclosed.pdf), not the printed paper, and I did not check sections 3-6.
Theorem 5 there: consistently CH holds and each first countable, countably compact regular space is compact or contains a closed copy of w1. No bound on size or weight, no separability, no local compactness, no large cardinal; the ground model satisfies CH (GCH in the text of section 7).
*Against `UniverseProperty.N`* (`UniverseProperties/Definitions.lean`, read): all X : Type with `PerfectlyNormalSpace` and `CountablyCompactSpace` are compact; no separation axiom.
* Pass to the T0 quotient: it has the same lattice of open sets, so all three properties carry over in both directions, and it is T6, so regular Hausdorff (part 1, conventions).
* A closed point is a G_δ; in a countably compact regular space this gives a countable base (the library has this too, `Theorems/Separation.lean`).
* A copy of w1 is even automatically closed (countably compact in a first countable Hausdorff space). In w1 every open set containing all limit ordinals contains a final segment, by pressing down; so this closed set is not a G_δ.
So N holds with no further hypothesis. There is no Souslin tree by theorem S(b) of part 1 (CH and T refute N). CH and O determine all thirteen values, so the entry 'BN, O, N' is right.

## 4. Check 19, section 4: rows 7 Q T, 8 Q T, 8 Q S   (stands, with R4)
**The stronger tower.** Correct: c_δ is chosen before the g_i, and z_r>g_i(z_{r-1}) for i<=r is one more finite set of lower bounds. If (f_η)∈N, the reals of N in V are the f_η, η<δ; each function in N[c_δ] has a name coded by such a real. So (J_N) holds in V, there even for almost all n.

**Lemma 4.1, one step at a time.**
* *Q_Y: correct.* For fixed s the good σ are dense: treat the finitely many t:w(s)→2 in turn, extend σ and the condition, and remove the values on w(s). So s↦(p'(s),σ(s),i',m',value) is in N[c_δ]. The indices i' have a bound β∈N, since Cohen forcing is ccc.
  Let g(k) be the maximum of m', e_β(i') and the values, over s⊆k+1. It is in N[c_δ]. (J_N) gives n of the wanted parity with g(z_n)<z_{n+1}; then p'({z_0,...,z_n}) is undefined at all z_l, l>n, for large n (as in A.2: e_δ and e_β differ at finitely many i'), and the decided value at k=z_n is <z_{n+1}.
* *Cohen, and proper posets which add no reals: correct.* For Cohen forcing one works below each of the countably many conditions.
* *𝒵*P: correct.* {r' : (r',σ) decides ġ(k) for some σ⊇τ} is open and dense, so 15, 2.3 applies to C_{k,τ}. For fixed e∈E and i the choice k↦(u,σ,value) is in N[c_δ]; u, σ and the value are finite objects, so the condition r_u can be taken in N. As i is arbitrary, e∈acc(good u); the transfer gives all y_j. The set of good u is not in N, which 15, 2.4 allows.
* *Wide trees, without c_δ: correct*; the finite bound is a function in N. They keep T by the library (`PartitionForcing/Different/Wide.lean`, `supplies_wide_preservesSouslin`, read); check 19 does not mention this for 7 Q T.

**R4. Limits and the induction hypothesis** (PROVED HERE). Section 3 of check 19 uses "(n_i) is unbounded" and "T is Souslin", which hold for all N at once. (J_{N[G]}) is not shown for all N, only below suitable generic conditions. So the statement to prove by induction on γ is:
*(I_γ) Let β<γ, let N contain the iteration, γ, β and the tower, (J_N) in V. Let q∈P_β be N-generic and force (J_{N[G_β]}), and let ṗ be a P_β-name for a member of N∩P_γ with ṗ↾β∈G_β. Then some N-generic q'∈P_γ has q'↾β=q, and forces ṗ∈G_γ and (J_{N[G_γ]}).*
Successor: apply (I) up to the last stage, and then 4.1 there. Limit: take γ_k∈N cofinal in sup(N∩γ), γ_0=β; q_k and p_k as in section 3 of check 19, where q_{k+1} is given by (I_{γ_{k+1}}). So in V[G_{γ_k}] we have (J_{N[G_{γ_k}]}).
List the tasks: (ġ,m,parity), ġ∈N a name for P_γ×Cohen; names of dense open sets; the dense sets of N. For a task ġ the set of σ such that some r<=p_k, r∈N, r↾γ_k∈G_{γ_k}, has (r,σ) deciding ġ(j) is dense, so there is a function g∈N[G_{γ_k}][c_δ] of possible values with σ⊂c_δ. By (J) some n>m of the wanted parity has g(z_n)<z_{n+1}; let p_{k+1} be the condition used for j=z_n.
For a name of a dense open set choose r and σ⊂c_δ with r⊩[σ]⊆O. The limit is as wanted.
*Consequence.* (n_i) is unbounded in each V[G_β] (take N∋ġ and β=0), so by A.3 Q_Y is proper there for all N, as the iteration needs. T is handled separately, for all N, by section 3 of check 19. QED

**Theorem 4.2.** Correct.
* b=aleph1 from (n_i). *s=aleph1:* for infinite x∈N[G] let g(k) be the least element >=k of x; then x meets [z_n,z_{n+1}) for infinitely many even and infinitely many odd n. *non(M)=aleph1 in cell 8:* a meagre set coded in N[G] does not contain c_δ. cov(M)>aleph1 by the Cohen stages, so d>aleph1. In cell 7 wide trees make the old reals meagre (from the notes on cells 11 and 11P; not read again), so non(M)>aleph1.
* The Q-set is {A_j}: A.3 codes every Y⊆w1; each Y appears at a stage <w2. c=2^{aleph1}=aleph2.
* *8 Q S:* theorem 4.1 of part 3 asks for proper iterands with the aleph2-p.i.c., CH at the start and P(𝒳) at the stages of cofinality w1. All hold (conditions of Q_Y, and the tower below N∩w1, are hereditarily countable). P(𝒳) is totally proper and keeps (J). It gives N and SH. Part 15 is not used. Tasks for Y go to successor stages, as in R2.
* *8 Q T, 7 Q T:* 𝒵*P at the λ guessed by diamond, over V=L, with R1-R3. T survives.
The three yaml entries have the right thirteen values; 7 Q T has M, and 8 has ~M.

## 5. Check 19, section 5: no such tower in cells 4 and 9   (correct)
* h_{n+1}=h(h_n), with h(k)>k, is right: if h_{n+1}<φ(h_n) for almost all n, then h(m)<=h_{n+2}<φ(φ(m)) for m∈[h_n,h_{n+1}), so φ∘φ∈V_λ dominates h.
* An interval of 2^{v+1} consecutive positive integers has a member divisible by 2^v exactly. The number x_n takes all values of an interval with more than 2^{v+1} members, because at least 2^{v(k)+2} points of B_i in [h_n,h_{n+1}) are free; the other points of this interval and the missing points below h_n are finitely many and can be fixed first. The string ρ is then known, and θ(x_n) can be made σ_v with ρ⌢σ_v∈D. φ is in V_λ, as B_i and D are.
* *For cov(M)>aleph1:* CH holds in V_λ, so a function not dominated by V_λ appears at some later stage if d>aleph1 at the end, and the next Q_Y adds a real Cohen over V_λ. aleph1 meagre sets lie in some V_λ.
So 15, 2.7 is right to use the library's coding for 4 and 9.

## 6. Entries and times
Set to `checked: true` in `values-perfect-normality.yaml`: `closed-omega1-ch-notree`, `near-miller-splitting-qset-tree`, `near-miller-unsplit-qset-tree`, `tower-cohen-qset-notree`, `tower-cohen-qset-tree`, `tower-wide-cohen-qset-tree`.
Not checked: sections 3-5 of part 15; sections 3-6 of the paper of Eisworth and Nyikos; the proof of Conclusion 2 of Eisworth, Nyikos and Shelah. Nothing was compiled and no script was run on the values.

Reading began at 04:02:08 with part 15; check 19 was opened at 04:07:23; this file was first saved before 04:10:07 (`date`). No separate times for the sections.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
