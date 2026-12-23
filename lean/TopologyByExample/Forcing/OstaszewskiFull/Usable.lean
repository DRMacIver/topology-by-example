/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.OstaszewskiFull.Tree
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Usable parts of the members of a family

A finite set `E` is usable for a family `B` if some members of `B` contain `E` and have their other
elements outside any given finitely many sets of the system. The part of a member of `B` below the
height of a countable elementary submodel containing `B` is usable. If the system is full, then
usable sets contained in a neighbourhood of a late point extend to members with this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T A B D E F K a c n p q θ : ZFSet.{u}}

/-- Some members of `B` contain `E` and have their other elements outside any given finitely many
sets of the system. -/
@[expose] def Usable (V : Set ZFSet.{u}) [TransitiveModel V] (T B E : ZFSet.{u}) : Prop :=
  ∀ c ∈ codes V, ∃ G ∈ B, E ⊆ G ∧ ∀ x ∈ G, x ∈ E ∨ ¬ Cov V T c x

/-- Being usable is definable. -/
theorem definable_usable (hT : T ∈ V) : Definable2 V (Usable V T) := by
  refine ((PureDelta0.ball 2 (.bex 1 ((PureDelta0.subset 3 0).and (.ball 0 ((PureDelta0.mem 0 4).or
    (delta0_cov 7 6 2 0 8).not))))).toDefinable2 (M := V) [codes V, T, aleph1In V, ZFSet.omega]
    (by simp [hT, aleph1In_mem, omega_mem, codes_mem])).of_iff fun _ _ ↦ Iff.rfl

theorem Usable.mono {B' : ZFSet.{u}} (h : Usable V T B E) (hB : B ⊆ B') : Usable V T B' E :=
  fun c hc ↦ let ⟨G, hG, h⟩ := h c hc; ⟨G, hB hG, h⟩

/-- The part of a member below the height of a submodel is usable. -/
theorem usable_cut (hle : ∀ a ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ∀ b, Nb T a n b → b = a ∨ b ∈ a)
    (hK : Model V θ K) (hT : T ∈ K) (hB : B ∈ K) (hC : codes V ∈ K) (hBs : B ⊆ finSets V)
    (hF : F ∈ B) : Usable V T B (F ∩ Model.height V K) := by
  have h1 := hK.aleph1 hT
  have hω := hK.omega_mem hT
  have hFf := mem_finSets.mp (hBs hF)
  have hE : F ∩ Model.height V K ∈ K := hK.finite_mem hT
    (hFf.2.subset fun x hx ↦ (ZFSet.mem_inter.mp hx).1)
    fun x hx ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hx).2).1
  by_contra hno
  unfold Usable at hno
  push Not at hno
  obtain ⟨c, hcK, hc, h⟩ := hK.witness hC (P := fun c ↦ ∀ G ∈ B, F ∩ Model.height V K ⊆ G →
      ∃ x ∈ G, x ∉ F ∩ Model.height V K ∧ Cov V T c x)
    (.ball 1 ((PureDelta0.subset 3 0).imp (.bex 0 ((PureDelta0.mem 0 4).not.and
      (delta0_cov 6 5 2 0 7)))))
    [B, F ∩ Model.height V K, T, aleph1In V, ZFSet.omega] (by simp [hB, hE, hT, h1, hω])
    (fun _ _ ↦ Iff.rfl) hno
  obtain ⟨β, hβK, hβ, hcβ⟩ := hK.witness h1 (P := fun β ↦ ∀ x ∈ aleph1In V, Cov V T c x → x ∈ β)
    (.ball 1 ((delta0_cov 2 3 4 0 5).imp (PureDelta0.mem 0 1)))
    [aleph1In V, T, c, ZFSet.omega] (by simp [hT, h1, hω, hcK])
    (fun _ _ ↦ Iff.rfl) (let ⟨β, hβ, h⟩ := exists_bound_cov hle hc; ⟨β, hβ, fun x _ ↦ h x⟩)
  obtain ⟨x, hx, hxE, hcx⟩ := h F hF fun x hx ↦ (ZFSet.mem_inter.mp hx).1
  have hxβ := hcβ x (hFf.1 hx) hcx
  exact hxE (ZFSet.mem_inter.mpr ⟨hx, mem_height
    (hK.countable_subset hβK (isCountableIn_of_mem_aleph1In hβ) hxβ) (hFf.1 hx)⟩)

