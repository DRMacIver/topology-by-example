# Perfect normality, part 13: Q-sets, Souslin trees and N

N: each countably compact perfectly normal space is compact. T: a Souslin tree. Numbers like 4.4, 4.5 refer to `perfect-normality-10.md`, with the repairs of `perfect-normality-check-11.md`.
Labels: PROVED HERE (not yet read by a second reader), LEAD, from memory.

## (a) N holds in the row 3 Q T   (PROVED HERE)

**Theorem A.** *It is consistent that there are a Souslin tree and an uncountable Q-set, b=aleph1, s, cov(M)>aleph1, c=2^{aleph1}=aleph2, and N holds.* This is exactly the row 3 Q T.

*Idea.* The labels were needed because the coding was sigma-centred. Use instead the tower coding Q_Y of part 2, section 2. There it needed a guess s^δ which survives only in part of the models. Below a tower is built from CH for which the survival of the guess is *the same as* the unboundedness of one <*-increasing family of functions. So 4.5 can be used unchanged, with this family as B. No labels, no 4.4 for many families.

**A.1 The tower.** Assume CH. *There are infinite sets B_i⊆w and functions e_i:i→w, i<w1, such that*
1. e_i is finite-to-one, and e_i, e_j↾i differ at finitely many places, i<j;
2. (*) if i<j, z∈B_j and e_j(i)<=z, then z∈B_i. So B_j⊆*B_i;
3. A_i=B_i\B_{i+1} is infinite;
4. the functions n_i(k)=min(B_i\(k+1)) are unbounded. By 2 they are <=*-increasing; each is nondecreasing.

Proof. B_0=w. Given B_i take B_{i+1}⊆B_i with both parts infinite, e_{i+1}=e_i∪{(i,0)}. Let δ be a limit, δ_0<δ_1<... cofinal in it, δ_{-1}=0, and f_δ a function given by an enumeration of w^w in which each function occurs at some limit. Choose z_0<z_1<... by recursion. Let e_δ be max(e_{δ_r}, z_{r-1}+1) on [δ_{r-1},δ_r) (z_{-1}=-1).
On δ_r this differs from e_{δ_r} at finitely many places. Choose z_r∈B_{δ_r} with z_r>f_δ(z_{r-1}), z_r>z_{r-1} and z_r>=e_{δ_r}(i) for each of the finitely many i<δ_r with e_δ(i)<e_{δ_r}(i). Let B_δ={z_r}.
Then 1 holds for e_δ, since the value v occurs only in the finitely many pieces with z_{r-1}<v. For (*) let e_δ(i)<=z_r. If i>=δ_r then e_δ(i)>=z_r+1, which is false. So i<δ_r, and by the choice of z_r also e_{δ_r}(i)<=z_r. By (*) for δ_r, z_r∈B_i. Finally n_δ(z_{r-1})=z_r>f_δ(z_{r-1}) for all r>=1. QED

**A.2 Lemma (the guess comes free).** *Let V' be an extension of V with the same w1 in which (n_i) is unbounded. Let N be a countable elementary submodel of an H(θ) of V' containing the tower, δ=N∩w1, z_0<z_1<... the enumeration of B_δ. For each Φ∈N, Φ:[w]^{<w}→w1×w, there are infinitely many n such that for (i,m)=Φ({z_0,...,z_n}) we have i<δ, e_δ(i)<=z_{n+1} and m<z_{n+1}.*
Then z_l∈B_i\m for all l>n, by (*).
Proof. Let β∈N, β<w1, bound the first coordinates, and let g(k) be the largest of all numbers m and e_β(i) with (i,m)=Φ(s), s⊆k+1. So g∈N is nondecreasing. Some n_ξ, ξ∈N, is not <=*g, and n_ξ<=*n_δ, so n_δ(k)>g(k) for infinitely many k. If z_n<=k<z_{n+1}, then g(z_n)<=g(k)<z_{n+1}. (Infinitely many k give infinitely many n.) Moreover e_δ(i)=e_β(i) except for finitely many i<β, and these do not matter for large n. QED
*With a Souslin tree T of V'* (nodes at limit levels determined by their branches) and x∈T_δ the lemma holds for Φ∈N[b_x]: the branch b_x is N-generic for T, which adds no new functions with countable domain, so Φ∈N.

