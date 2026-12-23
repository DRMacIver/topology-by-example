# Perfect normality: the unsettled values

This continues `perfect-normality.md`, whose notation, labels and section numbers (written there §7, §12, …) are used here. L, N, K are the three properties. T and S mean "there is a Souslin tree" and "there is none".
**2.1, 2.3, 2.4, 3.1-3.3, 5.1, 5.2 and 6.1 were confirmed by a second reader (`perfect-normality-check-4.md`), after repairs which are worked in here.** The text builds on §7, §8 and §12, which a referee has confirmed (`perfect-normality-check-3.md`). Nothing is in Lean. Nothing is proposed as an open problem.

## 1. A stronger guess, and posets which keep it   (PROVED HERE; for the parts confirmed by a second reader see the top)

*The ground model V* satisfies CH and ◇* (true in L): there are countable families 𝒜_δ, δ<w1, such that for every A⊆w1 there is a club of δ with A∩δ∈𝒜_δ. We fix in V, for each limit of limits δ, a sequence s^δ=(H_0,z_0,H_1,z_1,…) with
* H_n finite subsets of δ, increasing, with union δ, and z_n<w, with z_{n+1}>max(H_{n+1}∩w), z_n;
* if F is one of the countably many functions coded in 𝒜_δ, defined on finite sequences and with finite subsets of w1 as values, then F(s^δ|n)⊆H_{n+1} for almost all n. Here s|n=(H_0,z_0,…,H_n,z_n).

Such H are chosen by recursion on n. Any function F∈V is coded by a subset of w1. If N is a countable elementary submodel of some H(θ) of an extension with the same w1, containing the data, and δ=N∩w1, then δ is in the club for each F∈N∩V. So this holds for *all* such N, not only for stationarily many.
**Definition.** δ=N∩w1 *escapes* N if for every F∈N, a function from finite sequences to finite subsets of w1, F(s^δ|n)⊆H_{n+1} for infinitely many n. It escapes *with parity* if this occurs for infinitely many even n and infinitely many odd n.
A poset P *keeps the guess* (it is not assumed to be proper) if for N∋P, p∈P∩N, and δ escaping N, some N-generic q≤p forces that δ escapes N[G]; similarly with parity.

**Lemma 1.1.** Let P_α be a CS iteration over V whose iterands are forced to keep the guess. Let N∈V be countable elementary with P_α∈N, β<α in N, q∈P_β N-generic and forcing that δ escapes N[G_β], and p a P_β-name in N for a condition of P_α with p|β∈G_β. Then there is an N-generic r∈P_α, r|β=q, below p, which forces that δ escapes N[G_α]. (With parity too.)
Proof (referee). Successors: apply the definition to N[G_γ] and the iterand. Limits: take γ_k∈N cofinal in sup(N∩α). In V[G_{γ_k}] the current tail condition is in N[G_{γ_k}], and Φ(s), a value of F(s) forced by some extension of it, is a function in N[G_{γ_k}]. So some n beyond m has Φ(s^δ|n)⊆H_{n+1}; use the extension for s^δ|n. QED
*So P_α is proper over V*, since every N∈V escapes for β=0. This gives the preservation of w1, small dense sets below w2, and the aleph2-chain condition. It does **not** follow that an iterand is proper in V[G_β]: in an extension the submodels which δ escapes need not contain a club.

**Lemma 1.2 (consequences).** Let W be the last model of such an iteration.
(a) b=aleph1. For a real f∈N take F(s|n)={f(n)}. So f(n)≤max(H_{n+1}∩w) infinitely often, and these aleph1 functions are unbounded.
(b) With parity, s=aleph1. Let a_δ be the union of the intervals (max(H_n∩w), max(H_{n+1}∩w)] with n even. For infinite x⊆w in N let F(s|n)={the least element of x above max(H_n∩w)}. So a_δ splits x.
(c) If X is built as in §12 from this guess and a Souslin tree S∈V, and S is Souslin in W, then N fails in W.

**Lemma 1.3.** These posets keep the guess with parity: Cohen, Sacks and Miller forcing, the partition posets, wide trees. The poset with big families keeps it without parity.
Proof. The arguments of §12 use only that finitely many values are decided in each step, and n can be taken of either parity. For Cohen forcing: for each condition p the function s ↦ {a value of F(s) forced by some extension of p} is in N, so all conditions force that δ escapes N[G].
For big families one step treats one n, and a generic sequence may omit the steps for the odd n. (It has to be so, because the poset adds an unsplit real.) QED

## 2. The coding posets   (PROVED HERE; for the parts confirmed by a second reader see the top)

