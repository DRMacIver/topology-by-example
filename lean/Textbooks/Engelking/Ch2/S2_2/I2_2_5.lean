import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Transport of a point of `Σ t, Σ s : St t, X s` along an equation of block indices: the
point with block `t'` equals the point with block `t` when `t' = t`. -/
private lemma sigma_regroup_eq {S T : Type u} {X : S → Type u} (St : T → Set S)
    (t t' : T) (h : t' = t) (s : ↥(St t)) (x : X s.1) (hs : s.1 ∈ St t') :
    (⟨t', ⟨⟨s.1, hs⟩, x⟩⟩ : Σ t : T, Σ s : ↥(St t), X s.1) = ⟨t, ⟨s, x⟩⟩ := by
  subst h
  rfl

/-- Engelking 2.2.5. Associativity of sums. Let `S` be the index set of a family of spaces
`X s`, and let `St t` (indexed by `t ∈ T`) be a pairwise disjoint cover of `S`. Then the sum over
`S` is homeomorphic to the sum over `T` of the sums over each `St t`, by the map that regroups
each tagged point `⟨s, x⟩` under the block `t` containing `s`. The sum is only determined up to
homeomorphism, so the statement is the existence of such a homeomorphism, with the regrouping
map made explicit. The disjointness of the family `X s` is not needed: `Sigma` already tags
each point by its index. -/
theorem exists_homeomorph_sigma_sigma_of_pairwise_disjoint_iUnion_eq_univ
    {S T : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] (St : T → Set S)
    (hdisj : Pairwise fun t t' => Disjoint (St t) (St t'))
    (hcover : ⋃ t, St t = univ) :
    ∃ h : (Σ s, X s) ≃ₜ (Σ t, Σ s : ↥(St t), X s.1),
      ∀ (t : T) (s : ↥(St t)) (x : X s.1),
        h (Sigma.mk s.1 x) = Sigma.mk t (Sigma.mk s x) := by
  -- Every index `s` lies in some block; pick one, `tOf s`.
  have hex : ∀ s : S, ∃ t, s ∈ St t := fun s => by
    have h := mem_univ s
    rw [← hcover] at h
    simpa using h
  choose tOf htOf using hex
  -- Blocks are disjoint, so the chosen block is the only block containing `s`.
  have hblock : ∀ (t : T) (s : ↥(St t)), tOf s.1 = t := by
    intro t s
    by_contra hne
    exact Set.disjoint_left.mp (hdisj hne) (htOf s.1) s.2
  let F : (Σ s, X s) → (Σ t, Σ s : ↥(St t), X s.1) :=
    fun p => ⟨tOf p.1, ⟨⟨p.1, htOf p.1⟩, p.2⟩⟩
  let G : (Σ t, Σ s : ↥(St t), X s.1) → (Σ s, X s) :=
    fun q => ⟨q.2.1.1, q.2.2⟩
  have hF : Continuous F := by
    refine continuous_sigma_iff.2 fun s => ?_
    exact (continuous_sigmaMk.comp continuous_sigmaMk : Continuous fun x : X s =>
      (Sigma.mk (tOf s) (Sigma.mk ⟨s, htOf s⟩ x) : Σ t, Σ s : ↥(St t), X s.1))
  have hG : Continuous G := by
    refine continuous_sigma_iff.2 fun t => ?_
    refine continuous_sigma_iff.2 fun s => ?_
    exact continuous_sigmaMk
  have hleft : ∀ p, G (F p) = p := fun _ => rfl
  have hright : ∀ q, F (G q) = q := by
    rintro ⟨t, s, x⟩
    exact sigma_regroup_eq St t (tOf s.1) (hblock t s) s x (htOf s.1)
  refine ⟨⟨⟨F, G, hleft, hright⟩, hF, hG⟩, ?_⟩
  intro t s x
  exact sigma_regroup_eq St t (tOf s.1) (hblock t s) s x (htOf s.1)

end Engelking