**A.3 The coding.** For Y⊆w1 a condition of Q_Y is a partial function p:w→2 which is undefined on B_i\m for some i, m, and such that for each j almost all values of p on A_j are 1 if j∈Y, 0 if j∉Y ("right"). Order: extension.

*In each V' as in A.2: Q_Y is proper, keeps (n_i) unbounded and keeps T Souslin.*
Proof. Let p∈N, p undefined on B_i\m. Take n_0 with z_l>=max(m,e_δ(i)) for l>n_0; then p is undefined at these z_l. Build p=p_0>=p_1>=... in N and n_0<n_1<..., each p_k undefined at all z_l, l>n_0. Step k:
(i) *Right values.* For the first k members j of an enumeration of δ, B_δ∩A_j is finite, as B_δ⊆*B_{j+1}. Give p_k the right value at all points of A_j where it is undefined, except at a finite set containing B_δ∩A_j. The result is in N, and it is still undefined on almost all of some B_{i'}, i'>j.
(ii) *A task.* For a finite s let w(s)=s\(z_{n_0}+1). In N choose for each s, for which p_k is undefined on w(s), an extension p'(s) of p_k, undefined on w(s), such that p'(s)∪t has done the task for *each* t:w(s)→2 (treat the t one after the other, always removing the values on w(s)). Tasks:
 * a dense set E∈N: p'(s)∪t∈E;
 * a name ġ∈N of a function: p'(s)∪t decides ġ(max s);
 * a name Ḋ∈N of a dense open subset of T and x∈T_δ: some y∈b_x with p'(s)∪t forcing y∈Ḋ. Such y exist, because the set of y for which some extension works is dense and in N, and b_x is generic; as Ḋ is open one goes up along b_x.
Let Φ(s)=(i',m') with p'(s) undefined on B_{i'}\m', and in the second case m' also larger than all decided values. Φ∈N, in the third case Φ∈N[b_x]. A.2 gives n>n_k, and we put p_{k+1}=p'({z_0,...,z_n}), n_{k+1}=n. It is undefined at z_l also for l>n.
Let q=∪p_k. It is undefined on almost all of B_δ. On A_j, j<δ, it has almost everywhere right values by (i). For j>=δ, A_j⊆*B_δ, so q has finitely many values on A_j. So q∈Q_Y. Below q the generic function has some restriction t to w(s_n), and extends p_{k+1}∪t, a condition in N which has done the task. So q is N-generic; it forces ġ(z_n)<z_{n+1}=n_δ(z_n) for infinitely many n; and it forces that every x∈T_δ has a predecessor in Ḋ.
Since p, ġ, Ḋ were arbitrary, no name bounds (n_i), and every antichain of T in the extension is countable. QED

*The Q-set.* The generic f:w→2 is total and right on each A_j up to a finite set ((i) gives density). So {A_j : j∈Y}={A_j : A_j\k⊆f^{-1}(1) for some k}, an F_sigma relative to {A_j : j<w1}, and likewise the complement. If all Y are treated, {A_j} is an uncountable Q-set.

**A.4 The iteration.** Ground V=L (GCH, diamond on {λ<w2 : cf λ=w1}, a Souslin tree T). B=(n_i) from A.1. Iterate w2 times *with countable supports*:
* λ of cofinality w1: diamond guesses names of v and Σ, and we use M(G) as in 4.5, 4.6 for B, if the hypotheses hold in V_λ; otherwise M(G) for an ultrafilter G which keeps B unbounded (4.5 with the promises only);
* all other stages: Q_Y with bookkeeping for the subsets of w1, and Cohen forcing.
*Preservation.* All iterands are proper, keep B unbounded and keep T (M(G) is sigma-centred). So do countable support limits. For T this is a known theorem (Miyamoto; from memory; the library has it for its towers). For B at a limit α of cofinality w: let γ_k∈N be cofinal in sup(N∩α). In V[G_{γ_k}] the family is unbounded, so A.2 holds for N[G_{γ_k}]. Given a tail condition p_k and a name ġ, let g(j)∈N[G_{γ_k}] be a value of ġ(j) forced by some extension r_j of p_k. There are infinitely many j∈B_δ with g(j)<n_δ(j); take such j>k and p_{k+1}=r_j.
The limit of the usual fusion is N-generic and forces ġ(j)<n_δ(j) infinitely often. At cofinality >w new reals do not appear.
*Reflection.* The iterands have size aleph1 at stages with CH, so CH holds at all stages <w2, the aleph2-chain condition holds, and each real appears before w2. P_λ has a dense set of size aleph1 for λ<w2, so names of sets of reals are coded by subsets of w2, and diamond applies as in 4.6. For λ of cofinality w1 the reals of V_λ appear before λ. This is all that 4.6 uses about supports. 4.2-4.4 use only that B is <=*-increasing and unbounded.
*Values.* b=aleph1 by B; hence t=aleph1, no Borel conjecture, no MA(aleph1). s>aleph1: M(G) adds an unsplit real. cov(M)>aleph1 by the Cohen reals; so d, non(M)>aleph1 (non(M)>=s) and there is no partition of [0,1] into aleph1 closed sets. c=2^{aleph1}=aleph2, and T, and the Q-set.
*N* as in 4.6: a counterexample of the last model has its v guessed at a suitable λ, and the generic set of M(G) is infinite and almost contained in all v_{a,n}. QED

