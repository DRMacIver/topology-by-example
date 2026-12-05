import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_18

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.3. For a continuous surjection `f` of `X` onto `Y`, the following are
equivalent: `f` is a quotient mapping; a set `U ⊆ Y` is open exactly when its preimage is open;
a set `F ⊆ Y` is closed exactly when its preimage is closed; and the induced map from the
quotient by the relation `E(f)` onto `Y` is a homeomorphism. -/
theorem isQuotientMapping_tfae {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hs : Function.Surjective f) :
    [IsQuotientMapping f,
      ∀ U : Set Y, IsOpen (f ⁻¹' U) ↔ IsOpen U,
      ∀ F : Set Y, IsClosed (f ⁻¹' F) ↔ IsClosed F,
      IsHomeomorphism (Setoid.kerLift f)].TFAE := by
  classical
  -- `g` is the map induced on the quotient by `E(f)`, and `q` the natural mapping; `f = g ∘ q`.
  set g : Quotient (Setoid.ker f) → Y := Setoid.kerLift f with hg_def
  set q : X → Quotient (Setoid.ker f) := Quotient.mk (Setoid.ker f) with hq_def
  have hfg : ∀ x, f x = g (q x) := fun x => rfl
  have hqQ : IsQuotientMap q := isQuotientMap_quotient_mk'
  have hgb : Function.Bijective g := by
    refine ⟨Setoid.kerLift_injective f, fun y => ?_⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨q x, rfl⟩
  have hgc : Continuous g := by
    refine hqQ.continuous_iff.2 ?_
    have : g ∘ q = f := funext fun x => (hfg x).symm
    rw [this]
    exact hf
  tfae_have 1 → 2 := by
    intro h
    exact fun U => (isQuotientMapping_iff.1 h).2.isCoinducing.isOpen_preimage
  tfae_have 2 → 1 := by
    intro h
    exact isQuotientMapping_iff.2 ⟨hf, ⟨IsCoinducing.of_isOpen_preimage_iff_isOpen h, hs⟩⟩
  tfae_have 2 → 3 := by
    intro h F
    simpa only [Set.preimage_compl, isOpen_compl_iff] using h Fᶜ
  tfae_have 3 → 2 := by
    intro h U
    simpa only [Set.preimage_compl, isClosed_compl_iff] using h Uᶜ
  tfae_have 1 → 4 := by
    intro h
    have hqf : IsQuotientMap f := (isQuotientMapping_iff.1 h).2
    have hopen : IsOpenMap g := by
      intro V hV
      have key : f ⁻¹' (g '' V) = q ⁻¹' V := by
        ext x
        constructor
        · rintro ⟨v, hv, hvx⟩
          have hv' : v = q x := hgb.1 (hvx.trans (hfg x).symm)
          rw [hv'] at hv
          exact hv
        · intro hx
          exact ⟨q x, hx, (hfg x).symm⟩
      have hopenPre : IsOpen (f ⁻¹' (g '' V)) := by
        rw [key]
        exact continuous_quotient_mk'.isOpen_preimage _ hV
      exact hqf.isCoinducing.isOpen_preimage.1 hopenPre
    exact isHomeomorphism_iff.2 ⟨hgc, hopen, hgb⟩
  tfae_have 4 → 1 := by
    intro h
    have hg' : IsQuotientMap g := (isHomeomorphism_iff.1 h).isOpenMap.isQuotientMap
      (isHomeomorphism_iff.1 h).continuous hgb.2
    refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
    have : f = g ∘ q := funext hfg
    rw [this]
    exact hg'.comp hqQ
  tfae_finish

end Engelking
