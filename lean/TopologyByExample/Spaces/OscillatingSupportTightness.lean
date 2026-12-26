/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupports
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Spaces.OscillatingSupports

/-!
# Tightness of the space of oscillating supports

Take a countable sequence of increasingly high bounds, allowing for
the ranks of the points selected by earlier finite tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingSupports

private theorem hits (A : Set Space) (θ : Ω) :
    ∃ B ⊆ A, B.Countable ∧ ∀ P ∈ windows θ, ∀ x ∈ A, rep x ∈ P →
      ∃ y ∈ B, rep y ∈ P := by
  let T := {P ∈ windows θ | ∃ x ∈ A, rep x ∈ P}
  have : Countable T := ((countable_windows θ).mono
    (show T ⊆ windows θ from fun _ h ↦ h.1)).to_subtype
  choose y hy hm using fun P : T ↦ P.property.2
  refine ⟨range y, range_subset_iff.mpr hy, countable_range _, fun P hp x hx hxP ↦ ?_⟩
  let p : T := ⟨P, hp, x, hx, hxP⟩
  exact ⟨y p, mem_range_self _, hm p⟩

private theorem close_bits {A : Set Space} {x : Space} (hx : x ∈ closure A)
    {K : Set Label} (hk : K.Finite) (hv : ∀ d ∈ K, Valid d) :
    ∃ y ∈ A, EqOn (raw (rep y)) (raw (rep x)) K := by
  let U (d : Label) := {z : Space | z.val d = x.val d}
  have ho (d) : IsOpen (U d) := by
    have h : Continuous (fun z : Space ↦ z.val d) :=
      (continuous_apply _).comp continuous_subtypeVal
    exact (isOpen_discrete ({x.val d} : Set Bool)).preimage h
  obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx (⋂ d ∈ K, U d)
    (hk.isOpen_biInter fun d _ ↦ ho d) (by simp [U])
  refine ⟨y, ha, fun d hd ↦ ?_⟩
  have h (z : Space) : raw (rep z) d = z.val d := by
    have he : row (rep z) = z.val := congrArg Subtype.val (rep_eq z)
    simpa only [row, hv _ hd, ↓reduceIte] using congrFun he d
  rw [h, h]
  exact mem_iInter₂.mp hy d hd

/-- The space of oscillating supports is countably tight. -/
theorem countablyTight : CountablyTightSpace Space := by
  constructor
  intro A x hx
  choose B hs hc hhit using hits A
  have nextRank (θ : Ω) : ∃ η : Ω, θ < η ∧ ∀ y ∈ B θ, (rep y).1 ≤ η := by
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
      (((hc θ).image (fun y ↦ (rep y).1)).insert θ)
    obtain ⟨η, hη⟩ := exists_gt β
    exact ⟨η, (hβ (mem_insert _ _)).trans_lt hη, fun y hy ↦
      (hβ (mem_insert_of_mem _ (mem_image_of_mem _ hy))).trans hη.le⟩
  choose e he hb using nextRank
  let f : ℕ → Ω := Nat.rec (rep x).1 fun _ θ ↦ e θ
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ he (f n)
  have hbd := OmegaOne.bddAbove_of_countable (countable_range f)
  let δ := ⨆ n, f n
  have hlt (n) : f n < δ :=
    (hf (Nat.lt_succ_self n)).trans_le (le_ciSup hbd (n + 1))
  refine ⟨⋃ n, B (f n), iUnion_subset fun _ ↦ hs _, countable_iUnion fun _ ↦ hc _,
    mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨K, hk, hv, h⟩ := basic_at ho _ (rep_valid x) (by rw [rep_eq]; exact hu)
  let J := K ∩ earlier δ
  have hj : J.Finite := hk.inter_of_left _
  have hd : ⊥ < δ := bot_le.trans_lt (hlt 0)
  obtain ⟨ρ, hρ, huρ⟩ := OmegaOne.exists_lt_forall_le_of_finite hd
    (hj.image Prod.fst) (by rintro _ ⟨d, hmem, rfl⟩; exact hmem.2.1)
  obtain ⟨y, hy, hyx⟩ := close_bits hx hj (fun d h ↦ hv d h.1)
  obtain ⟨P, hp, hyP, heq⟩ := window_at (rep y) (rep_valid y) ρ J hj
    (fun d h ↦ hv d h.1) (fun _ h ↦ huρ _ (mem_image_of_mem _ h))
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hρ
  obtain ⟨z, hz, hzP⟩ := hhit _ P (windows_mono hn.le hp) y hy hyP
  refine ⟨z, ?_, mem_iUnion.mpr ⟨n, hz⟩⟩
  rw [← rep_eq z]
  apply h
  intro d hdk
  by_cases hlow : d.1 < δ
  · have hJ : d ∈ J := ⟨hdk, hlow, hv _ hdk⟩
    exact (heq _ hzP hJ).trans (hyx hJ)
  have hz' : (rep z).1 ≤ δ := (hb _ z hz).trans (hlt (n + 1)).le
  rw [above (hz'.trans (not_lt.mp hlow)), above ((hlt 0).le.trans (not_lt.mp hlow))]

end TopologyByExample.OscillatingSupports