*Remarks.* 1. A.1-A.3 also replace the repair 2.1 of check-4 and E1 of check-5 (properness and the relative iteration theorem for Q_Y in cells 3 and 7 for a single class): with this tower Q_Y is proper in every extension in which (n_i) is unbounded. Statements that need the parity of n (s=aleph1) are not covered.
2. Values to be entered after a check: 3 Q T, N +. With `guess-qset-large-splitting-tree` (N -) this row has both values.

## (b) Do N and a Souslin tree give an uncountable Q-set?   NOT SETTLED

**Part 11, 1.1-1.4, read as a hostile reader first: correct.** Points looked at: in 1.1 the recursion has countably many stages below γ, so b↦g_b|γ is Borel, and only the implication "B uncaught ⇒ B∩O^{g(γ)} finite, B∩O^{1-g(γ)} infinite" is used; 1.2(c) needs uniform hyperarithmetical decoding of the sequence [b∈A_{wξ+n}], which is available; in 1.2(d) the restriction s' decides ρ(β) for all β<=γ, since "b|ρ decides c_β" is evaluated in W; 1.4(f) needs the base posets in the ground model, as stated. For 1.4(g) I did not read MHD.

### b.1 What N and T do give   (PROVED HERE)
By 1.1 of part 11 they give a sequence (A_γ) of Borel sets such that each g:w1→2 is γ↦[b∈A_γ] for some real b. **Proposition.** *If, for some α<w1, uncountably many of the A_γ are Sigma^0_α, there is a set of reals of size aleph1 all of whose subsets are relatively Sigma^0_α; for α=2 this is a Q-set. Conversely such a set gives such a sequence.*
Proof. Let U be a universal Sigma^0_α set and A_γ={b : (c_γ,b)∈U} for γ∈I, I uncountable. The c_γ are different, since any two A_γ are separated by some b. For J⊆I take b with [b∈A_γ]=1 exactly for γ∈J; then {c : (c,b)∈U} is Sigma^0_α and cuts J out of {c_γ}. Conversely, given {x_γ}, let A_γ be the set of codes b of Sigma^0_α sets containing x_γ. QED
*Warning.* The orders of the A_γ of 1.1 come from a recursion of length γ. They may be unbounded in w1 with only countably many below each α; there is no pigeonhole principle here. So I do **not** get a Q_α-set from N and T. To answer the question positively one would have to bring the orders down to 2 on an uncountable set.

