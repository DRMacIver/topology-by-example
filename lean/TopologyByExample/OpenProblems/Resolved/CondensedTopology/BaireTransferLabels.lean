/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferReal
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Labels of conditions that are respected by a Hechler real

The generic filter of a coded copy of Hechler forcing consists of the labels of the conditions
whose stem is an initial segment of the generic real and whose bound is respected after the stem.
The label of a condition can be decoded from the order of the copy and the codes alone.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

variable {U : Set ZFSet.{u}} [TransitiveModel U] {O C R e g h ξ s t r φ ψ χ : ZFSet.{u}}

/-- Two conditions which are respected by a real have a common extension. -/
theorem exists_common_of_respects (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h) (hs : s ∈ natSeqs)
    (ht : t ∈ natSeqs) (hφ : φ ∈ funsIn U natSeqs ZFSet.omega)
    (hψ : ψ ∈ funsIn U natSeqs ZFSet.omega)
    (h1 : s ⊆ h) (h1' : ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, s ⊆ v → snoc v a ⊆ h →
      apply φ v ⊆ a) (h2 : t ⊆ h) (h2' : ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, t ⊆ v →
        snoc v a ⊆ h → apply ψ v ⊆ a) :
    ∃ r ∈ natSeqs.{u}, ∃ χ ∈ funsIn U natSeqs ZFSet.omega, HLe r χ s φ ∧ HLe r χ t ψ := by
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ U := omega_mem
  have hφf := ((mem_funsIn hF hw).mp hφ).2
  have hψf := ((mem_funsIn hF hw).mp hψ).2
  have hφU := ((mem_funsIn hF hw).mp hφ).1
  have hψU := ((mem_funsIn hF hw).mp hψ).1
  obtain ⟨χ, hχ, hχf, hχv⟩ := exists_selector_of_definable hF hw (M := U)
    (P := fun v m ↦ apply φ v ⊆ m ∧ apply ψ v ⊆ m) (by zfdef) fun v hv ↦ by
      have ha := apply_mem_codomain hφf hv
      have hb := apply_mem_codomain hψf hv
      rcases (isOrdinal_omega.mem ha).subset_total (isOrdinal_omega.mem hb) with hab | hab
      exacts [⟨_, hb, hab, fun _ h ↦ h⟩, ⟨_, ha, fun _ h ↦ h, hab⟩]
  have hχ' := (mem_funsIn hF hw).mpr ⟨hχ, hχf⟩
  rcases stems_linear hh hs ht h1 h2 with hst | hst
  · exact ⟨t, ht, χ, hχ', ⟨hst, fun u hu ↦ (hχv u hu).1, fun u hu k hk hsu hut ↦
      h1' u hu k hk hsu (hut.trans h2)⟩, fun _ h ↦ h, fun u hu ↦ (hχv u hu).2,
        fun u hu k hk hsu hut ↦ h2' u hu k hk hsu (hut.trans h2)⟩
  · exact ⟨s, hs, χ, hχ', ⟨fun _ h ↦ h, fun u hu ↦ (hχv u hu).1, fun u hu k hk hsu hut ↦
      h1' u hu k hk hsu (hut.trans h1)⟩, hst, fun u hu ↦ (hχv u hu).2,
        fun u hu k hk hsu hut ↦ h2' u hu k hk hsu (hut.trans h1)⟩

