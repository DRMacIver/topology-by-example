# A walk colouring for the first-countable order 01122202

Let λ be an infinite cardinal, κ its successor. We need a coloring d of unordered pairs from κ by natural numbers with the following property. For any κ-sized family of pairwise disjoint nonempty finite subsets of κ and any fixed n, two members have all their cross pairs colored at least n. This is a weak instance of Todorčević's minimal-walk coloring theorem (*Walks on Ordinals and Their Characteristics*, Theorem 6.3.6, DOI 10.1007/978-3-7643-8529-3). See also C. Lambie-Hanson and A. Rinot, *Knaster and friends I*, https://arxiv.org/pdf/1809.08480, Corollary 4.8 p.14. The latter notes the singular-cardinal correction, which does not affect finite sets. Here is a direct proof of the needed fragment, avoiding elementary submodels.

Choose injections eβ from β to λ for β below κ. For α < β let t(α,β) be the unique point of [α,β) of least eβ-value. Define d(α,β) recursively to be one plus d(α,t(α,β)), with d(α,α)=0. Fix a family of nonempty finite blocks cofinal in κ (above each ordinal lies a whole block). In particular, any pairwise disjoint family of size κ is cofinal since fewer than κ members meet a fixed initial segment. We prove by induction on n that there are two strictly ordered blocks with cross colors at least n. At zero choose one block and then one above it. For the next step we first prove a uniformity observation.

For each η < κ choose a block Aη entirely above η. By the regularity of κ and finiteness, there is a fixed j < λ with eβ(η) ≤ j for every β in Aη on an unbounded collection of η. There is a γ < κ such that for all δ > γ some block B above δ has t(γ,β)=t(δ,β) for every β in B. Otherwise, for each γ pick a bad δ > γ. Construct λ pairwise ordered, disjoint intervals [γᵢ,δᵢ] of this form, possible since all previous endpoints have cardinal at most λ. Pick one of the good η above all endpoints. Each interval forces a change t(γᵢ,βᵢ) ≠ t(δᵢ,βᵢ) for some βᵢ in Aη. The eβ-values of t increase weakly in the first argument, strictly at every change, and up to η they are at most j when β belongs to Aη. Thus i ↦ (βᵢ,eβᵢ(t(γᵢ,βᵢ))) injects λ into the product of a finite set and an initial segment of size <λ. Impossible.

For every δ > γ choose a witnessing block Bδ as above, and enlarge it to Eδ by adding δ and all t(δ,β) for β in Bδ. The finite Eδ are cofinal. By induction choose two ordered enlarged blocks Eδ < Eε with all cross colors at least n. If α in Bδ and β in Bε, then γ < α < ε so t(α,β)=t(ε,β) by monotonicity and the choice of ε. This point belongs to Eε, yielding d(α,β) ≥ n+1. The proof handles both regular and singular λ.

## The topology

Use nonempty finite sets of pairs consisting of a coordinate below κ
and a natural number. Different coordinates in a set must have colour
at least the smaller of their two labels. This requirement applies to
all pairs, including when several labels occur on the same coordinate.
Assign each finite set a distinct marker outside its support. To do this,
partition the coordinates into κ infinite sets, one for each finite set
of labelled coordinates, then take a fresh coordinate in the allotted
part. Increase the colour of every pair involving a marker to at least
the largest label in the associated finite set. This preserves all
lower bounds on cross colours. The marker can now be added to that set
with any label without violating the inequalities.

A basic neighbourhood of
height n consists of the point and all extensions that include its
marker with a label at least n. These are open by extension, and two
different points separate by choosing n larger than all existing
labels and the colour of their markers. The points with just one
zero label form a closed discrete set of size κ.

For a cellular family of size κ choose a basic set in each member and
adjoin the required marker at sufficiently high intensity on a fresh
coordinate. In the construction each marker lies outside its own finite
support. Choose a common finite size and a common bound on the labels
after thinning. Two extended conditions must have a permissible union.
Indeed, induct on the finite size. If a labelled coordinate occurs κ
times, remove it throughout that subfamily and use induction. Adding
it back preserves the required inequalities because each comparison
with it was already checked within one set. Otherwise each coordinate
occurs at most λ times, so the supports are cofinal and the walk
colouring gives the required pair directly. The union lies in both
basic open sets, a contradiction.

A dense subset must cover the κ coordinates by its finite supports.
Thus the density and weight are both κ. Adding a discrete summand of
size λ ensures c = λ, giving (λ, κ, κ, κ, ℵ₀, κ).

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