/-- **Reflection of usable sets.** A usable set contained in a neighbourhood of a late point
extends to a member in the submodel which is contained in this neighbourhood. -/
theorem Usable.reflect (h : IsDenseSystemIn V T) (hf : IsFullIn V T) (hK : Model V θ K)
    (hT : T ∈ K) (hB : B ∈ K) (hS : finSets V ∈ K) (hBs : B ⊆ finSets V) (hBm : Small V B)
    (hE : E ∈ K) (hu : Usable V T B E) (hn : n ∈ ZFSet.omega.{u}) (ha : a ∈ aleph1In V)
    (haK : a ∉ Model.height V K) (hEa : Near T a n E) : ∃ G ∈ B, G ∈ K ∧ Near T a n G := by
  let Y := ZFSet.sep (fun F ↦ ∃ G ∈ B, F ⊆ G ∧ ∀ x ∈ G, x ∈ E ∨ x ∈ F) (finSets V)
  have hY : Y ∈ K := hK.sep hS (.bex 1 ((PureDelta0.subset 1 0).and (.ball 0
    ((PureDelta0.mem 0 4).or (PureDelta0.mem 0 2))))) [B, E] (by simp [hB, hE]) fun _ _ ↦ Iff.rfl
  have hYm : Small V Y := hBm.imp (fun ⟨β, hβ, h⟩ ↦ ⟨β, hβ, fun F hF x hx ↦ by
      obtain ⟨-, G, hG, hFG, -⟩ := ZFSet.mem_sep.mp hF
      exact h G hG (hFG hx)⟩) fun ⟨k, h⟩ ↦ ⟨k, fun F hF ↦ by
      obtain ⟨-, G, hG, hFG, -⟩ := ZFSet.mem_sep.mp hF
      exact (Set.encard_le_encard fun x hx ↦ hFG hx).trans (h G hG)⟩
  have hYu : Unbdd V T Y := fun c hc ↦ by
    obtain ⟨G, hG, -, h⟩ := hu c hc
    have hGf := mem_finSets.mp (hBs hG)
    refine ⟨ZFSet.sep (fun x ↦ x ∉ E) G, ZFSet.mem_sep.mpr ⟨mem_finSets.mpr
      ⟨fun x hx ↦ hGf.1 (ZFSet.sep_subset hx), hGf.2.subset fun x hx ↦ ZFSet.sep_subset hx⟩,
      G, hG, ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun x hx ↦ ?_⟩
    · by_cases hxE : x ∈ E
      exacts [.inl hxE, .inr (ZFSet.mem_sep.mpr ⟨hx, hxE⟩)]
    · obtain ⟨hx, hxE⟩ := ZFSet.mem_sep.mp hx
      exact (h x hx).resolve_left hxE
  obtain ⟨F, hF, hFK, hFa⟩ := h.reflect_family hK hT hY
    (hf Y (hK.trans hY) ZFSet.sep_subset hYm hYu) ha haK hn
  obtain ⟨G, hGK, hG, -, hx⟩ := hK.witness hB (P := fun G ↦ F ⊆ G ∧ ∀ x ∈ G, x ∈ E ∨ x ∈ F)
    ((PureDelta0.subset 1 0).and (.ball 0 ((PureDelta0.mem 0 3).or (PureDelta0.mem 0 2))))
    [F, E] (by simp [hFK, hE]) (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hF).2
  exact ⟨G, hG, hGK, fun x hxG ↦ (hx x hxG).elim (hEa x) (hFa x)⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- **Criterion.** To settle the families which are forced to be unbounded by some condition it is
