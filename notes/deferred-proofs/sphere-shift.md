# Small isometries of the Urysohn sphere without square roots

Let X be complete and separable, of diameter at most one, with the one-point
extension property for distances in [0,1]. For 0 < ρ ≤ 1 we construct a
surjective isometry σ of X which moves no point more than ρ and for which
σ² fixes exactly two points. The isometry σ interchanges these two points.
A square root of σ would commute with σ² and therefore act on its fixed pair,
which is impossible. In particular σ is not the value at time 1 of any
homomorphism from the reals, because the value at 1/2 would be a square root.

Choose a,b in X at distance ρ. Keep a system of labels with a pseudometric of
diameter at most one and an isometric action T of the integers. Two labels
A,B, representing a,b, are exchanged by T₁. Write
r(x) = min(d(x,A),d(x,B)). Require the following.

* For all k, x we have d(Tₖ x,x) ≤ ρ.
* For each x,y and all sufficiently large positive integers k,
  d(Tₖ x,y) ≥ min(ρ,r(x)).

Initially the labels are A,B alone. The second condition then holds since both
radii vanish.

## Adding a formal orbit

Let S be a finite nonempty set of old labels and f a one-point distance
prescription on S. Thus |f(s)−f(t)| ≤ d(s,t) ≤ f(s)+f(t), with f in [0,1].
Adjoin labels uᵢ indexed by the integers, with Tₖ uᵢ = uₖ₊ᵢ. Put

  Fᵢ(x) = min(1, minₛ [f(s)+d(Tᵢ s,x)]),
  Gᵢⱼ = min(ρ, minₛ,ₜ [f(s)+d(Tᵢ s,Tⱼ t)+f(t)])  for i ≠ j,
  Gᵢᵢ = 0.

Use Fᵢ for the distances from uᵢ to old points, and Gᵢⱼ for those between
new points. Each Fᵢ is 1-Lipschitz with Fᵢ(Tᵢ s) = f(s). We have
d(x,y) ≤ Fᵢ(x)+Fᵢ(y), by the diameter bound when either minimum is capped,
and otherwise by the old triangle inequalities and d(s,t) ≤ f(s)+f(t).

Here are the remaining triangle inequalities. First
Fᵢ(x) ≤ Gᵢⱼ + Fⱼ(x). For the cap ρ this follows by comparing the two terms
with the same s in the expressions for Fᵢ and Fⱼ, since d(Tᵢ s,Tⱼ s) ≤ ρ.
For the term of Gᵢⱼ indexed by s,t use
Fᵢ(x) ≤ f(s)+d(Tᵢ s,Tⱼ t)+d(Tⱼ t,x) and d(Tⱼ t,x) ≤ f(t)+Fⱼ(x).
Next Gᵢⱼ ≤ Fᵢ(x)+Fⱼ(x) follows by taking the path through x. Finally
Gᵢₖ ≤ Gᵢⱼ + Gⱼₖ. Indeed Gᵢₖ ≤ ρ, and for each s,t,
Gᵢₖ ≤ Fᵢ(Tⱼ t)+Fₖ(Tⱼ t) ≤ f(s)+d(Tᵢ s,Tⱼ t)+f(t)+Gⱼₖ.

The action is isometric and the first condition still holds. The second
condition for each new pair follows from the finitely many corresponding
conditions on old points. For the moving point uᵢ, use r(uᵢ) ≤ f(s)+r(Tᵢ s)
in each term. For Gₖ₊ᵢ,ⱼ the exceptional equality k+i=j is eventually absent.

## Realizing finite paths

At each stage only finitely many labels, including A,B, have assigned points
of X. Their assignments preserve distances. Keep all edges between assigned
points corresponding to a step of T₁. These edges form the graph of a partial
isometry, even if several labels have the same value.

For the next point p of a dense sequence in X take S to be all assigned labels
and f their distances to p. Adjoin the formal orbit above, assigning p to u₀.
Choose n so large that d(u₂ₙ,u₀) ≥ min(ρ,r(u₀)). Assign points of X to u₋₁
through u₂ₙ₊₁, using the one-point property successively. Zero prescribed
distances simply give the point already representing that label. This puts p
in both projections of the partial graph and forces the first 2n iterates of p.
All earlier edges persist.

The union of the partial graphs preserves distances and has dense domain and
range. Its closure still preserves distances. Each coordinate projection of
that closure is an isometry with complete dense image, hence is onto. We thus
have a surjective isometry σ, with displacement at most ρ by continuity.

If σ² z = z then for each dense-sequence point p, using its chosen n gives

  min(ρ,min(d(p,a),d(p,b))) ≤ d(σ²ⁿ p,p) ≤ 2d(p,z).

By continuity the same inequality holds at p=z, so z is a or b. Conversely
σ swaps a,b. This proves the obstruction. Taking ρ smaller than any prescribed
uniform radius disproves Pestov's Question 10.

## Passing from the sphere axioms to one-point extension

For a Urysohn sphere, the one-point property follows by gluing a singleton
to the given finite tuple at the prescribed distances. This allows repeated
labels. The triangle inequalities ensure that any two labels at distance
zero receive the same prescribed distance. Concretely, the finite pseudometric
on the tuple and an extra point becomes a metric after identifying points at
distance zero. Embed that quotient by universality and align the tuple with
its original position by homogeneity.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
