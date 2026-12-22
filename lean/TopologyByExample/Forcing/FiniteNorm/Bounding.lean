/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Decide
public import TopologyByExample.Forcing.FiniteNorm.Iterand

/-!
# The forcing with good families is almost bounding

For each name of a function there is a fusion which decides its value at `i` on the nodes meeting
the window with the number `i`. This gives a bound `g` in the ground model. For any infinite
set `A` in the ground model, the limit which uses only the windows with numbers in `A` forces that
the function is bounded by `g` infinitely often in `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem
open PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r : Pre} {o t : Finset ℕ} {D : ZFSet.{u}}

/-- The condition `C` decides the value at `n`, according to the table `D`. -/
def Dec (D : ZFSet.{u}) (n : ℕ) (C : Pre) : Prop :=
  ∃ x ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair (cd C) (ZFSet.pair (en n) x) ∈ D

/-- Deciding a value is definable. -/
theorem def_dec (hD : D ∈ V) {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term V n) {P : (ℕ → ZFSet.{u}) → Pre}
    (hP : PTerm V P) : DefinablePred V (fun ρ ↦ Dec D (n ρ) (P ρ)) := by
  have h1 := (DefTerm.en hn).shift
  have h2 := (DefTerm.cd hP).shift
  unfold Dec
  zfdef [h1, h2]

/-- The class of conditions below `p` is closed under the operations. -/
theorem opClosed_below (p : Pre) : OpClosed (fun C ↦ RealP V C ∧ FLe C p) where
  part _ _ _ h := ⟨opClosed_realP.part _ _ _ h.1, (part_fle _ _ _).trans h.2⟩
  glue _ _ _ _ h h' := ⟨opClosed_realP.glue _ _ _ _ h.1 h'.1, h'.2.refine,
    Set.union_subset (fun _ hu ↦ h.2.sub hu.1) h'.2.sub⟩
  restrict _ _ _ h := ⟨opClosed_realP.restrict _ _ _ h.1, (restrict_fle _ _ _).trans h.2⟩
  trim _ _ h := ⟨opClosed_realP.trim _ _ h.1, (trim_fle _ _).trans h.2⟩

/-- The forcing with good families is almost bounding. -/
theorem fkPoset_almostBounding : AlmostBounding V (fkPoset V) := by
  intro x hx D hT
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
  have hω := omega_mem (M := V)
  have hopen (n : ℕ) : IsOpenIn V (Dec D n) := fun C C' u ⟨x, hx, h⟩ hC' hc hle ↦ by
    obtain ⟨C₀, o₀, h1, h2, he⟩ := mem_P_iff.mp (hT.sub _ _ _ h).1
    obtain rfl := cd_injective he
    exact ⟨x, hx, hT.down _ _ _ _ h (cd_le hC' h1 hc h2 hle)⟩
  have hdef (n : ℕ) : DefP V (Dec D n) := def_dec hT.mem (.const n) (.dp (.var 0))
  -- the fusion
  obtain ⟨P, w, h0, hf, hKP, hG, hP, hw⟩ := exists_decided_fusion
    (K := fun C ↦ RealP V C ∧ FLe C p) (D := fun i t C ↦ AllIn (Dec D (i + 1)) C t)
    (def_realP.and (by pdef [PTerm.const hp, PTerm.fle])) (fun _ h ↦ h.1) (opClosed_below p)
    (by
      have h (n : (ℕ → ZFSet.{u}) → ℕ) (P : (ℕ → ZFSet.{u}) → Pre) (hn : Term V n)
        (hP : PTerm V P) := def_dec hT.mem hn hP
      unfold AllIn
      pdef [h])
    (fun i t C C' _ hC' _ hc hle h ↦ h.mono (hopen _) hC'.1 hc hle)
    (fun i t C hC hCt ↦ by
      obtain ⟨q, h1, h2, h3, v, -, h4⟩ := exists_pure_decision (p := C) (k := 1)
        (E := fun _ ↦ Dec D (i + 1)) (fun _ ↦ hdef _) (fun _ ↦ hopen _) (fun r u hr hru hrC ↦ by
          obtain ⟨y, hy, x, hyx⟩ := hT.dense _ (en_mem_omega (i + 1)) _
            (cd_le hr hp hru hpo (hrC.trans hC.2))
          obtain ⟨r', u', -, hr', -, hru', -, rfl, hle⟩ := le_cd_iff.mp hy
          exact ⟨r', u', hr', hru', hle, 0, Nat.one_pos, x, (hT.sub _ _ _ hyx).2.2, hyx⟩) hC.1 hCt
      exact ⟨q, ⟨h1, h3.trans hC.2⟩, h2, h3, h4⟩)
    ⟨hp, .refl p⟩ hpo
  -- the bound
  let B (n : ℕ) (s : Finset ℕ) : Pre := above s (part (low (w n) s) (w n) (P n))
  let R (n k : ZFSet.{u}) : Prop := ∀ s, s ∈ (P (de ℕ n)).S → (∀ a ∈ s, a < w (de ℕ n + 1)) →
    ∀ x ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair (cd (B (de ℕ n) s)) (ZFSet.pair (en (de ℕ n)) x) ∈ D → x ⊆ k
  have hR : Definable2 V R := by
    have hD := hT.mem
    have h1 : DefTerm V (fun ρ ↦ cd (B (de ℕ (ρ 2)) (de (Finset ℕ) (ρ 1)))) := by
      refine .cd ?_
      simp only [B]
      pdef [PTerm.at hP, Term.at hw, PTerm.part, Term.low]
    have h2 : DefTerm V (fun ρ ↦ en (de ℕ (ρ 2))) := DefTerm.en (.ofDef (.var 2))
    have h3 : DefinablePred V (fun ρ ↦ ∀ x ∈ (ZFSet.omega : ZFSet.{u}),
        ZFSet.pair (cd (B (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 0))))
          (ZFSet.pair (en (de ℕ (ρ 1))) x) ∈ D → x ⊆ ρ 2) := by
      zfdef [h1, h2]
    have h4 : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 0) ∈ (P (de ℕ (ρ 1))).S) := by
      pdef [PTerm.at hP]
    have h5 : DefinablePred V (fun ρ ↦ ∀ a ∈ de (Finset ℕ) (ρ 0), a < w (de ℕ (ρ 1) + 1)) := by
      pdef [Term.at hw]
    unfold Definable2
    exact all_coded (h4.imp (h5.imp h3))
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hω hω hR fun n hn ↦ by
    have key (s : Finset ℕ) : ∃ k, ∀ x ∈ (ZFSet.omega : ZFSet.{u}),
        ZFSet.pair (cd (B (de ℕ n) s)) (ZFSet.pair (en (de ℕ n)) x) ∈ D → x ⊆ zfNat k := by
      by_cases h : ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
          ZFSet.pair (cd (B (de ℕ n) s)) (ZFSet.pair (en (de ℕ n)) x) ∈ D
      · obtain ⟨x, hx, h⟩ := h
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hx
        exact ⟨k, fun y _ hy ↦ hT.uniq _ _ _ _ hy h ▸ subset_rfl⟩
      · exact ⟨0, fun x hx h' ↦ (h ⟨x, hx, h'⟩).elim⟩
    choose k hk using key
    refine ⟨_, zfNat_mem_omega ((Finset.range (w (de ℕ n + 1))).powerset.sup k),
      fun s _ hsw x hx h ↦ (hk s x hx h).trans (zfNat_subset_iff.mpr (Finset.le_sup
        (Finset.mem_powerset.mpr fun a ha ↦ Finset.mem_range.mpr (hsw a ha))))⟩
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgf⟩, fun A hA hAi ↦ ?_⟩
  -- the limit along the given set
  have hI : FilterMiller.Real V (rd ℕ A) := by
    have : st (rd ℕ A) = A := by
      ext x
      rw [mem_st]
      exact ⟨fun ⟨a, ha, h⟩ ↦ h ▸ ha, fun h ↦ ⟨de ℕ x, by
        change en _ ∈ A
        rwa [en_de (hAi.1 h)], (en_de (hAi.1 h)).symm⟩⟩
    unfold FilterMiller.Real
    rwa [this]
  have hq := realP_limit (o := o) hP hw hI
  have hqo : FCond (limit P w o (rd ℕ A)) o := hf.limit_cond fun n ↦ by
    obtain ⟨m, hm, hnm⟩ := hAi.2 _ (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hAi.1 hm)
    exact ⟨m, hm, ((zfNat_mem_zfNat_iff _ _).mp hnm).le⟩
  refine ⟨_, cd_le hq hp hqo hpo (h0 ▸ hf.limit_le _ 0), fun m hm y hy ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨r, v, -, hr, -, hrv, -, rfl, hrq⟩ := le_cd_iff.mp hy
  obtain ⟨i, hi, hmi, u, hu, s, hs, hsw, hlow, hne, hsp, hle⟩ := hf.exists_node hrv hrq m
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  obtain ⟨x, hx, hxD⟩ := hG j _ hlow (fun _ ↦ lt_of_mem_low) s hsp hne.symm
  have hB : FCond (B (j + 1) s) s :=
    ((hf.cond (j + 1)).part hlow fun _ ↦ lt_of_mem_low).above hsp
  have hBr : RealP V (B (j + 1) s) := (opClosed_realP.part _ _ _ (hKP _).1).above s
  refine ⟨_, cd_le (hr.above u) hr (hrv.above hu) hrv (above_fle u r), zfNat (j + 1), hi,
    (zfNat_mem_zfNat_iff _ _).mpr hmi, x,
    hT.down _ _ _ _ hxD (cd_le (hr.above u) hBr (hrv.above hu) hB hle), ?_⟩
  have := hgR _ (zfNat_mem_omega (j + 1)) s
  rw [show de ℕ (zfNat.{u} (j + 1)) = j + 1 from de_en (j + 1)] at this
  exact this hsp.1 hsw x hx hxD

end TopologyByExample.Forcing.FiniteNorm
