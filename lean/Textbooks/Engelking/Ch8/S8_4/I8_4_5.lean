import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_4
open Set Topology
namespace Engelking

universe u

/-! Helpers. Throughout, `proxOfUniformity U A B` says that every entourage `V ∈ U` meets `A × B`. -/

/-- An entourage of the diagonal is symmetric: `(x, y) ∈ V` gives `(y, x) ∈ V`. -/
private lemma swap_mem_of_isDiag {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V) {p : X × X}
    (hp : p ∈ V) : p.swap ∈ V := by
  have h : p.swap ∈ SetRel.inv V := by
    simp only [SetRel.inv, mem_preimage]
    exact hp
  rw [hV.2] at h
  exact h

/-- Failing to be close gives an entourage whose intersection with `A × B` is empty. -/
private lemma exists_empty_of_not_prox {X : Type u} {U : Set (Set (X × X))} {A B : Set X}
    (h : ¬ proxOfUniformity U A B) : ∃ V ∈ U, V ∩ (A ×ˢ B) = ∅ := by
  unfold proxOfUniformity at h
  push Not at h
  obtain ⟨V, hV, hne⟩ := h
  exact ⟨V, hV, hne⟩

/-- An entourage `W ∈ U` that never meets `A × B` witnesses that `A` and `B` are remote. -/
private lemma not_prox_of_forall {X : Type u} {U : Set (Set (X × X))} {A B : Set X} {W : Set (X × X)}
    (hW : W ∈ U) (h : ∀ p ∈ W, p ∉ A ×ˢ B) : ¬ proxOfUniformity U A B := by
  intro hp
  obtain ⟨p, hpW, hpAB⟩ := hp W hW
  exact h p hpW hpAB

/-- Engelking 8.4.5. For a uniformity `U` on `X`, the relation `proxOfUniformity U` (sets `A` and `B` are close
when every entourage in `U` meets `A × B`) is a proximity on `X`. -/
theorem isProximity_proxOfUniformity {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsProximity (proxOfUniformity U) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (P1) symmetry, from the symmetry of entourages
    intro A B h V hV
    obtain ⟨p, hpV, hp⟩ := h V hV
    exact ⟨p.swap, swap_mem_of_isDiag (hU.diag V hV) hpV, hp.2, hp.1⟩
  · -- (P2) `A δ (B ∪ C)` iff `A δ B` or `A δ C`
    intro A B C
    constructor
    · intro h
      by_contra hn
      rw [not_or] at hn
      obtain ⟨V1, hV1, e1⟩ := exists_empty_of_not_prox hn.1
      obtain ⟨V2, hV2, e2⟩ := exists_empty_of_not_prox hn.2
      have hI := hU.inter V1 hV1 V2 hV2
      have hempty : (V1 ∩ V2) ∩ (A ×ˢ (B ∪ C)) = ∅ := by
        refine Set.eq_empty_iff_forall_notMem.2 ?_
        rintro p ⟨⟨h1, h2⟩, ha, hb | hc⟩
        · have hm : p ∈ V1 ∩ (A ×ˢ B) := ⟨h1, ha, hb⟩
          rw [e1] at hm
          exact Set.notMem_empty p hm
        · have hm : p ∈ V2 ∩ (A ×ˢ C) := ⟨h2, ha, hc⟩
          rw [e2] at hm
          exact Set.notMem_empty p hm
      exact (not_prox_of_forall hI (fun p hp hpAB => by
        have hm : p ∈ (V1 ∩ V2) ∩ (A ×ˢ (B ∪ C)) := ⟨hp, hpAB⟩
        rw [hempty] at hm
        exact Set.notMem_empty p hm)) h
    · rintro (h | h)
      · intro V hV
        obtain ⟨p, hpV, hp⟩ := h V hV
        exact ⟨p, hpV, hp.1, Set.subset_union_left (hp.2)⟩
      · intro V hV
        obtain ⟨p, hpV, hp⟩ := h V hV
        exact ⟨p, hpV, hp.1, Set.subset_union_right (hp.2)⟩
  · -- (P3) `{x} δ {y}` iff `x = y`
    intro x y
    constructor
    · intro h
      have hxy : (x, y) ∈ ⋂₀ U := by
        rw [mem_sInter]
        intro V hV
        obtain ⟨p, hpV, hp⟩ := h V hV
        have hp1 : p.1 = x := hp.1
        have hp2 : p.2 = y := hp.2
        have hpe : p = (x, y) := Prod.ext hp1 hp2
        rw [← hpe]
        exact hpV
      rw [hU.sInter_eq] at hxy
      exact hxy
    · rintro rfl V hV
      have hxV : (x, x) ∈ V := (hU.diag V hV).1 rfl
      exact ⟨(x, x), hxV, Set.mem_singleton x, Set.mem_singleton x⟩
  · -- (P4) `∅` is remote from `X`
    intro h
    obtain ⟨V, hV⟩ := hU.nonempty
    obtain ⟨p, _, hp⟩ := h V hV
    exact Set.notMem_empty _ hp.1
  · -- (P5) remoteness can be split by a cover
    intro A B h
    obtain ⟨V, hV, hVe⟩ := exists_empty_of_not_prox h
    obtain ⟨W, hW, hWV⟩ := hU.comp V hV
    refine ⟨{t | ∀ x ∈ A, (x, t) ∉ W}, {t | ∀ y ∈ B, (y, t) ∉ W}, ?_, ?_, ?_⟩
    · exact not_prox_of_forall hW (fun p hp hpAC => hpAC.2 p.1 hpAC.1 hp)
    · exact not_prox_of_forall hW (fun p hp hpBD => hpBD.2 p.1 hpBD.1 hp)
    · ext t
      simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]
      by_contra hn
      push Not at hn
      obtain ⟨⟨x, hxA, hxt⟩, ⟨y, hyB, hyt⟩⟩ := hn
      have hty : (t, y) ∈ W := swap_mem_of_isDiag (hU.diag W hW) hyt
      have hxy : (x, y) ∈ V := hWV ⟨t, hxt, hty⟩
      have hm : (x, y) ∈ V ∩ (A ×ˢ B) := ⟨hxy, hxA, hyB⟩
      rw [hVe] at hm
      exact Set.notMem_empty _ hm