enough to settle those which are forced to be unbounded by the weakest condition. -/
theorem isFullIn_extend_of_one (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ A ∈ M.carrier, A ⊆ finSets M.carrier → Small M.carrier A → ∀ D, IsFamily P A D →
      (∀ r ∈ P.P, ∀ c ∈ codes M.carrier, ∃ s ∈ P.P, P.Le s r ∧
        ∃ F ∈ A, Miss M.carrier T c F ∧ ZFSet.pair s F ∈ D) → ∀ p ∈ P.P,
        ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D q β) :
    IsFullIn (M.extend P hG).carrier T := by
  refine isFullIn_extend hG h1 hT fun A hA hAs hAm D hD p hp hl ↦ ?_
  have hPM := P.P_mem
  have hle := definable_le P
  have hDM := hD.mem
  have hpM := TransitiveModel.trans hPM hp
  let D' := ZFSet.sep (fun z ↦ z ∈ D ∨ ∃ s ∈ P.P, ∃ F ∈ A, z = ZFSet.pair s F ∧
    ¬ ∃ t ∈ P.P, P.Le t s ∧ P.Le t p) (ZFSet.prod P.P A)
  have hm {s F : ZFSet.{u}} : ZFSet.pair s F ∈ D' ↔ s ∈ P.P ∧ F ∈ A ∧ (ZFSet.pair s F ∈ D ∨
      ¬ ∃ t ∈ P.P, P.Le t s ∧ P.Le t p) := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hs, hF, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩,
      h.imp_right fun h ↦ ⟨s, hs, F, hF, rfl, h⟩⟩⟩
    rintro ⟨h, h'⟩
    obtain ⟨hs, hF⟩ := ZFSet.pair_mem_prod.mp h
    refine ⟨hs, hF, h'.imp_right ?_⟩
    rintro ⟨s', -, F', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hD' : IsFamily P A D' := by
    refine ⟨sep_mem_of_definable (by zfdef [hle]) (prod_mem hPM hA), ZFSet.sep_subset,
      fun {s t F} hs hts ↦ ?_⟩
    obtain ⟨-, hF, hs⟩ := hm.mp hs
    exact hm.mpr ⟨hts.mem_left, hF, hs.imp (hD.down · hts)
      fun h ⟨r, hr, hrt, hrp⟩ ↦ h ⟨r, hr, hrt.trans hts, hrp⟩⟩
  obtain ⟨q, hq, β, hβ, hs⟩ := h A hA hAs hAm D' hD' (fun r hr c hc ↦ by
    by_cases hrp : ∃ t ∈ P.P, P.Le t r ∧ P.Le t p
    · obtain ⟨t, ht, htr, htp⟩ := hrp
      obtain ⟨s, hs, hst, F, hF, hcF, h⟩ := hl t ht htp c hc
      exact ⟨s, hs, hst.trans htr, F, hF, hcF, hm.mpr ⟨hs, hF, .inl h⟩⟩
    · obtain ⟨-, -, -, F, hF, hcF, -⟩ := hl p hp (.refl hp) c hc
      exact ⟨r, hr, .refl hr, F, hF, hcF, hm.mpr ⟨hr, hF, .inr hrp⟩⟩) p hp
  refine ⟨q, hq, β, hβ, fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨s, hs, hsr, F, hF, hFa, h⟩ := hs a ha hβa n hn r hr hrq
  exact ⟨s, hs, hsr, F, hF, hFa, (hm.mp h).2.2.resolve_right fun h ↦
    h ⟨s, hs, .refl hs, hsr.trans (hrq.trans hq)⟩⟩

end TopologyByExample.Forcing.SubOstaszewski