### b.2 One stage cannot be forced to code a generic subset   (PROVED HERE)
*Setting.* V satisfies CH, Y={y_ε : ε<w1}∈V are different reals, g:w1→2 is generic over V for countable conditions. In V[g] let X be a counterexample to N with U_a, D=w, Z, V_{a,n}, H as in 7.1 of part 9b, and assume
(cpt) *closed subsets of Z contained in one U_a are compact* (true for the sub-Ostaszewski spaces made from trees).
Let 𝒳 be a countable set of pairs (t,e), t⊆D finite, e⊆2^w open. "t excludes y" means (t,e)∈𝒳 for some e∋y. E⊆D is *free for y* if no t⊆E excludes y. (For a name Ċ of a closed set and a stem s take the t such that a condition with stem s∪t forces y∉Ċ, as in 4.5. If (s,E) forces y∈Ċ, then E is free for y.)
Let A∈H. Say that ε is *realisable* if some E∈H, E⊆A, is free for y_ε, and *excludable* if there is a true state (A',(𝒯_k)), A'⊆A, with all members of all 𝒯_k excluding y_ε. By 4.4 (with 𝒳_k the sets t⊆D\k which exclude y_ε) each ε is realisable or excludable, perhaps both.

**Theorem B.** *If all but countably many ε with g(ε)=0 are not realisable, then all but countably many ε with g(ε)=1 are excludable.*
Proof. Suppose the set Y' of all ε with g(ε)=1 that are not excludable is uncountable.
*Blocking points.* ε is blocked at z∈Z if for every neighbourhood W of z and all k, r each partition of A∩W\k into r sets has a member which is not free for y_ε. Let Z* be the set of z at which all but countably many ε∈Y' are blocked. *Z* is contained in some U_{a*}*: otherwise, by the HS property of right-separated sequences, a countable S={s_j}⊆Z* has closure in no U_a. Some ε∈Y' is blocked at all s_j. Let W^j_n be bases. By compactness of the space of partitions there are finite sets 𝒯_k of sets t⊆D\k which exclude y_ε, such that for j,n<=k every partition of A∩W^j_n\k into at most k sets has a member containing some t∈𝒯_k.
So (A,(𝒯_k)) is good at every s_j, it is a true state, and ε is excludable. Contradiction.
*Two worlds.* Let g|δ decide A, 𝒳, a*, the sets v_{a*,n}=V_{a*,n}∩D and a bound θ<w1 for the exceptions in the hypothesis, and force all this. Let ε>δ,θ and let g1⊇g|δ be generic with ε∈Y'. Let g0 differ from g1 only at ε. Then V[g0]=V[g1], both have the reals of V, but they give two spaces X^0, X^1 with coideals H^0, H^1. A, 𝒳, a* and v_{a*,n} are the same.
In world 1 ε is not excludable, so there is E∈H^1, E⊆A, free for y_ε; by (P) we may take E⊆*v_{a*,n} for all n. In world 0 g0(ε)=0 and ε>θ, so E∉H^0, and the closure K of E in X^0 is compact by (cpt).
There is z∈K∩Z such that E∩W∈H^1 for all neighbourhoods W of z in X^0: otherwise finitely many sets not in H^1 cover E. By (P) for H^1 there is E'∈H^1, E'⊆E, which converges to z in X^0. Since E'⊆*v_{a*,n} for all n, z is in all cl V_{a*,n}, so z∉U_{a*} in X^0.
Let S be the set of ε' such that for some k, r E'\k is a union of r sets free for y_ε'. S∈V, since E',𝒳∈V. If ε'∈S, ε'>θ, g1(ε')=0, then one of the r sets is in H^1, and ε' is realisable in world 1, against the hypothesis. As g1 is generic, S is countable.
If ε'∉S, then ε' is blocked at z in X^0: E' is almost contained in each W, and subsets of free sets are free. So z∈Z* in world 0, and z∈U_{a*}. Contradiction. QED

**Corollary (why the direct proof failed).** *Let p_ε⊆D, ε<w1, be in V. Then no space X∈V[g] as above is such that for each ε the side p_ε^{1-g(ε)} (p^1=p, p^0=D\p) has compact closure.* Take 𝒳={({d},{y : d∉p(y)})} with y_ε=p_ε, A=D: ε with g(ε)=0 is not realisable, ε with g(ε)=1 is not excludable.
So the sets O^0_γ, O^1_γ of theorem 2.1 of part 10 *cannot* be chosen on D independently of g, by any construction from CH and a Souslin tree (such a tree stays Souslin in V[g], as the poset is sigma-closed). The failure in part 10, section 5(ii), is no accident. The same holds if the p_ε depend on finitely many, fixed values of g.

### b.3 Lead for a model, and where it breaks
*Preserved property.* (L^n): if a closed C⊆(2^w)^n contains uncountably many pairwise disjoint n-tuples from Y whose colours under g form one pattern, it does so for every pattern. A generic g has it over V. (L^1) for each uncountable Y (with some g) excludes uncountable Q-sets: one of the closed parts of an F_sigma set which cuts out {y_ε : g(ε)=1} would contain uncountably many points of colour 1 and none of colour 0.
*Bookkeeping.* Diamond guesses the sets Y as well, so at a stage only aleph1 pairs (Y,g) are to be treated. The poset is M(G), G⊇F(v), built as in 4.5. For a name (s,Ċ) at a state σ:
(i) if below every state uncountably many y_ε of colour 0 are realisable, realise new ones at aleph1 later steps; (ii) otherwise pass to σ such that almost none is. If below some state only countably many of colour 1 are realisable, take it; (iii) otherwise all but countably many of colour 1 must be excluded, *without* realising others by accident.
*For (iii):* put at once one *labelled* promise for all labels F∈[Y\θ]^{<w}: finite 𝒯_k such that for each F almost all k are good. For one F the first f_F(k) members of a list suffice; a real d which dominates the model with Y and σ gives one 𝒯_k={first d(k) members} for all F. In the same way chunks for all labels can be chosen in the limit step 4.2. So this is a plan for rows with **b>aleph1** (1, 5, 2B, 6B), not for 3.
*Exact points of failure.*
1. *Two worlds after later iterands.* Theorem B compares g with a flip g'. At a later stage λ the iterands (ultrafilters, families v) depend on g, so the worlds have different reals, and E', W cannot be moved from one to the other. (L^n) replaces genericity in the countability of S, but I found no replacement for the flip. That (L^1) alone is not enough is shown by the spaces X_g of 2.1 with y_γ a code of (O^0_γ,O^1_γ): there the uncaught B cuts out g by an F_sigma set, for every g; and under CH one can choose g(γ), given g|γ and so y_γ, such that (L^1) holds.
2. *Old promises.* Theorem B is for a state without promises. With promises, a set that is "not true" in world 0 need not have compact closure, and the point z is lost.
3. *Labels from several pairs.* If Y'={(y_ε,g(ε))}, the labels of Y' in an old promise know the colours of Y, and (L^n) fails for mixed tuples.
4. (cpt) for arbitrary counterexamples.

*Partial remedies, all LEADS.*
* For 1: index the iterands by the orbit of g under finite changes: at a stage use, for every g' in the orbit, the poset M(G_{g'}) for the family v[g'] given by the same name, and take the finite-support product. The model then does not depend on the choice of g in its orbit. *This does not suffice:* the reals A, 𝒳 and v_{a*,n} are given by names which use the generic sets with index g, and in the other world the same names use those with index g'. So the two worlds share the model but not these reals, and theorem B needs both.
* For 3: keep only one pair (Y_0,g_0), and add for each uncountable set Y a continuous injection of an uncountable part of Y_0, with both colours uncountable, into Y. An uncountable Q-set Y would then make this part of Y_0 a Q-set. The posets are of the kind used for isomorphisms of aleph1-dense sets of reals (Baumgartner; Abraham, Rubin and Shelah; from memory). Not done: that they keep (L^n) for (Y_0,g_0) and T.
* For 2: avoid promises by passing to a set E∈H all of whose infinite subsets fail to be free for y_ε. *Fails:* being blocked at z does not give such a set. For a graph on w with infinite chromatic number and no infinite complete subgraph, with t the edges, each finite partition has a part that is not free, but each infinite set contains an infinite free set.
  Second attempt: a generic ultrafilter of sets which are true in world 1. If it has no limit in X^0, one can remove neighbourhoods of a countable dense set of points of Z\U_a at once, but not of all points, since Z\U_a is not Lindelöf.

**Point 2 disappears for names which speak about single points (PROVED HERE).** Let every t in 𝒳 be a single point, so that ε is given by p_ε⊆D (free means: contained in p_ε), and q_ε=D\p_ε. An older promise is then simply a set in the filter. So let 𝒬∈V be a family of subsets of D closed under finite intersections, and H'={E : E∩q∈H for all q∈𝒬}. (0) holds for H' if D∈H'. Assume (P) for H'.
*Theorem B holds with H' for H, where "excludable" now means q_ε∩A∈H'.* Proof. As before, with these changes. If E∈H'^1 is not in H'^0, some E∩q is not in H^0; replace E by E∩q, which is in H'^1 and has compact closure in X^0. Find z and E'∈H'^1 as before. Let S be the set of ε' such that E'∩q∩q_{ε'} is finite for some q∈𝒬; S∈V. For ε'∈S the set E'∩q is in H'^1 and almost contained in p_{ε'}, so S is countable.
For ε'∉S each q∩q_{ε'}∩A∩W is infinite, W a neighbourhood of z in X^0. Let Z* be the set of z with this property for all but countably many ε'∈Y'. If a countable S'⊆Z* had closure in no U_a, some ε'∈Y' would have q∩q_{ε'}∩A∈H for all q∈𝒬, and be excludable. So Z*⊆U_{a*}, a contradiction as before. QED
*Where this points (LEAD):* use posets L(𝒰) of trees, with successor sets in an ultrafilter 𝒰⊇F(v), in place of M(G). There each step of a stem concerns single points: s excludes y with rank α if the set of d such that s⌢d excludes y with smaller rank is in 𝒰. *Attempt with trees whose successor sets are in H:* a tree which forces y_ε∈Ċ in world 1 has a node whose successor set E is not in H^0, so z and E' are found as before. *Failure:* the set S, "for many d∈E' there is a tree above s⌢d which forces y_{ε'}∈Ċ", now refers to H^1. It is in V[g1] and not in V, so genericity of g1 says nothing about it. Only exclusion in one step (rank 1) is absolute.

**Theorem B without two worlds (PROVED HERE).** For point 1 one can say exactly what has to be preserved, and it speaks about (Y,g) only, not about X. For a real r=(𝒳,A,(v_n)) let Φ_r be the set of ε for which there are a selective coideal 𝒦 on D (with (0), (P)) and E∈𝒦, E⊆A, free for y_ε, such that for each E'∈𝒦 with E'⊆A
 (1) E'∩v_n∈𝒦 for all n; (2) S(E') is countable, where S(E') is the set of ε' such that for some k, r' E'\k is a union of r' sets free for y_{ε'}.