/-- Engelking 8.4.5. Unfolding the definition: `A` is close to `B` for the proximity induced by a uniformity `U`
exactly when, for every entourage `V ∈ U`, there are points `x ∈ A` and `y ∈ B` with `(x, y) ∈ V`. -/
theorem proxOfUniformity_iff_forall_exists {X : Type u} {U : Set (Set (X × X))} (A B : Set X) :
    proxOfUniformity U A B ↔ ∀ V ∈ U, ∃ x ∈ A, ∃ y ∈ B, DistLT V x y := by
  constructor
  · intro h V hV
    obtain ⟨p, hpV, hp⟩ := h V hV
    exact ⟨p.1, hp.1, p.2, hp.2, hpV⟩
  · intro h V hV
    obtain ⟨x, hx, y, hy, hxy⟩ := h V hV
    exact ⟨(x, y), hxy, hx, hy⟩

/-- Engelking 8.4.5. The topology induced by the proximity `proxOfUniformity U` on `X` coincides with the topology
`topOfUniformity U hU` induced by the uniformity `U`. -/
theorem proxTopology_proxOfUniformity_eq_topOfUniformity {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) :
    proxTopology (isProximity_proxOfUniformity hU) = topOfUniformity U hU := by
  refine TopologicalSpace.ext (funext fun G => propext ?_)
  show proxClosure (proxOfUniformity U) Gᶜ = Gᶜ ↔ ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G
  constructor
  · intro h x hx
    by_contra hn
    have hcl : x ∈ proxClosure (proxOfUniformity U) Gᶜ := by
      show ∀ V ∈ U, (V ∩ ({x} ×ˢ Gᶜ)).Nonempty
      intro V hV
      have hnV : ¬ ballOf x V ⊆ G := fun hsub => hn ⟨V, hV, hsub⟩
      obtain ⟨y, hyB, hyG⟩ := Set.not_subset.1 hnV
      exact ⟨(x, y), hyB, Set.mem_singleton x, hyG⟩
    rw [h] at hcl
    exact hcl hx
  · intro h
    refine Set.Subset.antisymm ?_ (subset_proxClosure (isProximity_proxOfUniformity hU) _)
    intro x hx
    by_contra hxG
    have hxG' : x ∈ G := not_not.1 hxG
    obtain ⟨V, hV, hsub⟩ := h x hxG'
    obtain ⟨⟨a, b⟩, hpV, ha, hb⟩ := hx V hV
    have hax : a = x := ha
    subst hax
    exact hb (hsub hpV)

end Engelking
