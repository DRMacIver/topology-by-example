# Countably compact spaces and PFA

The results in `Theorems/PfaCompactness` use the existing topological
consequences of PFA. They include sequential compactness and compact
Fréchet–Urysohn closures of countable subsets for countably compact
completely normal Hausdorff spaces, and C-closedness of countably tight
compact Hausdorff spaces. The latter result alone does not establish
sequentiality without complete normality.

## Two applications

* T18 is proved for general γℕ spaces by CompactHausdorff.oca_not_completelyNormal_of_gammaNSpace. Apply it to the Franklin–Rajagopalan space. Its open initial subspace on countable indices is always a γℕ space. Indeed the natural points are countable, isolated and dense by restriction of the dense subset of the full space. The remainder equals the range of the closed embedding indexPoint of ω₁. Thus OCA rules out complete normality of the initial part, hence of the full space. No restriction of the tower number is needed. The full space is itself a γℕ space if 𝔱 = ℵ₁.
* T19 follows from the existing stronger NoS.pfa_regular. Every hereditarily separable space has countable spread since a dense subset of a discrete space coincides with the whole space.

## Compactness dichotomy via the existing Dow–Juhász selection theorem

Let A be a countably compact noncompact subset of a regular countably tight space X. One can replace A by a small such subset B with |B|≤𝔠. Fix an open cover (U_a) of A with a in U_a and no finite subcover. Close a nonempty subset under a chosen cluster point of each sequence, and witnesses escaping the union of U_a for each finite set of already included points a. The countable-arity closing-off lemma bounds the size by 𝔠. The resulting B is countably compact and cannot be compact by testing the cover indexed by B itself.

Identify B with an injectively indexed family e on a Type 0 index set. Extend the family of complements of the traces of U_b on B to a maximal family F such that the closures in X of each finite subfamily have common intersection on B. For each finite C⊆F pick a countable sample witnessing a common point, possible by countable tightness. For countable C, exhaust by increasing finite C_n and take a cluster point in B of the selected common points. For each member A of C this cluster point lies in the closure of the samples from A, since all sufficiently late common points do. Any set meeting the common closures of every countable subfamily belongs to F by maximality. Regularity gives a neighborhood of b whose closure lies inside U_b. The topological Dow–Juhász selection theorem then gives an ω₁-free sequence in X with terms in B. This proves C-closedness of all compact Hausdorff spaces of countable tightness under PFA.

Independently, a countably compact regular space without an ω₁-free sequence has countable tightness in ZFC. For p in cl(A) take the union H of closures of all countable subsets of A. Every countable subset of H has closure in H. The point p is in the Gδ-closure of H since countable compactness gives a cluster point to any sequence in A chosen from successively smaller finite intersections of closed neighborhoods of p. If p were outside H this would give an ω₁-free sequence by the Dow–Juhász Gδ lemma. Hence under PFA a countably compact regular space either is compact of countable tightness or contains an ω₁-free sequence.

## From a free sequence to a completely normal γℕ-space

Work in a separable countably compact Hausdorff completely normal space X with a dense sequence d and an ω₁-free sequence x. There is a direct version of the NSV reduction without first passing to a compact quotient. Write L(r) and R(r) for the disjoint closures of x on the two sides of the cut r (strictly below r, and at or above r). For α < ω₁ set rα = ω·(1+α), Kα = L(rα) and Jα = R(rα). Thus K increases, J decreases, and cl(range x) = Kα ∪ Jα for each α. Put Zα = Kα minus the union of the Kβ for β < α. These sets are nonempty. At zero or a successor use a point of x in the corresponding interval. At a limit take a cluster point of x(rβ) on a cofinal sequence of β. Equivalently Zα = Kα ∩ ⋂ {Jβ | β < α}.

Call S ⊆ ℕ concentrated on C if all accumulation points along S of the sequence d are in C. In this definition an accumulation point sees infinitely many indices in each neighborhood. Countable compactness gives the equivalent criterion that all but finitely many indices of S land in any specified open neighborhood of C when C is closed.

Construct increasing modulo finite Aα concentrated on Kα with infinite increments Aα minus Aβ concentrated on Jβ. The first and successor steps need infinitely many new d-indices concentrated on the closure of a countably infinite block of the free sequence. Here is a convenient diagonal lemma. For points p_n in the closure of range d such that each p_n is outside the closure of the later points, choose disjoint open sets U_n and V_n with p_n in U_n and the tail in V_n, with disjoint closures. Put P = range p and T = ⋂ cl(V_n). Thus T misses P. Complete normality separates P from T minus cl(P). Take an open neighborhood U of P whose closure misses T minus cl(P). Pick d(j_n) in U ∩ U_n ∩ ⋂ {V_i | i < n}. The j_n are distinct, and each cluster point belongs to T ∩ cl(P). For the free sequence blocks use the whole cl(P) as the allowed set. For a sequence converging to p the cluster points are all p, hence the selected sequence converges to p by countable compactness. This second form will give Fréchet–Urysohn from sequentiality in countably compact T₅ spaces.