*(Def): if Φ_r contains uncountably many ε with g(ε)=1, it contains uncountably many with g(ε)=0.*
*In any model in which (L^1) and (Def) hold for (Y,g), theorem B holds for every X with (cpt).* Proof. Let Y' be uncountable, Z*⊆U_{a*} as before, and v_n=V_{a*,n}∩D. For E'∈H, E'⊆A, the set S(E') contains only countably many ε' of colour 0, by the hypothesis and (0) for H. S(E') is a countable union of sets cut out by closed sets, by compactness of the space of partitions, so by (L^1) it is countable. So 𝒦=H shows Y'⊆Φ_r.
By (Def) some ε of colour 0, which is not realisable, is in Φ_r, by 𝒦 and E. So E∉H, and E has compact closure. By (0) and (P) for 𝒦 there are z and E'∈𝒦, E'⊆E, converging to z; as E' can be taken almost contained in all v_n by (1) and (P), z∉U_{a*}. By (2) all but countably many ε' are blocked at z, so z∈Z*. Contradiction. QED
*So the main open step for a model is:* do the iterands keep (Def), or can the ultrafilters be chosen so that they do? Φ_r is a union of aleph1 closed sets, which (L^n) does not control. I have no proof.

### b.4 Table
Clock readings by `date`: start 03:35:48 (the end of (a)), then 03:38:53, 03:45:12, 03:47:23, 03:53:57, 03:54:56, 03:55:49, 03:56:49, 03:57:49, 03:58:23, end 03:58:57. The approaches overlapped, so the minutes of single approaches are rough.

