/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Alephs
public import TopologyByExample.Forcing.DiamondModels.Colouring
public import TopologyByExample.Forcing.DiamondModels.Flip
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.NoNewReals.Reflect
import TopologyByExample.Forcing.Unpredictable.Limit
import all TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Splitting the chosen numbers with a generic coordinate

Suppose that a sequence `C` belongs to an early stage of an iteration. We show that the colouring
which reads the value at `(δ, n)` from the later coordinate `e(δ)` satisfies the conclusion of the
splitting diamond for `C`.

Otherwise some condition forces that `A` and the closed unbounded set `E` refute this. Take a
countable elementary submodel `N` which contains the data, such that the generic filter meets in
`N` the dense sets of `N`, and let `δ` be its set of countable ordinals. The coordinate `e(δ)` does
not belong to `N`. We move the filter at this coordinate, with the same coordinates later, such
that the colouring at `δ` splits the set of the numbers chosen by `A`. The new filter contains the
same conditions of `N`, thus `A ∩ δ` and `E ∩ δ` do not change. This is a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs
open RandomGuess (Has)
open PartitionTight (sep_mem_model)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {B Sh W Φ e : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- For each infinite set `X` of the extension given by `G`, the filter at `γ` can be moved by an
involution of the ground model such that all values occur at infinitely many members of `X`. -/
@[expose] def CanSplit (S : CSIterSpec M κ) (B Sh : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ κ), ∀ X ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G,
    (∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ X) →
      ∃ Φ ∈ M.carrier, IsInvolution B Φ ∧ SymmetricAt S hγ B Φ ∧ ∀ l ∈ ZFSet.omega,
        ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ X ∧ ∃ T ∈ coord G γ,
          ∀ t ∈ img B Φ T, ∀ k ∈ ZFSet.omega, Tr Sh t n k → k = l

/-- The set `A` and the closed unbounded set `E` refute the conclusion. -/
private def Fails (w W Φ C g A E : ZFSet.{u}) : Prop :=
  A ⊆ W ∧ PureDelta0.ClubAt W E ∧ ∀ δ ∈ E, ¬ SplitsAt w Φ C g A δ

private theorem fails_def (w W Φ C g A E : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Fails (ρ w) (ρ W) (ρ Φ) (ρ C) (ρ g) (ρ A) (ρ E)) :=
  (PureDelta0.subset A W).and ((PureDelta0.clubAt W E).and (PureDelta0.ball E
    (splits_def (w + 1) (Φ + 1) (C + 1) (g + 1) (A + 1) 0).not))

/-- **The colouring read from later coordinates splits the chosen numbers.** -/
theorem exists_splitting (hI : Invariant S ∅) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hproper : IsProperIn M.carrier (P S (ZFSet.mem_insert κ κ)))
    (hS : SubsetsOf S B) (hB : B ∈ M.carrier) (hBc : IsCountableIn M.carrier B)
    (hSh : Sh ∈ M.carrier) (hΦ : Φ ∈ M.carrier) (he : e ∈ M.carrier)
    (hef : IsInjection (aleph1In M.carrier) κ e) {α : ZFSet.{u}} (hα : α ∈ κ)
    (heα : ∀ δ d, ZFSet.pair δ d ∈ e → α ⊆ d)
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G)
    (hread : ∀ γ ∈ κ, ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, Reads Sh (coord G γ) n l ∧
      ∀ l' ∈ ZFSet.omega, Reads Sh (coord G γ) n l' → l' = l)
    (hsplit : CanSplit S B Sh G)
    {C : ZFSet.{u}} (hC : C ∈ carrier S (ZFSet.mem_insert_of_mem κ hα)
      (upTo S (ZFSet.mem_insert_of_mem κ hα) G)) :
    ∃ g ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G,
      IsColoring ZFSet.omega (aleph1In M.carrier) g ∧
      ∀ A ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G, A ⊆ aleph1In M.carrier →
        ∀ E ∈ genericExtension M.carrier (P S (ZFSet.mem_insert κ κ)).P G,
          PureDelta0.ClubAt (aleph1In M.carrier) E →
            ∃ δ ∈ E, SplitsAt ZFSet.omega Φ C g A δ := by
  have hκ := ZFSet.mem_insert κ κ
  have hαi := ZFSet.mem_insert_of_mem κ hα
  have hκo := csIter_isOrdinal S hκ
  have hακ := hκo.isTransitive α hα
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM := (P S hκ).P_mem
  obtain ⟨σC, hσC, hσCn, rfl⟩ := hC
  have hσCn' := isName_up (fun _ h ↦ mem_mono hκ hακ h) hσCn
  obtain ⟨ν, hν, hνn, hνv⟩ := exists_colouring_name (hb := hκ) hS hB hSh he hef.1
  have heκ {δ d : ZFSet.{u}} (h : ZFSet.pair δ d ∈ e) : δ ∈ aleph1In M.carrier ∧ d ∈ κ :=
    ZFSet.pair_mem_prod.mp (hef.1.1 h)
  refine ⟨val G ν, ⟨ν, hν, hνn, rfl⟩, fun δ hδ n hn ↦ ?_, ?_⟩
  · obtain ⟨d, hd, -⟩ := hef.1.2 δ hδ
    obtain ⟨l, hl, h1, h2⟩ := hread d (heκ hd).2 n hn
    exact ⟨l, hl, (hνv G hG δ d hd n hn l hl).mpr h1, fun l' hl' h ↦
      h2 l' hl' ((hνv G hG δ d hd n hn l' hl').mp h)⟩
  rintro _ ⟨σA, hσA, hσAn, rfl⟩ hAW _ ⟨σE, hσE, hσEn, rfl⟩ hE
  by_contra! hcon
  rw [val_upTo G hσCn] at hcon
  -- A condition which forces that the two sets refute the conclusion.
  obtain ⟨R, -, hRf, hRt⟩ := exists_forcing_relation M (P S hκ) (names := [σC, ν, σA, σE])
    (consts := [ZFSet.omega, aleph1In M.carrier, Φ])
    (fails_def 6 7 8 2 3 4 5).toPureFormula (Z := insert ∅ ∅)
    (insert_mem (empty_mem _) (empty_mem _))
    (by simpa using ⟨⟨hσC, hσCn'⟩, ⟨hν, hνn⟩, ⟨hσA, hσAn⟩, ⟨hσE, hσEn⟩⟩)
    (by simpa using ⟨hw, hWM, hΦ⟩)
  obtain ⟨p₀, hp₀, hpR⟩ := (hRt G hG ∅ (ZFSet.mem_insert _ _)).mp ⟨hAW, hE, hcon⟩
  have hforce {A : Set ZFSet.{u}} (hA : IsGeneric (P S hκ) A) (hp : p₀ ∈ A) :
      Fails ZFSet.omega (aleph1In M.carrier) Φ (val A σC) (val A ν) (val A σA) (val A σE) :=
    ((hRf p₀ ∅).mp hpR).2.2 A hA hp
  -- The submodel.
  let X := B ∪ aleph1In M.carrier
  let U := insert σA (insert σE (values (P S hκ).P))
  have hXM : X ∈ M.carrier := union_mem hB hWM
  have hUM : U ∈ M.carrier := insert_mem hσA (insert_mem hσE (values_mem hPM))
  have hTM : puts (P S hκ) X U ∈ M.carrier := puts_mem hXM hUM
  obtain ⟨θ, N, hm, hxs, hQ, q, hq, hqN⟩ := MeasuredModel.exists_model_generic hproper hG
    (xs := [p₀, B, U, puts (P S hκ) X U, aleph1In M.carrier, e, σA, σE])
    (by simpa using ⟨trans hPM (hG.subset hp₀), hB, hUM, hTM, hWM, he, hσA, hσE⟩)
  have hAN := meetsIn_of_isNGenericIn hm hG hq hqN
  have hp₀N := (hxs p₀ (by simp)).1
  have hBN := hm.countable_subset (hxs B (by simp)).1 hBc
  have hUN := (hxs U (by simp)).1
  have hTN := (hxs (puts (P S hκ) X U) (by simp)).1
  have hWN := (hxs (aleph1In M.carrier) (by simp)).1
  have heN := (hxs e (by simp)).1
  have hAσN := (hxs σA (by simp)).1
  have hEσN := (hxs σE (by simp)).1
  have hne : ∃ a, a ∈ N := ⟨_, hWN⟩
  have hBX : B ⊆ X := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hWX : aleph1In M.carrier ⊆ X := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hUv : ∀ p ∈ (P S hκ).P, ∀ d ∈ dom p, apply p d ∈ U := fun p hp d hd ↦
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (mem_values hp
      (pair_apply_mem ((mem_csIterP S hκ).mp hp).2.1 hd)))
  let δ := N ∩ aleph1In M.carrier
  obtain ⟨hδo, hδ⟩ := elemSubmodel_inter_aleph1In_isOrdinal hm.mem hm.regular hm.large hm.elem
  have hmδ {x : ZFSet.{u}} : x ∈ δ ↔ x ∈ N ∧ x ∈ aleph1In M.carrier := ZFSet.mem_inter
  -- The coordinate of `δ` does not belong to the submodel.
  obtain ⟨γ, hδγ, -⟩ := hef.1.2 δ hδ
  have hγ : γ ∈ κ := (heκ hδγ).2
  have hγN : γ ∉ N := fun h ↦ by
    obtain ⟨x, hxN, hx⟩ := hm.pick (A := ZFSet.sep (fun x ↦ ZFSet.pair x γ ∈ e)
      (aleph1In M.carrier)) (sep_mem_model hm hWN (by bdef hne))
      ⟨δ, ZFSet.mem_sep.mpr ⟨hδ, hδγ⟩⟩
    obtain ⟨hxW, hx⟩ := ZFSet.mem_sep.mp hx
    obtain rfl := hef.2 x hxW δ hδ γ hγ hx hδγ
    exact ZFSet.mem_irrefl δ (hmδ.mpr ⟨hxN, hδ⟩)
  -- The chosen numbers at `δ`.
  let Y := ZFSet.sep (fun n ↦ ChosenAt Φ (val G σC) (val G σA) δ n) ZFSet.omega
  have := transitiveModel_genericExtension hG
  have hMW := subset_genericExtension (P S hκ) hG.one_mem
  have hY : Y ∈ genericExtension M.carrier (P S hκ).P G := by
    have h1 : val G σC ∈ genericExtension M.carrier (P S hκ).P G := ⟨σC, hσC, hσCn', rfl⟩
    have h2 : val G σA ∈ genericExtension M.carrier (P S hκ).P G := ⟨σA, hσA, hσAn, rfl⟩
    refine sep_mem_of_definable (((chosen_def 1 2 3 4 0).toDefinable1
      (M := genericExtension M.carrier (P S hκ).P G) [Φ, val G σC, val G σA, δ] ?_).of_iff
        fun _ _ ↦ Iff.rfl) (hMW hw)
    simpa using ⟨hMW hΦ, h1, h2, hMW (trans hWM hδ)⟩
  -- The conclusion fails for `G`, thus `δ` belongs to `E` and the set `Y` is infinite.
  have hYiff {n : ZFSet.{u}} : n ∈ Y ↔ n ∈ ZFSet.omega ∧ ChosenAt Φ (val G σC) (val G σA) δ n :=
    ZFSet.mem_sep
  have hEδ {β : ZFSet.{u}} (hβ : β ∈ δ) : ∃ ξ ∈ val G σE, ξ ∈ N ∧ β ∈ ξ ∧ ξ ∈ δ := by
    obtain ⟨hβN, hβW⟩ := hmδ.mp hβ
    have hPN := hQ.carrier
    have hLN := hQ.order
    let F (p : ZFSet.{u}) := ∃ ξ ∈ aleph1In M.carrier, β ∈ ξ ∧
      ZFSet.pair ξ (ZFSet.pair σE p) ∈ puts (P S hκ) X U
    let D := ZFSet.sep (fun p ↦ F p ∨ ∀ r ∈ (P S hκ).P, ZFSet.pair r p ∈ (P S hκ).le → ¬ F r)
      (P S hκ).P
    have hD : D ∈ N := sep_mem_model hm hPN (by unfold F; bdef hne)
    obtain ⟨p, hp, hpN, hpD⟩ := hAN D hD ZFSet.sep_subset fun p hp ↦ by
      by_cases h : ∃ r ∈ (P S hκ).P, ZFSet.pair r p ∈ (P S hκ).le ∧ F r
      · obtain ⟨r, hr, hrp, h⟩ := h
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, hrp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp h' ↦ h ⟨r, hr, hrp, h'⟩⟩, .refl hp⟩
    have hσEU : σE ∈ U := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
    obtain ⟨hpP, h⟩ := ZFSet.mem_sep.mp hpD
    rcases h with h | h
    · obtain ⟨ξ, hξN, hξ⟩ := hm.pick (A := ZFSet.sep (fun ξ ↦ β ∈ ξ ∧
        ZFSet.pair ξ (ZFSet.pair σE p) ∈ puts (P S hκ) X U) (aleph1In M.carrier))
        (sep_mem_model hm hWN (by bdef hne)) (by
          obtain ⟨ξ, h1, h2⟩ := h
          exact ⟨ξ, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
      obtain ⟨hξW, hβξ, hξ⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨ξ, ((mem_puts (hWX hξW) hσEU hpP).mp hξ).mem_val hG hp (hm.trans hξN) hσE hσEn, hξN,
        hβξ, hmδ.mpr ⟨hξN, hξW⟩⟩
    · obtain ⟨ξ, hξ, hβξ⟩ := hE.2.1 β hβW
      have hξW := hE.1 hξ
      obtain ⟨r, hr, hrf⟩ := exists_putsIn hG (trans hWM hξW) hσE hσEn hξ
      obtain ⟨v, hv, hvr, hvp⟩ := hG.directed hr hp
      exact (h v (hG.subset hv) hvp ⟨ξ, hξW, hβξ, (mem_puts (hWX hξW) hσEU
        (hG.subset hv)).mpr (hrf.mono hvr)⟩).elim
  have hδ0 : δ ≠ ∅ := by
    obtain ⟨x, hxN, hx⟩ := hm.pick hWN ⟨_, omega_mem_aleph1In⟩
    exact fun h ↦ ZFSet.notMem_empty x (h ▸ hmδ.mpr ⟨hxN, hx⟩)
  have hδE : δ ∈ val G σE := hE.2.2 δ hδ hδ0 fun β hβ ↦ by
    obtain ⟨ξ, h1, -, h2, h3⟩ := hEδ hβ
    exact ⟨ξ, h1, h2, h3⟩
  have hYinf : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ∈ Y := by
    by_contra h
    refine hcon δ hδE fun h' ↦ (h fun m hm ↦ ?_).elim
    obtain ⟨n, hn, hmn, hc⟩ := h' m hm
    exact ⟨n, hn, hmn, hYiff.mpr ⟨hn, hc⟩⟩
  -- The moved filter.
  obtain ⟨Ψ, hΨ, hinv, hsym, hΨs⟩ := hsplit γ hγ Y hY hYinf
  have hsκ : insert γ γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hlim γ hγ)
  have hsub : insert γ γ ⊆ κ := hκo.isTransitive _ (hlim γ hγ)
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  have hγκ := hκo.isTransitive γ hγ
  obtain ⟨F, hF⟩ := exists_flip (hs := hsκ) hinv hB hΨ hsym
  have hI' : Invariant S (insert γ γ) := fun c hc _ ↦ hI c hc (ZFSet.notMem_empty c)
  obtain ⟨G', hG'⟩ := exists_twin hI' hsκ F κ hκ hsub G hG
  have hu := upTo_generic hsκ hsub hG
  have hbase : upTo S hsκ G' = shift S hsκ B Ψ (upTo S hsκ G) := hG'.base.trans (hF _ hu)
  have hlow : upTo S hγi G' = upTo S hγi G := by
    rw [← upTo_upTo (hb := hsκ) subset_succ, hbase, upTo_shift hinv hB hΨ hsym hu,
      upTo_upTo subset_succ]
  have hcoord : ∀ d ∈ κ, d ∈ N → coord G d = coord G' d := fun d hd hdN ↦ by
    by_cases hdγ : d ∈ γ
    · rw [← coord_upTo (hc := hγi) hγκ hG hdγ, ← hlow, coord_upTo hγκ hG'.right hdγ]
    · refine hG'.coord d hd fun h ↦ ?_
      rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact hγN hdN
      · exact hdγ h
  have hp₀' : p₀ ∈ G' := (same_mem hm hQ hTN hG hG'.right hAN hS hBN hBX hUN hUv hcoord
    (hG.subset hp₀) hp₀N).mp hp₀
  have hsame {t τ : ZFSet.{u}} (ht : t ∈ δ) (hτ : τ ∈ U) (hτN : τ ∈ N)
      (hn : IsName (P S hκ).P τ) : t ∈ val G τ ↔ t ∈ val G' τ :=
    same_val hm hQ hTN hG hG'.right hAN hS hBN hBX hUN hUv hcoord (hWX (hmδ.mp ht).2)
      (hmδ.mp ht).1 hτ hτN hn
  have hCs : val G' σC = val G σC := by
    have hαγ := heα δ γ hδγ
    rw [← val_upTo (hc := hαi) G' hσCn, ← val_upTo (hc := hαi) G hσCn,
      ← upTo_upTo (hb := hγi) hαγ, hlow, upTo_upTo hαγ]
  have hch {n : ZFSet.{u}} : ChosenAt Φ (val G' σC) (val G' σA) δ n ↔
      ChosenAt Φ (val G σC) (val G σA) δ n := by
    rw [hCs]
    refine exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_left fun hs ↦ ?_
    exact forall_congr' fun t ↦ forall_congr' fun ht ↦
      (hsame (hs ht) (ZFSet.mem_insert _ _) hAσN hσAn).symm
  obtain ⟨-, hE', hcon'⟩ := hforce hG'.right hp₀'
  have hδE' : δ ∈ val G' σE := hE'.2.2 δ hδ hδ0 fun β hβ ↦ by
    obtain ⟨ξ, h1, -, h2, h3⟩ := hEδ hβ
    exact ⟨ξ, (hsame h3 (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)) hEσN hσEn).mp h1,
      h2, h3⟩
  refine hcon' δ hδE' fun _ l hl m hm ↦ ?_
  obtain ⟨n, hn, hmn, hnY, T, hT, hTl⟩ := hΨs l hl m hm
  refine ⟨n, hn, hmn, (hνv G' hG'.right δ γ hδγ n hn l hl).mpr ⟨img B Ψ T, ?_, hTl⟩,
    hch.mpr (hYiff.mp hnY).2⟩
  have hi := ZFSet.mem_insert γ γ
  have hTu : T ∈ coord (upTo S hsκ G) γ := coord_upTo (hc := hsκ) hsub hG hi ▸ hT
  have hTP := (coord_generic hγ hu).subset hTu
  have hK := upTo_generic hγi subset_succ hu
  rw [← coord_upTo (hc := hsκ) hsub hG'.right hi, hbase, coord_shift hinv hB hΨ hsym hu]
  refine ⟨(hsym _ hK).img T hTP, ?_⟩
  rwa [hinv.img_img ((hsym _ hK).sub T hTP)]

end TopologyByExample.Forcing.DiamondModels