At a limit α take an increasing cofinal sequence β_i. Write B_0 = Aβ₀, B_{i+1} = Aβ_{i+1} minus Aβ_i. For each i separate Kβ_i from Jβ_i by open sets with disjoint closures, using V_i on the J side. As before set P = ⋃ Kβ_i, T = ⋂ cl(V_i), and choose U containing P whose closure avoids T minus cl(P). Trim each B_i to indices carried into U and into V_j for j < i. Only finitely many indices per piece are removed. The union Aα contains each Aβ_i modulo finite by telescoping. Every accumulation point either comes from a finite prefix of pieces and belongs to Kα, or belongs to cl(U) ∩ T and hence to cl(P) ⊆ Kα. For the tail after i the same argument places the first kind in Jβ_i. The second kind lies outside Kβ_i, hence also in Jβ_i. The prefix through i is contained in Aβ_i modulo finite. This proves concentration of the increments, first at sequence members and then at arbitrary earlier indices by splitting at a larger β_i.

Send n in γ(A) to the singleton d(n), and α to Zα. For open U in X the points whose entire image lies in U form an open set in γ(A). Indeed for U containing Zα, countable compactness gives β < α with Kα ∩ Jβ ⊆ U, except at α=0 where Kα ⊆ U already. Then all images of ordinals in (β,α] lie there, and all but finitely many corresponding natural indices do as well. The unions of Zα belonging to two separated subsets of the remainder are separated in X. A missing interval (β,α] excludes the union from the neighborhood complementary to Kβ ∪ Jα of Zα. Pull back disjoint open neighborhoods by the preceding rule. Isolated natural points can be removed or restored using exactly the separated-sets argument for NSV's continuous-embedding criterion. This gives a completely normal γℕ-space, impossible under open coloring.

Implementation simplification. Use ω₁ successive countable blocks of the given free sequence, chosen recursively above all previous points. Kα is now the closure through block α and Jα the closure strictly after it. The whole block α is always in Zα, including at a limit ordinal. Thus no limit ordinals or block endpoints need to be identified arithmetically. At a limit the construction above still gives Aα concentrated on Kα, since Kα also contains the closure of the earlier blocks.

## No character theorem needed for the Fréchet conclusion

In a countably compact C-closed space (the library's StronglyKCSpace), if x ∈ cl(D) away from D, then cl(D) minus x is not closed, hence not countably compact. A sequence there without cluster points there can have no cluster point except x in the whole space. Countable compactness makes this convergence to x. In the Hausdorff case take an injective subsequence, necessarily right separated. In the completely normal case the diagonal choice from the preceding lemma, applied to a countable enumeration of D, now tends to x. Countable tightness, automatic in countably compact C-closed spaces by the countable hull argument, extends this to arbitrary sets. In particular the compact countably tight closures obtained from OCA and PFA are Fréchet–Urysohn by C-closedness. Applying sequential compactness in the compact Fréchet closure of the range of each sequence gives sequential compactness of the original space. This argument uses no extra hypothesis about the tower number or continuum.

## Countable character and local weight bounds

Let X be regular and countably compact, with a dense set of points of
countable π-character. Inside a given nonempty open set form a tree
of nonempty open sets, with child closures inside their parents. At
each node take the children from a countable local π-base at a suitable
point of the node, shrinking each inside itself first. For every pair
of basic open sets B and V with cl(B) inside V, the branches entering
V or avoiding cl(B) at some stage form a dense open subset of Baire
space. At each node one of the two alternatives is a neighbourhood
of the chosen point. If the weight is below cov(ℳ) some branch meets
all these requirements. Its nodes have a common point by countable
compactness. They form a local base there by regularity.

In a compact Hausdorff space of countable tightness, every point has
countable π-character. In each nonempty open set one can find a
nonempty closed Gδ inside the closure of a countable set. Hence it
suffices to bound the weight of such closures, since countable
character lifts from a Gδ subspace by countable compactness. MA at
ℵ₁ suffices if those weights are at most ℵ₁. Under PFA the same
bound by cardinals below cov(ℳ) gives sequentiality, first for
each such closure by C-closedness and the character criterion, and
then for X by countable tightness.

This is a partial result on T20. In the remaining case a separable
compact space can have weight as large as the continuum. The proof
via countably closed collapse and a further proper order would need
additional forcing work, outside this investigation.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