/-- A condition respected by the generic real has its label in the generic filter. -/
theorem mem_of_respects (hc : IsCodedCopy U O C R e) (hg : IsGenericSet U O R g) (ho : O ∈ U)
    (he : e ∈ U) (hξ : ξ ∈ O) (hs : s ∈ natSeqs) (hφ : φ ∈ funsIn U natSeqs ZFSet.omega)
    (hξe : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) (h1 : s ⊆ codedReal C g)
    (h2 : ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, s ⊆ v → snoc v a ⊆ codedReal C g →
      apply φ v ⊆ a) : ξ ∈ g := by
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ U := omega_mem
  have hf : funsIn U natSeqs.{u} ZFSet.omega ∈ U := funsIn_mem hF hw
  have hsU := trans hF hs
  have hφU := trans hf hφ
  let D := ZFSet.sep (fun η ↦ ∃ r ∈ natSeqs.{u}, ∃ χ ∈ funsIn U natSeqs.{u} ZFSet.omega.{u},
    ZFSet.pair η (ZFSet.pair r χ) ∈ e ∧ (HLe r χ s φ ∨ ∀ r' ∈ natSeqs.{u},
      ∀ χ' ∈ funsIn U natSeqs.{u} ZFSet.omega.{u}, HLe r' χ' r χ → ¬ HLe r' χ' s φ)) O
  have hD : D ∈ U := sep_mem_of_definable (by unfold HLe snoc; zfdef) ho
  obtain ⟨η, hη, hηD⟩ := hg.meets D hD fun ζ hζ ↦ by
    obtain ⟨t, ht, ψ, hψ, hζe⟩ := hc.total ζ hζ
    by_cases hex : ∃ r' ∈ natSeqs.{u}, ∃ χ' ∈ funsIn U natSeqs.{u} ZFSet.omega.{u}, HLe r' χ' t ψ ∧
        HLe r' χ' s φ
    · obtain ⟨r, hr, χ, hχ, h3, h4⟩ := hex
      obtain ⟨η, hη, hηe⟩ := hc.surj r hr χ hχ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, r, hr, χ, hχ, hηe, .inl h4⟩,
        (hc.le_iff η hη ζ hζ r hr t ht χ hχ ψ hψ hηe hζe).mpr h3⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, t, ht, ψ, hψ, hζe, .inr fun r' hr χ' hχ h3 h4 ↦
        hex ⟨r', hr, χ', hχ, h3, h4⟩⟩, (hc.le_iff ζ hζ ζ hζ t ht t ht ψ hψ ψ hψ hζe hζe).mpr .refl⟩
  obtain ⟨hηO, r, hr, χ, hχ, hηe, hor⟩ := ZFSet.mem_sep.mp hηD
  obtain ⟨h3, h4⟩ := codedReal_bound hc hg ho he hη hr hχ hηe
  rcases hor with hle | hno
  · exact hg.up η hη ξ ((hc.le_iff η hηO ξ hξ r hr s hs χ hχ φ hφ hηe hξe).mpr hle)
  obtain ⟨r', hr', χ', hχ', h5, h6⟩ := exists_common_of_respects
    (codedReal_isFunc hc hg ho he) hr hs hχ hφ h3 h4 h1 h2
  exact (hno r' hr' χ' hχ' h5 h6).elim

/-- The number `ξ` lies below the code of the triple of `s`, `v` and `m`, as read from the relation
`E`. -/
@[expose] def Below (O C : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop) (ξ s v m : ZFSet.{u}) :
    Prop :=
  ∃ n ∈ O, ZFSet.pair (ZFSet.pair (ZFSet.pair s v) m) n ∈ C ∧ E ξ n

/-- The stems in the class `St` respect the condition with the label `ξ`, which is decoded from
the relation `E`. -/
@[expose] def Respects (O C : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop)
    (St : ZFSet.{u} → Prop) (ξ : ZFSet.{u}) : Prop :=
  ∃ s ∈ natSeqs.{u}, Below O C E ξ s ∅ ∅ ∧ (∀ t ∈ natSeqs.{u}, Below O C E ξ t ∅ ∅ → t ⊆ s) ∧ St s ∧
    ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, s ⊆ v → St (snoc v a) → ∀ m ∈ ZFSet.omega.{u},
      Below O C E ξ s v m → m ⊆ a

/-- The generic filter consists of the labels that are respected by the stems. -/
theorem mem_iff_respects (hc : IsCodedCopy U O C R e) (hg : IsGenericSet U O R g) (ho : O ∈ U)
    (he : e ∈ U) (hξ : ξ ∈ O) {E : ZFSet.{u} → ZFSet.{u} → Prop}
    (hE : ∀ n ∈ O, E ξ n ↔ ZFSet.pair ξ n ∈ R) {St : ZFSet.{u} → Prop}
    (hSt : ∀ s ∈ natSeqs.{u}, St s ↔ s ∈ codedStems C g) : Respects O C E St ξ ↔ ξ ∈ g := by
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have h0 : (∅ : ZFSet.{u}) ∈ natSeqs.{u} := empty_mem_finSeqs_omega
  obtain ⟨s, hs, φ, hφ, hξe⟩ := hc.total ξ hξ
  have hφf := ((mem_funsIn hF omega_mem).mp hφ).2
  have hSt' {s} (hs : s ∈ natSeqs) : St s ↔ s ⊆ codedReal C g :=
    (hSt s hs).trans (mem_codedStems_iff hc hg ho he hs)
  have hstem {t} (ht : t ∈ natSeqs) : Below O C E ξ t ∅ ∅ ↔ t ⊆ s := by
    constructor
    · rintro ⟨n, hn, hnC, h⟩
      exact (hc.stem hξ hs hφ hξe ht hn hnC).mp ((hE n hn).mp h)
    · intro h
      obtain ⟨n, hn, hnC⟩ := hc.total_code _ (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h0⟩, ZFSet.omega_zero⟩)
      exact ⟨n, hn, hnC, (hE n hn).mpr ((hc.stem hξ hs hφ hξe ht hn hnC).mpr h)⟩
  have hval {v m} (hv : v ∈ natSeqs) (hm : m ∈ ZFSet.omega) :
      Below O C E ξ s v m ↔ m ⊆ apply φ v := by
    constructor
    · rintro ⟨n, hn, hnC, h⟩
      exact (hc.value hξ hs hφ hξe hv hm hn hnC).mp ((hE n hn).mp h)
    · intro h
      obtain ⟨n, hn, hnC⟩ := hc.total_code _ (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hv⟩, hm⟩)
      exact ⟨n, hn, hnC, (hE n hn).mpr ((hc.value hξ hs hφ hξe hv hm hn hnC).mpr h)⟩
  constructor
  · rintro ⟨t, ht, h1, h2, h3, h4⟩
    obtain rfl : t = s := ((hstem ht).mp h1).antisymm (h2 s hs ((hstem hs).mpr fun _ h ↦ h))
    exact mem_of_respects hc hg ho he hξ hs hφ hξe ((hSt' hs).mp h3) fun v hv a ha hsv hva ↦
      h4 v hv a ha hsv ((hSt' (snoc_mem_finSeqs hv ha)).mpr hva) _ (apply_mem_codomain hφf hv)
        ((hval hv (apply_mem_codomain hφf hv)).mpr fun _ h ↦ h)
  · intro hξg
    obtain ⟨h1, h2⟩ := codedReal_bound hc hg ho he hξg hs hφ hξe
    exact ⟨s, hs, (hstem hs).mpr fun _ h ↦ h, fun t ht h ↦ (hstem ht).mp h, (hSt' hs).mpr h1,
      fun v hv a ha hsv hva m hm hb ↦ ((hval hv hm).mp hb).trans
        (h2 v hv a ha hsv ((hSt' (snoc_mem_finSeqs hv ha)).mp hva))⟩

assert_standard_axioms mem_iff_respects

end TopologyByExample.Forcing.Hechler