*The tower.* In V build B_i⊆w, i<w1, decreasing modulo finite sets, together with the guesses. For δ a limit of limits let B_δ={z_n : n<w}, where z_n is chosen in ∩{B_i : i∈H_n}, which is infinite. So **for i∈H_n all z_l with l≥n are in B_i.** At other indices take any infinite B_{i+1}⊆B_i with B_i\B_{i+1} infinite. Put A_i=B_i\B_{i+1}.
For Y⊆w1 a condition of Q_Y is a partial function f:w→2, undefined on almost all of some B_i, such that for each j<w1 almost all values on A_j are 1 if j∈Y and 0 if not ("right").

**Theorem 2.1.** Q_Y keeps the guess, with parity, in every extension with the same w1. *The extension need not be bounding over V*, and Q_Y is not claimed to be proper there.
Proof. Let N, δ and p∈N be given, p undefined on B_i\m, i<δ. Choose n_0 with i∈H_{n_0} and z_l>m for l>n_0. We build p=p_0≥p_1≥… in N and n_0<n_1<…, such that p_k is undefined at all z_l, l>n_0.
Let p_k, n_k be given, and a task: a name F∈N as in the definition, or a dense set in N. For a sequence s=(H_0,z_0,…,H_n,z_n) with n>n_k let w(s)={z_l : n_0<l≤n}. If p_k is undefined on w(s), extend it, without values on w(s), so that for each of the finitely many assignments on w(s) the function with this assignment
decides F(s) (or is in the dense set). Let i'(s), m'(s) be such that the result p'(s) is undefined on B_{i'}\m'. Let Φ(s) be the finite set consisting of i'(s), m'(s) and all elements of the decided values of F(s). A function like this is in N. So there is n>n_k, of the parity we want, with Φ(s^δ|n)⊆H_{n+1}.
Then z_{n+1}>m', and z_l∈B_{i'} for all l>n. So p'(s^δ|n) is undefined at z_l for all l>n_0. Put n_{k+1}=n.
*Right values.* For the first k members j of an enumeration of δ do the following before the extension: when j+1∈H_{n_k}, define p_k on A_j wherever it is undefined with the right value, except on a finite set containing all z_l∈A_j. This is possible in N, since z_l∈B_{j+1} for l≥n_k, so only finitely many z_l are in A_j. The result is still undefined on almost all of a B_{i'}.
After this only finitely many values on A_j can become wrong.
*The limit.* q=∪p_k is undefined at z_l, l>n_0, so on almost all of B_δ. For j<δ almost all its values on A_j are right. For j≥δ, A_j is almost contained in B_δ, so q has finitely many values there. So q∈Q_Y. An extension of q in the generic filter has an assignment on w(s^δ|n_{k+1}), which with p_{k+1} decides F(s^δ|n_{k+1})⊆H_{n_{k+1}+1}. QED

So the tower needs the gaps only at the places given by the guess. Generic functions for the Q_Y, Y⊆w1, make {A_i : i<w1} a Q-set, as in the notes.

**Lemma 2.2 (Souslin trees).** Let S∈V be a Souslin tree whose nodes at level δ are determined by their branches. Strengthen the guess: functions F with an additional parameter x∈S_δ, F(s,b_x), where F is computed in N[b_x], are among the countably many functions treated at δ. Say that δ escapes N *with S* if for each x∈S_δ the branch b_x is generic over N and δ escapes N[b_x].
All posets above keep this. So S is Souslin in the last model.
Proof. In each step replace "a condition p' decides F(s)" by "a pair (p',y), y∈b_x, decides F(s)". For given p and s the set of y which occur in such pairs is dense in S, so b_x meets it. The function which gives the values is in N[b_x]. For finitely many assignments or cones do this successively. The arguments on good nodes of wide trees and on big families concern sets of
finite objects, and S adds no reals, so they hold in N[b_x]. There are countably many x, treated in turn. If a name D in N gives a dense open subset of S, the same step finds y∈b_x and p' forcing y∈D. So b_x is generic over N[G], for all x∈S_δ, and S is Souslin. QED

**Theorem 2.3. N fails in universes with these rows, all with a Souslin tree and an uncountable Q-set.** Iterate w2 times with countable supports over V, with bookkeeping for the subsets of w1:
* *cell 12, Q T*: Q_Y and the partition posets; *cell 11, Q T*: the same with wide trees;
* *cell 7, Q T*: Q_Y, Cohen forcing and wide trees. Here cov(M) and non(M) are >aleph1 and s=b=aleph1 by 1.2;
* *cell 3, Q T*: Q_Y, Cohen forcing and the poset with big families. Here s, cov(M)>aleph1, so non(M)>aleph1, and b=aleph1.
In cells 11 and 12 the iterands are bounding over V: for Q_Y in a bounding extension of V this is the proof in the notes, as B_i may be chosen with fast gaps also at the other indices. The iterands have size aleph1 at stages where CH holds, so the last model has c=2^{aleph1}=aleph2. QED

In cell 12 we also need non(M)=aleph1. This is the slalom property of the coding posets and the partition posets, as in the notes (LEAN for the library's tower: `supplies_task_slalom`); it uses only that the gaps of the B_i outgrow each function of V.

**Theorem 2.4. N fails in universes with the rows "cell 11P, Q T" and "cell 12P, Q T".** Here a partition must survive, and the library's preservation property for *lines* does the whole work.
*What the library proves.* (LEAN, statements read: `PartitionTight/OneStep.lean`, `preservesLines_codePoset`, `preservesLines_sacksPoset`, `supplies_wide_preservesLines`, `preservesLines_of_totallyProper`, and `PartitionTight/Iterate.lean` for iterations with countable supports.) Let C=(C_b), b∈Ω, |Ω|=aleph1, be a family of closed subsets of 2^w. A line for N consists of indices b_j∈Ω, marks (which form the row B_δ of the tower) and bounds h_j.
`Fast` says: every positive tree in N meets the line above some node. **These theorems hold for an arbitrary family C; that C is a partition is not used.** For y∈2^w outside all C_b the nodes whose labels contain an initial segment of y form a positive tree (`positive_nodesOf`). So
(E) if N[G] has the property `Fast` and y∈N[G] is in no C_b, then for almost all j some initial segment s of y of code ≤h_j is not an initial segment of any point of C_{b_j}.
*The family.* Fix different c_γ∈2^w, γ<w1, and the enumerations e_γ of Y_γ in type w. Points of 2^w are read as (i,y) with a first bit i. For K compact open in X and γ<w1 let E_{γ,K} be the closed set of all (1,c_γ,a) with a⊆w and e_γ^{-1}[a]⊆K. The family C consists of these sets and of the pieces of the partition, which we take inside the set of points with first bit 0.
We construct C, the tower and X by one recursion. At a limit of limits δ the space Y_δ and all C_b with b<δ are given. Choose an exhaustion (K_n) of Y_δ by compact open sets and an enumeration (γ_i) of the limits below δ. Choose the line for δ as in the notes (`PartitionTight/Ground.lean`), with an order of indices in which each index below δ occurs infinitely often and which has different places j(n,i), i≤n, with the index of (γ_i,K_n).
This gives the bounds h_j, the row B_δ and the new pieces. Let h(n) be the maximum of h_{j(n,i)}, i≤n, and let E_δ be the set of x such that for some n and i≤n, x∈Y_{γ_i}\K_n and e_{γ_i}(x)≤h(n). It meets each K_m in a finite set. Add level δ to X as in §12.
*In the last model W.* Iterate as in the library for these rows. All iterands preserve lines, so the partition survives, and S is Souslin in W (LEAN for the library's towers: `supplies_task_preservesSouslin`, `supplies_wide_preservesSouslin`, stated for every tower). By §7 uncountable sets have co-countable closure.
Let D⊆Y_γ, D∈W, be infinite without accumulation points. No compact set contains D. So y=(1,c_γ,e_γ[D]) is in no member of C: it differs from the points of E_{γ',K}, γ'≠γ, in the part c_γ, and from the pieces in the first bit. Take N∋D,X,C with the property `Fast` for the line at δ=N∩w1, and i with γ=γ_i. By (E), for almost all n some initial segment of y of code ≤h(n) excludes y from E_{γ,K_n}.
This means that a point x∈D\K_n has e_γ(x)≤h(n). So E_δ∩D contains a point outside K_n for almost all n, and is infinite. By §12 D has an accumulation point. So X is countably compact, perfectly normal and not compact. QED

**Corollary 2.5. In all rows of cells 11P and 12P, with or without a Souslin tree, there is a model with a space X of this kind that is countably compact**, since R and Souslin trees are totally proper and preserve lines. Without a Souslin tree only the *uncountable* sets are uncontrolled, see section 5. It gives no value there.

**Cells 4 and 9, Q T: what is missing.** By the remark in 2.1 one could try Q_Y with Miller forcing. But Q_Y *adds Cohen reals after an unbounded real*, as far as I can see: let I_k be intervals that contain more than k points of every B_i for infinitely many k, and φ_k a function on 2^{I_k} which takes all values <k on each set of functions given by fixing the values outside k points.
The values φ_k(f|I_k) agree infinitely often with every given function, and two such steps give a Cohen real. Then cov(M)>aleph1, so this gives cell 3, 7 or 8 only. So one needs the poset of trees with large norms.
Its fusion in N must also control the points x_ξ, ξ≥δ, which are not in N. *A plan.* The values fixed by a condition form a small slalom, which is covered by a slalom of V (localization, `CreatureQSet/Localize.lean`), coded by a countable ordinal. Put this code into Φ(s). Choose the x_ξ in V, for ξ≥δ, such that for almost all n they avoid, from a level l(n) on, the at most n slaloms
suggested at n. Two points are open: (i) one step must start at level l(n), and a slalom named by a later iterand must be covered by a *single* slalom of V, of slightly larger width; (ii) the width classes of the library must be closed under this. For cell 4 the window lemma for good families (`FiniteNorm/Dichotomy.lean`) is needed too. I expect success; the proof is not written, and the values are not claimed.
*Cell 10, Q T.* The coding posets allow free extension in the cones of a node, but the single successors on the way from a node to level l(n) must avoid the points x_ξ, ξ≥δ, for infinitely many nodes at once. I have no way to choose these paths.

## 3. A poset which destroys a Souslin tree and satisfies the compactness lemma   (PROVED HERE; for the parts confirmed by a second reader see the top)

Let T⊆2^{<w1} be a Souslin tree. P*_T has conditions (a,H), a a finite antichain of T, H a finite subset of 2^{w1}. (a',H')≤(a,H) if a⊆a', H⊆H', and no t∈a'\a is an initial segment of a member of H.
Every f∈2^{w1} has only countably many initial segments in T, since T has no uncountable branch.

**Lemma 3.1.** P*_T is ccc, some condition forces an uncountable antichain of T, and lemma 8.3 holds: if p_ζ=(r∪a_ζ,H_r∪H_ζ), ζ<w1, are conditions with all parts of fixed sizes and the levels of a_ζ increasing to w1, and 𝒜 is a countable maximal antichain, there is a finite Φ⊆𝒜 such that all but countably many p_ζ are compatible with a member of Φ.
Proof. Extend the members of a_ζ to points of 2^{w1}. These and the members of H_ζ form y_ζ∈(2^{w1})^n. For z∈(2^{w1})^n let p_z=(r,H_r∪{z_1,…,z_n}). It is a condition, so it has a common extension (a,H) with some q_z∈𝒜. No t∈a\r is an initial segment of a z_i. The set O_z of y with this property is open, as the set of points extending t is closed.
Let y_ζ∈O_z (z ranges over a compact space for each fixed root and number of coordinates), and let the levels of a_ζ be above those of a and so high that no node of T of such a level is an initial segment of a member of H∪H_r. Then no member of a\r is below a member of a_ζ or an initial segment of a member of H_ζ, and members of a_ζ are not below members of a. A member of r is not below one of a_ζ as p_ζ is a condition. So p_ζ and q_z are compatible. By compactness finitely many O_z
suffice. For the ccc take a limit z of the y_ζ along a uniform ultrafilter, ζ with the levels of a_ζ above all nodes of T contained in some z_i or in a member of H_r, and then ζ' with y_ζ' near z, large. QED

**Lemma 3.2.** Every poset for which lemma 8.3 holds in the following uniform form keeps the guess, with parity: for each root r∈P and each number n of further coordinates (new nodes and side conditions) there are functions s ↦ Φ_s (finite, consisting of conditions deciding F(s)) and s ↦ c(s)<w1, such that every condition with root r and other part above c(s) is compatible with a member of Φ_s. P*_X (§8) and P*_T have it.
Proof. Let p be any condition, with r the part of its first coordinate below δ. The side conditions do not matter, as the cover in the lemma is of the whole compact space. The two functions are in N. As s^δ|n∈N, c(s^δ|n)<δ. For infinitely many n of each parity the values given by Φ_s, s=s^δ|n, are in H_{n+1}. So p is compatible with a condition which decides F(s)⊆H_{n+1}. Hence every condition forces that δ escapes N[G].
The root has finitely many side conditions H_r, which we may treat as part of the point z. QED

**Theorem 3.3. L holds in universes with the rows "cell 7, Q S" and "cell 3, Q S".** Take the iterations of 2.3 for these cells, and add P*_T for all Souslin trees T and P*_X for all compact L-spaces X of weight aleph1 of the intermediate models. The guess is kept, so b=aleph1, and s=aleph1 in the first case. The Q-set is as before, and SH holds since every Souslin tree is given an uncountable antichain.
L holds as in 8.4. QED
This also answers the question left in 8.4 for cell 3: the Q row occurs with L. For cell 3, plain S, it remains open for me.

P*_T can replace forcing with T in all iterations where a compactness lemma is used. It destroys T without a new branch.

## 4. K when b>aleph1 and there is no Souslin tree   (rows 1 p,Q S; 2B, 5, 6B S; and 1 pl S)

**Attempt A (for not K): an S-space controlled by reals.** For X⊆2^w let τ be a finer, locally compact, locally countable topology on X, and consider
(J) for every countable D⊆X, cl_R(D)∩X \ cl_τ(D) is countable (cl_R in 2^w).
* (J) implies that X is HS: for E⊆X take D⊆E countable and dense in E for 2^w. It also gives perfect normality. So the one-point compactification refutes K. The space of Juhász, Kunen and Rudin under CH is of this kind.
* **(J) is kept by every poset which adds no reals and keeps w1**, so by all Souslin trees and by R, as no new countable sets D appear. This removes the obstacle of §11.
* *Failure point.* **If there are countably many infinite τ-closed discrete sets E_m⊆X, each 2^w-convergent, whose limits are dense in an uncountable part of X, then (J) implies b=aleph1.** For each x∈X choose a compact neighbourhood K_x. It meets each E_m in a finite set. If b>aleph1, one function bounds all functions m ↦ max index of K_x∩E_m. Choose d_m∈E_m
  beyond it and near its limit. Then D={d_m} has finite intersection with each K_x, so it is τ-closed, but uncountably many points of X are in cl_R(D). So this method works only for b=aleph1, where K fails anyway.
*(Superseded: theorem 1.3 of `perfect-normality-3.md` shows that the pair (T,X) supposed in Attempt B does not exist, and that P*_T keeps every sub-Ostaszewski space.)*
**Attempt B (for not K): keep a guessed sub-Ostaszewski space X and destroy the trees one by one.** If forcing with T adds an uncountable set with small closure, one can try P*_T or the specialising poset. *Failure point:* suppose y_η∈K_ξ implies t_η<t_ξ, for points y_η, x_ξ∈K_ξ of X and nodes t_ξ of T. Then T destroys X (the points y_η with t_η outside the branch), and conditions containing t_ξ, t_η are
incompatible exactly when y_η∈K_ξ, so P*_T and the specialising poset also destroy X. The space of §7 is related to its tree in this way. Trees related to X may appear at every stage, also when X is generic, because the trees are found after X. One would need an X such that no such pair (T,X) appears in any later model. For adding X after the trees are destroyed see section 5.
**Attempt C (for K): destroy all compact S-spaces and keep s=aleph1 (cell 5) or a tower (cell 1, Q).** P_X of §8 is ccc for compact S-spaces.
* The compactness lemma. A limit of conditions consists of a point z and a closed set W, a limit of the neighbourhoods V_α in the hyperspace of X. "x_β∉W" is an open condition, so the space of limits is compact. *Failure point:* W may contain uncountably many x_β, so the pair (z,W) cannot serve as a side condition: late points could not avoid it. This must fail in general, since a compact S-space exists when
  b=aleph1, and destroying all of them makes b>aleph1.
* Only lemma 8.1. If p_ξ forces x⊆a_ξ∪m for ξ in an uncountable set, finite unions of the p_ξ give x⊆a_{ξ_0}∩…∩a_{ξ_n} modulo m, for some choice ξ_v∈E_v. For a contradiction one wants uncountable E_v such that these intersections are always finite. Then the unions c_v of the a_ξ, ξ∈E_v, have finite intersection, so one of the two sets c_0, w\c_0 is not split by uncountably many a_ξ. So **no splitting family
  can be used in this way**.
**Attempt D: MA_{aleph1}(S)[S] (row 1 pl S).** §9 excludes first countable compact S-spaces. PROVED HERE, unchecked: *if K fails there, there is a locally compact, countably compact, noncompact HS space.* Let X be a compact S-space of weight aleph1 with x_α, U_α as in §8. As s>aleph1 in this model, X is sequentially compact. The proof in §9 uses first countability only to find, for an uncountable set of indices, a sequence
with limits outside U=∪U_α. If for some uncountable E there is no convergent sequence of points of cl(E')∩U, E'⊆E, with limit outside U, then cl(E)∩U is countably compact. It is open in the compact set cl(E), HS and not compact. (For the finitely many coordinates i of §9 pass to subsequences one after the other; if a coordinate has all its limits in U, the same conclusion holds for it.) So K in this model
reduces to a statement like N, for HS spaces which need not be perfectly normal. *Failure point:* the poset of §9 for such a space, as limits of points lie in U.

## 5. N without a Souslin tree   (rows 1-12P S other than 6 and 9 p,pl)


**Theorem 5.1 (PROVED HERE; for the parts confirmed by a second reader see the top). The guess gives an Ostaszewski space without any Souslin tree.** Fix a partition of w into infinite sets A_l, l<w. Say that δ escapes N *in all classes* if for every F∈N as in section 1 and every l, F(s^δ|n)⊆H_{n+1} for infinitely many n∈A_l. All statements of sections 1-3 "with parity" hold with "in all classes", with the same proofs, as n is chosen in any prescribed infinite set that belongs to V.
Let V be as in section 1. There is a space X∈V such that in every extension W with the same w1, in which for each D∈W some countable elementary submodel N∋X,D has δ=N∩w1 escaping N in all classes, *every closed set of X is compact or co-countable*, and X is locally compact, Hausdorff and not compact, with countable open initial segments. So X is perfectly normal and countably compact, and **N and K fail in W.**
*Construction.* The points are the countable ordinals, S_γ is the infinite set of points added at the limit level γ, and Y_γ the set of points of lower level. We keep: every point of level >β is in cl S_β. For each point x choose a compact open neighbourhood U_x when x is added. Let S_η={t_l : l<w}. As in §7, t_l gets the neighbourhoods {t_l}∪Q_l\K, K compact open, for a partition of Y_η into clopen noncompact sets Q_l.
* η=γ+w: each Q_l contains infinitely many points of S_γ, as in §7.
* η=δ a limit of limits: choose s^δ and let K_n=∪{U_x : x∈H_n}. These compact open sets increase and cover Y_δ. When H_{n+1} is chosen, we also put into it a point of S_β\K_n for each level β∈H_n. This exists: otherwise cl S_β⊆K_n, but all points of Y_δ of level >β are in cl S_β, and K_n is contained in some Y_{δ'}, δ'<δ. Let Q_l be the union of K_{n+1}\K_n, n∈A_l, and K_0 for l=0.
  For β<δ, Q_l contains points of S_β in K_{n+1}\K_n for almost all n∈A_l. So t_l∈cl S_β.
*In W.* Let D⊆X be contained in no compact set, and let N, δ be as in the hypothesis. For a sequence s let F(s) consist of one point of D outside ∪{U_x : x∈H_n}, H_n the last finite set of s. F∈N. For each l there are infinitely many n∈A_l with F(s^δ|n)⊆H_{n+1}, so D meets K_{n+1}\K_n⊆Q_l. So S_δ⊆cl D, and cl D contains all points of level ≥δ. If D is contained in a compact set, then cl D is compact.
Countable compactness is clear. Compact sets are countable and contained in an open second countable Y_γ, so they are G_δ, and so are co-countable sets. X is normal, as of two disjoint closed sets one is compact. X is not compact, and every uncountable set has co-countable closure. QED

**Theorem 5.2. In cell 7, plain S, and in cell 7, Q S, there are universes in which L holds and N and K fail.**
*Q S.* The iteration of 3.3: Q_Y, Cohen forcing, wide trees, P*_T and P*_X keep the guess in all classes.
*Plain S.* Take the iteration of 8.4 with finite supports over V, but destroy each Souslin tree T by P*_T, not by forcing with T. The properties 2 and 3 of §8 are kept by P*_T, by the same proofs from lemma 3.1, with (2^{w1})^n in place of Z^n. So the cardinals are as in 8.4 and there is no uncountable Q-set. L holds as there.
*The guess with finite supports.* For Cohen forcing, the posets with narrow sets (for which 8.3 holds with s and the width as root), P*_X and P*_T every condition forces that δ escapes N[G]. This passes to finite supports: let p∈P_α, F∈N a P_α-name, α∈N a limit. There is β∈N∩α such that the support of p has no element in [β,sup(N∩α)). In V[G_β], p|β∈G_β, let Φ(s) be a value of F(s) forced by a condition r_s of the tail. Φ∈N[G_β] and r_s∈N[G_β] for s∈N.
By induction Φ(s^δ|n)⊆H_{n+1} for infinitely many n∈A_l. The support of r_s is in N, so r_s is compatible with p. QED

*Where this stops.* (i) Forcing with a Souslin tree T, or with R, may destroy the guess: the branch b_x of a node x of level δ may give a function F∈N[b_x] with F(s^δ|n)⊄H_{n+1} for almost all n, when T was built after s^δ. This must be so, as CH and SH are reported to be consistent with N. So the theorem needs a poset like P*_T, and I expect that P*_T adds Cohen reals, which excludes the cells with cov(M)=aleph1.
(ii) Cell 8 S: I do not know whether P*_T, or the finite antichains of T alone, keep the first aleph1 Cohen reals nonmeagre. (iii) Cells 3 and 4 S: s>aleph1, so no δ escapes in all classes. One class is enough for countable compactness (put the points of H_{n+1}\K_n into Q_0), but then only one point of S_δ is known to be in cl D. (iv) For the bounding cells I tried countable antichains of T as conditions, nowhere predense. In N one must extend a condition so that it avoids
the branches of countably many x∈T_δ and has F(s^δ|n)⊆H_{n+1}. A function which gives such extensions depends on the b_x, and is not in N. If k+2 extensions have pairwise incomparable new parts, then one of them avoids k+1 given branches; but such extensions need not exist.

**Attempt A (for not N): real-controlled spaces.** (J) survives all posets which add no reals. *Failure point:* a countably compact X with (J) would need, for each sequence converging in 2^w to z, an accumulation point in τ. This can only be z. So z∈X, and τ-neighbourhoods of z meet every sequence converging to z, which makes τ equal to the topology of 2^w at z. With a map X→2^w which is not injective the same applies to its fibres, unless fibres are uncountable.
This agrees with the reported consistency of CH and N (LEAD, Eisworth): no construction from CH alone can succeed.
**Attempt B (for not N): §12 without the tree.** Countable sets are controlled along iterations with P*_T by 3.2, and in cells 11P and 12P by 2.5. What remains is that uncountable closed sets are co-countable. *Failure point:* attempt B of section 4.
**Attempt C (for not N): add the space last.** After a model with SH is built, a last forcing adds X and no Souslin tree. aleph1 random reals do this in cells 6 and 9, but they force s=cov(M)=aleph1<non(M) and destroy Q-sets. aleph1 Cohen reals add a Souslin tree, and iterations of length w1 with countable supports collapse c. So only cells 6, 9 and 11P can be reached. For 11P one needs a model of CH in which no measure algebra adds a
Souslin tree. So far no way to get such a model.
**Attempt D (for N): destroy all countably compact examples.** Under CH this is Eisworth's theorem, not read. An iteration would mix his posets, which add no reals, with others. One needs that they keep the relevant property (the guess of section 1, or the Laver or Sacks property). *Failure point:* in N the generic sequence for a poset which adds no reals must have a lower bound, so the extension chosen for one s^δ|n is not free.
For ccc posets, §8 needs limits of the right-separated points outside U, which do not exist in a countably compact space.

## 6. L without a Souslin tree

* **7 Q S, 3 Q S: L holds in a universe (3.3).** With 8.4: also in 7 plain S.
* *7, 3 and 8 power S, 1 power S (for L).* The iterations have length w2 and 2^{aleph1}≥aleph3, so they cannot treat all L-spaces one at a time. For P*_X one may take a finite-support product over all X: the compactness lemma holds for products. *Failure point:* the product of more than c nontrivial posets makes c=2^{aleph1}. One poset for all compact L-spaces at once is needed, as R is for trees. By 6.1 below it cannot be a poset which adds no reals.
* *cov(M)=aleph1 (2B, 4, 6B, 9 Q, 10, 11, 11P; for L).* P*_X is a poset of finite conditions, and the side conditions put each ground point into a meagre set; I expect that it adds Cohen reals. (In cell 9, p and pl, the random reals afterwards make cov(M)=aleph1.) One needs proper posets that destroy a compact L-space and add neither Cohen nor random reals; by 6.1 they must add reals, and for d=aleph1 the reals must be bounded by old ones.
* *10 S (for not L).* In V take a compact L-space K built under CH such that N_β avoids the first β null sets. **For Miller forcing every closed null set x of the extension is contained in a null set of V:** by fusion each cone c decides a clopen set C_c⊇x with measure as small as we want, so that for the n-th front the sum is <2^{-n}. So a closed null set of K_ε in the extension misses N_β for all late β.
  *Failure point:* a closed set F of positive measure in the extension. The points of F which have a neighbourhood meeting F in a null set form a union of closed null sets, but uncountably many of them may be needed, and the bound on β is not uniform. For F∈V the promises in the construction of §10 give uniformity. For new F one needs a generic condition over N which works for all β≥δ at once. The guess of section 1 gives only β=δ, and
  a set of δ which is a club for each F is not enough: K is still split at the other stages.
* *11, 11P S (for not L).* Same scheme. Wide trees are bounding, but the old reals become meagre, so N_β cannot be Cohen over the old models at late stages. Closed null sets are not covered by old null sets in general, as cof(N)>aleph1. No attempt beyond this.
* *5 S, 1 Q S (for L).* P*_X and P*_T keep unbounded families, but Hechler forcing destroys the guess. For the sets a_ξ of the Hechler models see §15. *Failure point as there.* The condition on (a_ξ,y_ξ) in §8, consequence 3, gives a closed relation C*. Its projection contains uncountably many a_ξ, but for a fixed z only the sets which contain a fixed infinite set X_z modulo m, and z varies with ξ.
* *8 S with L, or not L from non(M)=aleph1.* P*_X makes the ground reals meagre if the generic open set is dense in a quotient 2^w of Z. The space of §10 has such a quotient. So a model of L with non(M)=aleph1 and SH must destroy L-spaces by posets without these side conditions, and P_X alone is not known to keep any set nonmeagre.

**Theorem 6.1 (PROVED HERE; for the parts confirmed by a second reader see the top). Assume CH in V. There is a compact L-space K in V which is still a compact L-space in every extension with the same w1 and the same reals.** So no Souslin tree, no R and no other poset without new reals destroys it.
Proof. Under CH there is a nonseparable compact K⊆2^{w1} with a strictly positive Radon probability ν all of whose closed null sets, and all of whose open null subsets of closed subspaces, are second countable, and K is HL (the space of `perfect-normality.md`, section 10, with c_δ∈V Cohen over the δ-th submodel: a closed null x has x_δ∩N_δ=∅ for late δ, so it is metrizable; an open null subset of a closed set is covered by countably many open sets with compact null closure in it. Kunen's space of 1981 is also of this kind; not read).
*HL.* Let U_α, α<w1, be basic clopen sets in the extension with U_α not contained in O_α=∪_{β<α}U_β. Each countable initial part of the sequence is in V. The numbers ν(O_α) increase, so they are constant from some δ on. Let F=K\O_δ∈V and M the support of ν|F. For α≥δ the compact set U_α∩F is null: U_α\O_δ⊆O_{α+1}\O_δ. So U_α∩M=∅, and U_α∩F is a compact open subset of F\M. This is a second countable space in V, so it has only countably many
compact open subsets, and the same sets are given by basic clopen sets in the extension. But the sets U_α∩F, α≥δ, are pairwise different, since U_α∩F⊆O_α fails. (Inclusions between compact sets and countable unions are decided by finite subcovers, so they are absolute.) Contradiction.
*Not separable.* K has no new points: if d is a point of K in the extension, {d} is a G_δ, so it is determined by a countable set of coordinates, and d restricted to them is in V. So a countable set of points of K is in V and is not dense. QED
*Consequence.* For L in the rows with cov(M)=aleph1, and for the power rows, the earlier suggestion "an analogue of R with countable conditions" fails if it adds no reals. It also shows what an iterand for L must do: it must add a real x such that a closed null set coded by x is not second countable in K.

## 7. Which of L, N, K can vary in a row

* K cannot vary where b=aleph1 or where there is a Souslin tree. L cannot vary where there is a Souslin tree or cof(N)=aleph1. N cannot vary for t>aleph1 and in "CH, T".
* So with a Souslin tree and t=aleph1, only N can vary. Where it is known (all p,pl rows other than cell 2; Q rows of 3, 7, 8, 11, 11P, 12, 12P) it is not known to hold in any of them.
* Without a Souslin tree and with b=aleph1, L and N can vary. Known combinations: (L,N)=(+,-) in 9 p,pl and 7 pl,Q; (+,?) in 3 Q; (-,?) in 8 pl,Q, 12 and 12P.
* With b>aleph1 and SH, all three are free a priori. Known: (+,-,-) in 6 p,pl; (+,?,?) in 1 pl; (+,+,+) for t>aleph1.
* **I have no row with both values of any property.** The most promising: L in 7 pl S or 7 Q S, where + is known. For - one needs an L-space which survives P*_T for all trees of the iteration. The compactness lemma for P*_T does not give this: a right-separated sequence of clopen sets b_α, forced by p_α, contradicts HL only if the finite set which covers b_α can be taken from conditions compatible with p_α, and trees related to the space
  could prevent this, as in attempt B of section 4.

## 8. Values

| Rows | L | N | K |
|---|---|---|---|
| 3, 7, 11, 11P, 12, 12P: Q T | - forced | **- (2.3, 2.4)** | - forced |
| 7 Q S | **+ (3.3)** | **- (5.2)** | - forced |
| 7 pl S | + (8.4) | **- (5.2)** | - forced |
| 3 Q S | **+ (3.3)** | ? | - forced |
| 1, 2B, 4, 5, 6B, 9, 10: Q T | - forced | ? | - forced |
| other rows with "?" in §13 | unchanged | unchanged | unchanged |

## 9. Log

UTC. The clock times are those of `date`. **The sessions were short: no question has the 30 minutes on each side which the owner requires, and nothing is proposed as open.** Several questions were worked on inside one interval, and I did not measure them separately.

| Interval | Questions | Result |
|---|---|---|
| 22 Dec 23:46:57 - 23:57:11 | (1) coding posets; (3) and (4) with P*_T; first attempts A-D in sections 4 and 5; section 6 | 2.1-2.3, 3.1-3.3; failure points as written |
| 22 Dec 23:57:47 - 23 Dec 00:00:42 | (4) for L: a poset with countable conditions; Miller forcing, for not L | 6.1; no value |
| 23 Dec 00:00:42 - 00:05:39 | (1) cells 11P and 12P with lines; repairs of §7, §9.2, §12 | 2.4, 2.5; then 5.1, 5.2 for (3) |

Attempts on each side so far:

| Question | For + | For - |
|---|---|---|
| N, Q T, cells 4, 9, 10 | none | one plan each (section 2) |
| N, Q T, cells 1, 2B, 5, 6B | none | none in this file; §12, last list |
| N, S rows other than 7 pl,Q | one (5 D) | three (5 A, B, C), and 5.1 with the four points after 5.2 |
| K, S rows with b>aleph1 | two (4 C, D) | two (4 A, B) |
| L, 7 p, 8 p, 3 p, 1 p S | one (section 6) | none |
| L, 5 S, 1 Q S | one, and §15 | §15 |
| L, 2B, 4, 6B, 9 Q S | one (section 6) | none |
| L, 10 S | none | one (section 6) |
| L, 11, 11P S | none | one (section 6) |

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