| Direction | Approach | Time | Point of failure |
|---|---|---|---|
| N, T give a Q-set | sets p_ε chosen in advance, compactified according to g; branches of T as the only undecided points | 03:35-03:45, with the next line but one | impossible for generic g: corollary of theorem B |
| N, T give a Q-set | bring the orders of the sets A_γ of 1.1 down to 2 | about 3 min | orders come from a recursion of length γ and may be unbounded; a real giving g↾γ from y_γ in an F_sigma way is a uniformisation property which N does not obviously give |
| no Q-set | one stage: is a two-sided coding of a generic g forced? | 03:38-03:54 | solved for a state without promises: theorem B (with (cpt)) |
| no Q-set | iterate it: property (L^n), labelled promises with a dominating real, rows with b>aleph1 | 03:45-03:58 | b.3, points 1 to 4; the first is the main one |
| no Q-set | orbit of g; one pair and injections; L(𝒰) and ranks | 03:55-end | LEADS in b.3, each with its missing step |
| no Q-set | Miller's posets for Q_α-sets (part 11) | not tried | the rank argument would have to be proved for L(H(v)) and M(G) |
| no Q-set | generic subsets of w1 added late, or independent of the iteration | 1 min | give WB, so N fails by 1.1 |

**The 30 minutes asked for (b) were not reached** (see the clock). (b) is not settled in either direction. This is one session by one worker and no basis for calling the question open.
No web search was made for this part. Nothing was compiled.

## Times
(a): 03:27:31 to 03:35:48, reading of the library included. (b): 03:35:48 to 03:58:57.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
