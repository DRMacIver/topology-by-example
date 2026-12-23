/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Fusion

/-!
# Fusion of Mathias conditions with restricted infinite parts

In the fusion lemma for Mathias forcing the requirements are met by shrinking an arbitrary infinite
set. Here the infinite sets come from a given family, for example from a countable elementary
submodel. It is enough that the family is closed under removing initial segments, and that each
requirement can be met by a member of the family below any given member.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s A S X : ZFSet.{u}}

/-- Finitely many requirements are met at once by a member of the family. -/
private theorem exists_step_in (h : Cond N s A) (hSA : S ⊆ parts N A)
    (hSb : ∀ X ∈ S, ∀ m ∈ ZFSet.omega.{u}, ∃ Y ∈ S, Y ⊆ X ∧ ∀ k ∈ Y, m ∈ k)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hs : Hereditary N s A R)
    (hd : ∀ t, ∀ X ∈ S, Node s A t → Cond N t X → ∃ Y ∈ S, Y ⊆ X ∧ R t Y) (hX : X ∈ S) :
    ∃ Y ∈ S, Step s A R X Y := by
  have hSm {X} (hX : X ∈ S) := (mem_parts h.mem).mp (hSA hX)
  obtain ⟨-, hXA, hXi⟩ := hSm hX
  obtain ⟨k, hk⟩ := nonempty_of_inf hXi
  obtain ⟨m, hmX, hml⟩ := exists_least hXi.1 hk
  have hmo := hXi.1 hmX
  obtain ⟨Y₀, hY₀, hs₀, hb₀⟩ := hSb X hX m hmo
  obtain ⟨l, hl⟩ := mem_omega_iff.mp (ZFSet.omega_succ hmo)
  have hcond {t Y} (ht : Node s A t) (ha : Above t (zfNat l)) (hY : Y ∈ S) (hs : Y ⊆ Y₀) :
      Cond N t Y := by
    obtain ⟨hYN, -, hYi⟩ := hSm hY
    refine ⟨ht.seq h.seq h.inf.1, h.incr.trans ht h.inf.1, hYN, hYi, fun k hk v hv ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp (hl ▸ ha v hv) with rfl | h
    · exact hb₀ k (hs hk)
    · exact mem_trans_omega (hYi.1 hk) h (hb₀ k (hs hk))
  have key : ∀ U ⊆ {t | Node s A t ∧ Above t (zfNat l)}, U.Finite →
      ∃ Y ∈ S, Y ⊆ Y₀ ∧ ∀ t ∈ U, R t Y := by
    intro U hU hfin
    induction U, hfin using Set.Finite.induction_on with
    | empty => exact ⟨Y₀, hY₀, fun _ h ↦ h, by simp⟩
    | @insert t U _ _ ih =>
      obtain ⟨Y, hY, hYs, hYR⟩ := ih fun _ h ↦ hU (.inr h)
      obtain ⟨ht, hta⟩ := hU (.inl rfl)
      obtain ⟨Z, hZ, hZY, hZR⟩ := hd t Y hY ht (hcond ht hta hY hYs)
      refine ⟨Z, hZ, fun _ h ↦ hYs (hZY h), ?_⟩
      rintro w (rfl | hw)
      · exact hZR
      obtain ⟨hw', hwa⟩ := hU (.inr hw)
      exact hs _ _ _ hw' (hcond hw' hwa hY hYs) (hcond hw' hwa hZ fun _ h ↦ hYs (hZY h))
        (hSm hY).2.1 hZY (hYR w hw)
  obtain ⟨Y, hY, hYs, hYR⟩ := key _ subset_rfl (finite_nodes s A l)
  refine ⟨Y, hY, fun _ h ↦ hs₀ (hYs h), fun m' hm' hl' ↦ ?_⟩
  have he : m' = m := (hl' m hmX).elim id fun h1 ↦ (hml m' hm').elim Eq.symm
    fun h2 ↦ (ZFSet.mem_asymm h1 h2).elim
  subst he
  exact ⟨fun k hk ↦ hb₀ k (hYs hk), fun t ht htm ↦ hYR t
    ⟨(mem_nodes h.seq h.inf.1).mp ht, fun v hv ↦ hl ▸ ZFSet.mem_insert_iff.mpr (htm v hv)⟩⟩

/-- **Fusion in a family.** Requirements which can be met by members of a family `S` of infinite
sets, below any member of `S`, are met at all sequences built from one condition. This condition
need not have its infinite part in `S`. -/
theorem fusion_in (h : Cond N s A) (hS : S ∈ N) (hSA : S ⊆ parts N A) (hAS : A ∈ S)
    (hSb : ∀ X ∈ S, ∀ m ∈ ZFSet.omega.{u}, ∃ Y ∈ S, Y ⊆ X ∧ ∀ k ∈ Y, m ∈ k)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R) (hs : Hereditary N s A R)
    (hd : ∀ t, ∀ X ∈ S, Node s A t → Cond N t X → ∃ Y ∈ S, Y ⊆ X ∧ R t Y) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ ∀ t, Node s B t → R t (tail t B) := by
  obtain ⟨X₀, hX₀, -, h0⟩ := hd s A hAS .base h
  obtain ⟨f, hf, hf0, hstep⟩ := exists_omega_chain_of_step hS hX₀
    (definable_step h (R := fun _ ↦ R) (hR.reindex (· + 1)))
      fun _ _ X hX ↦ exists_step_in h hSA hSb hs hd hX
  refine fusion_of_chain h hs ?_ (hf0.symm ▸ h0) hstep
  obtain ⟨h1, h2⟩ := (mem_funsIn omega_mem hS).mp hf
  refine (mem_funsIn omega_mem (parts_mem h.mem)).mpr ⟨h1, fun z hz ↦ ?_, h2.2⟩
  obtain ⟨n, hn, X, hX, rfl⟩ := ZFSet.mem_prod.mp (h2.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hSA hX⟩

end TopologyByExample.Forcing.Mathias
