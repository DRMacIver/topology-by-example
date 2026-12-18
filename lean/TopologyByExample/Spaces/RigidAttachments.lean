/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
import Mathlib.Tactic.TypeStar

/-!
# Rigid dendrite attachments and landmark rigid Polish spaces

This file builds a general rigid-dendrite attachment machine and uses it to construct three
landmark rigid Polish spaces with complete thirty-one-property Polish-study profiles, together with
isolated-point clopenness for countable-dense-homogeneous spaces and the fixed-point property and
covering-dimension bound for the bucket-handle continuum:

* `TopologyByExample.RigidAttachment K d`: given a Hausdorff base space `K` and a sequence
  `d : ℕ → K`, attaches at each `d n` the zero-shifted `n`-th pairwise-disjoint rigid dendrite
  subtree `T n ⊆ RigidDendrite` inside `K × (ℕ → unitInterval)`. Because the `T n` use pairwise
  disjoint sets of edge coordinates tending to infinity, the attachment space is closed in
  `K × (ℕ → unitInterval)`, inherits Polishness, compactness, contractibility, local connectedness,
  the fixed-point property (for compact metrizable FPP bases), and finite covering dimension (for
  compact finite-dimensional bases), and is rigid whenever `K` is connected with connected
  point-complements and `d` is injective with dense range.
* `TopologyByExample.RigidSquare`: `RigidAttachment (unitInterval × unitInterval) squareDenseSeq`
  — a compact, contractible, locally connected, fixed-point-property, rigid, finite-dimensional
  (`dim ≥ 2`), countable-dimensional, weakly infinite-dimensional Polish space.
* `TopologyByExample.RigidHilbertCube`: `RigidAttachment (ℕ → unitInterval) hilbertCubeDenseSeq`
  — a compact, contractible, locally connected, fixed-point-property, rigid, strongly
  infinite-dimensional Polish space.
* `TopologyByExample.RigidRealPower`: `RigidAttachment (ℕ → ℝ) realPowerDenseSeq`
  — a non-compact, non-locally-compact, non-σ-compact, non-nowhere-locally-compact, contractible,
  locally connected, rigid, strongly infinite-dimensional Polish space without the fixed-point
  property.
* `TopologyByExample.PolishSpaces.cdh_isClopen_isolatedPoints` (with corollaries for connected
  nontrivial and compact CDH spaces): in every second-countable countable-dense-homogeneous space,
  the set of isolated points is clopen.
* `TopologyByExample.BucketHandle.fixedPointProperty` and
  `TopologyByExample.BucketHandle.dimAtMostOneSpace`: the bucket-handle continuum has the
  fixed-point property and covering dimension at most `1`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

namespace TopologyByExample

namespace RigidAttachmentsConstruction

/-! ### Helper lemmas on `RigidDendriteConstruction` primitives -/

/-- Every dyadic enumeration value is strictly positive. -/
theorem dyadic_pos (m : ℕ) : 0 < dyadic m := by
  unfold dyadic
  positivity

/-- Every dyadic enumeration value is strictly less than `1`. -/
theorem dyadic_lt_one (m : ℕ) : dyadic m < 1 := by
  unfold dyadic
  dsimp only
  set r := Nat.log 2 (m + 1)
  have h1 : 2 ^ r ≤ m + 1 := Nat.pow_log_le_self 2 (Nat.succ_ne_zero m)
  have h2 : m + 1 < 2 ^ (r + 1) := Nat.lt_pow_succ_log_self (by norm_num) (m + 1)
  have ha : 2 * (m + 1 - 2 ^ r) + 1 < 2 ^ (r + 1) := by
    have hp : 2 ^ (r + 1) = 2 * 2 ^ r := by ring
    omega
  have hpos : (0 : ℝ) < (2 : ℝ) ^ (r + 1) := by positivity
  rw [div_lt_one hpos]
  exact_mod_cast ha

private theorem dyadic_eq_of_parts (r a : ℕ) (ha : a < 2 ^ r) :
    dyadic (2 ^ r + a - 1) = ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) := by
  have hpos : 1 ≤ 2 ^ r := Nat.one_le_pow r 2 (by norm_num)
  have hm : 2 ^ r + a - 1 + 1 = 2 ^ r + a := by omega
  have hlog : Nat.log 2 (2 ^ r + a) = r := by
    apply le_antisymm
    · exact Nat.lt_succ_iff.1 (Nat.log_lt_of_lt_pow (by omega) (by
        have : 2 ^ (r + 1) = 2 ^ r + 2 ^ r := by ring
        omega))
    · exact Nat.le_log_of_pow_le (by norm_num) (by omega)
  simp only [dyadic, hm, hlog, Nat.add_sub_cancel_left]

private theorem dyadic_injective : Injective dyadic := by
  intro m₁ m₂ h
  simp only [dyadic] at h
  set r₁ := Nat.log 2 (m₁ + 1)
  set r₂ := Nat.log 2 (m₂ + 1)
  set a₁ := m₁ + 1 - 2 ^ r₁
  set a₂ := m₂ + 1 - 2 ^ r₂
  have hle1 : 2 ^ r₁ ≤ m₁ + 1 := Nat.pow_log_le_self 2 (Nat.succ_ne_zero m₁)
  have hle2 : 2 ^ r₂ ≤ m₂ + 1 := Nat.pow_log_le_self 2 (Nat.succ_ne_zero m₂)
  have hp1 : (0 : ℝ) < (2 : ℝ) ^ (r₁ + 1) := by positivity
  have hp2 : (0 : ℝ) < (2 : ℝ) ^ (r₂ + 1) := by positivity
  have hcrossR : ((2 * a₁ + 1 : ℕ) : ℝ) * (2 : ℝ) ^ (r₂ + 1) =
      ((2 * a₂ + 1 : ℕ) : ℝ) * (2 : ℝ) ^ (r₁ + 1) := by
    rwa [div_eq_div_iff hp1.ne' hp2.ne'] at h
  have hcross : (2 * a₁ + 1) * 2 ^ (r₂ + 1) = (2 * a₂ + 1) * 2 ^ (r₁ + 1) := by
    exact_mod_cast hcrossR
  have hr : r₁ = r₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hpow : 2 ^ (r₂ + 1) = 2 ^ (r₁ + 1) * 2 ^ (r₂ - r₁) := by
        rw [← pow_add]; congr 1; omega
      rw [hpow] at hcross
      have hcancel : (2 * a₁ + 1) * 2 ^ (r₂ - r₁) = 2 * a₂ + 1 := by
        have hmul : ((2 * a₁ + 1) * 2 ^ (r₂ - r₁)) * 2 ^ (r₁ + 1) =
            (2 * a₂ + 1) * 2 ^ (r₁ + 1) := by
          calc ((2 * a₁ + 1) * 2 ^ (r₂ - r₁)) * 2 ^ (r₁ + 1)
              = (2 * a₁ + 1) * (2 ^ (r₁ + 1) * 2 ^ (r₂ - r₁)) := by ring
            _ = (2 * a₂ + 1) * 2 ^ (r₁ + 1) := hcross
        exact Nat.eq_of_mul_eq_mul_right (by positivity) hmul
      have h2dvd : 2 ∣ 2 ^ (r₂ - r₁) := dvd_pow_self 2 (by omega)
      have heven : 2 ∣ 2 * a₂ + 1 := hcancel ▸ dvd_mul_of_dvd_right h2dvd _
      omega
    · have hpow : 2 ^ (r₁ + 1) = 2 ^ (r₂ + 1) * 2 ^ (r₁ - r₂) := by
        rw [← pow_add]; congr 1; omega
      rw [hpow] at hcross
      have hcancel : 2 * a₁ + 1 = (2 * a₂ + 1) * 2 ^ (r₁ - r₂) := by
        have hmul : (2 * a₁ + 1) * 2 ^ (r₂ + 1) =
            ((2 * a₂ + 1) * 2 ^ (r₁ - r₂)) * 2 ^ (r₂ + 1) := by
          calc (2 * a₁ + 1) * 2 ^ (r₂ + 1)
              = (2 * a₂ + 1) * (2 ^ (r₂ + 1) * 2 ^ (r₁ - r₂)) := hcross
            _ = ((2 * a₂ + 1) * 2 ^ (r₁ - r₂)) * 2 ^ (r₂ + 1) := by ring
        exact Nat.eq_of_mul_eq_mul_right (by positivity) hmul
      have h2dvd : 2 ∣ 2 ^ (r₁ - r₂) := dvd_pow_self 2 (by omega)
      have heven : 2 ∣ 2 * a₁ + 1 := hcancel.symm ▸ dvd_mul_of_dvd_right h2dvd _
      omega
  rw [hr] at hcross
  have ha : 2 * a₁ + 1 = 2 * a₂ + 1 := Nat.eq_of_mul_eq_mul_right (by positivity) hcross
  have haeq : a₁ = a₂ := by omega
  have h2eq : 2 ^ r₁ = 2 ^ r₂ := congrArg (2 ^ ·) hr
  omega

private theorem exists_dyadic_btwn {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1) :
    ∃ m : ℕ, u < dyadic m ∧ dyadic m < v := by
  have hpos : 0 < v - u := by linarith
  obtain ⟨r, hr⟩ := exists_pow_lt_of_lt_one hpos (show (1 / 2 : ℝ) < 1 by norm_num)
  have hr' : (1 : ℝ) / (2 : ℝ) ^ r < v - u := by simpa only [one_div, inv_pow] using hr
  have h2r : (0 : ℝ) < (2 : ℝ) ^ r := by positivity
  let a : ℕ := Nat.floor (u * (2 : ℝ) ^ r)
  have ha1 : (a : ℝ) ≤ u * (2 : ℝ) ^ r := Nat.floor_le (by positivity)
  have ha2 : u * (2 : ℝ) ^ r < (a : ℝ) + 1 := Nat.lt_floor_add_one _
  have hal : (a : ℝ) / (2 : ℝ) ^ r ≤ u := (div_le_iff₀ h2r).2 ha1
  have har : u < ((a : ℝ) + 1) / (2 : ℝ) ^ r := (lt_div_iff₀ h2r).2 ha2
  have ha_lt : a < 2 ^ r := by
    have : (a : ℝ) < (2 : ℝ) ^ r := by nlinarith
    exact_mod_cast this
  have hhalf : (1 : ℝ) / (2 : ℝ) ^ (r + 1) < (1 : ℝ) / (2 : ℝ) ^ r := by
    rw [pow_succ]
    exact div_lt_div_of_pos_left zero_lt_one h2r (by linarith)
  by_cases hmid : u < ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1)
  · refine ⟨2 ^ r + a - 1, ?_, ?_⟩
    · rw [dyadic_eq_of_parts r a ha_lt]; exact hmid
    · rw [dyadic_eq_of_parts r a ha_lt]
      have heq : ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) =
          (a : ℝ) / (2 : ℝ) ^ r + 1 / (2 : ℝ) ^ (r + 1) := by
        push_cast; rw [pow_succ]; field_simp
      linarith
  · push Not at hmid
    have ha1_lt : a + 1 < 2 ^ r := by
      have h1 : ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) + 1 / (2 : ℝ) ^ (r + 1) =
          ((a : ℝ) + 1) / (2 : ℝ) ^ r := by
        push_cast; rw [pow_succ]; field_simp; ring
      have hlt1 : ((a : ℝ) + 1) / (2 : ℝ) ^ r < 1 := by linarith
      have : ((a + 1 : ℕ) : ℝ) < (2 : ℝ) ^ r := by
        push_cast; exact (div_lt_one h2r).1 hlt1
      exact_mod_cast this
    refine ⟨2 ^ r + (a + 1) - 1, ?_, ?_⟩
    · rw [dyadic_eq_of_parts r (a + 1) ha1_lt]
      have heq : ((2 * (a + 1) + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) =
          ((a : ℝ) + 1) / (2 : ℝ) ^ r + 1 / (2 : ℝ) ^ (r + 1) := by
        push_cast; rw [pow_succ]; field_simp
      have hp : (0 : ℝ) < 1 / (2 : ℝ) ^ (r + 1) := by positivity
      linarith
    · rw [dyadic_eq_of_parts r (a + 1) ha1_lt]
      have heq : ((2 * (a + 1) + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) =
          ((2 * a + 1 : ℕ) : ℝ) / (2 : ℝ) ^ (r + 1) + 1 / (2 : ℝ) ^ r := by
        push_cast; rw [pow_succ]; field_simp; ring
      linarith

private theorem tri_succ (k : ℕ) : tri (k + 1) = tri k + (k + 1) := by
  unfold tri
  have h1 : 2 ∣ k * (k + 1) := (Nat.even_mul_succ_self k).two_dvd
  have h2 : 2 ∣ (k + 1) * (k + 1 + 1) := (Nat.even_mul_succ_self (k + 1)).two_dvd
  have hmul : (k + 1) * (k + 1 + 1) = k * (k + 1) + 2 * (k + 1) := by ring
  omega

private theorem le_tri_of_pos {k : ℕ} (hk : 1 ≤ k) : k ≤ tri k := by
  unfold tri
  have h : 2 * k ≤ k * (k + 1) := by nlinarith
  omega

/-- The `j`-th child edge attached at the `k`-th branch point (`0 ≤ j ≤ k`). -/
def childEdge (k : ℕ) (j : Fin (k + 1)) : ℕ := 1 + tri k + j.val

private theorem childEdge_ne_zero (k : ℕ) (j : Fin (k + 1)) : childEdge k j ≠ 0 := by
  unfold childEdge; omega

private theorem tri_add_inj {k₁ k₂ j₁ j₂ : ℕ} (hj₁ : j₁ < k₁ + 1) (hj₂ : j₂ < k₂ + 1)
    (heq : tri k₁ + j₁ = tri k₂ + j₂) : k₁ = k₂ ∧ j₁ = j₂ := by
  have hmono : Monotone tri := monotone_nat_of_le_succ fun k ↦ by rw [tri_succ]; omega
  have hk : k₁ = k₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : tri (k₁ + 1) ≤ tri k₂ := hmono hlt
      rw [tri_succ] at h1
      omega
    · have h1 : tri (k₂ + 1) ≤ tri k₁ := hmono hgt
      rw [tri_succ] at h1
      omega
  subst hk
  exact ⟨rfl, by omega⟩

private theorem decodeTriAux_spec (k n : ℕ) :
    (decodeTriAux k n).2 < (decodeTriAux k n).1 + 1 ∧
      tri (decodeTriAux k n).1 + (decodeTriAux k n).2 = tri k + n := by
  induction n using Nat.strong_induction_on generalizing k with
  | ind n ih =>
    rw [decodeTriAux]
    by_cases h : n < k + 1
    · rw [ite_eq_left h]; exact ⟨h, rfl⟩
    · rw [ite_eq_right h]
      have hlt : n - (k + 1) < n := by omega
      obtain ⟨h1, h2⟩ := ih (n - (k + 1)) hlt (k + 1)
      refine ⟨h1, ?_⟩
      rw [h2, tri_succ]
      omega

private def childIdx (e : ℕ) : ℕ := (decodeTriAux 0 (e - 1)).2

private theorem childIdx_lt (e : ℕ) : childIdx e < branchOf e + 1 :=
  (decodeTriAux_spec 0 (e - 1)).1

private theorem childEdge_decode {e : ℕ} (he : e ≠ 0) :
    childEdge (branchOf e) ⟨childIdx e, childIdx_lt e⟩ = e := by
  have hspec := (decodeTriAux_spec 0 (e - 1)).2
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add] at hspec
  change 1 + tri (decodeTriAux 0 (e - 1)).1 + (decodeTriAux 0 (e - 1)).2 = e
  omega

private theorem branchOf_childEdge (k : ℕ) (j : Fin (k + 1)) :
    branchOf (childEdge k j) = k := by
  have hsub : childEdge k j - 1 = tri k + j.val := by unfold childEdge; omega
  have h1 := (decodeTriAux_spec 0 (childEdge k j - 1)).1
  have h2 := (decodeTriAux_spec 0 (childEdge k j - 1)).2
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add, hsub] at h2
  unfold branchOf
  rw [hsub]
  exact (tri_add_inj (hsub ▸ h1) j.isLt h2).1

private theorem childIdx_childEdge (k : ℕ) (j : Fin (k + 1)) :
    childIdx (childEdge k j) = j.val := by
  have hsub : childEdge k j - 1 = tri k + j.val := by unfold childEdge; omega
  have h1 := (decodeTriAux_spec 0 (childEdge k j - 1)).1
  have h2 := (decodeTriAux_spec 0 (childEdge k j - 1)).2
  have htri0 : tri 0 = 0 := rfl
  rw [htri0, Nat.zero_add, hsub] at h2
  unfold childIdx
  rw [hsub]
  exact (tri_add_inj (hsub ▸ h1) j.isLt h2).2

private theorem childEdge_injective (k : ℕ) : Injective (childEdge k) := fun j₁ j₂ h ↦ by
  have := congrArg childIdx h
  rw [childIdx_childEdge, childIdx_childEdge] at this
  exact Fin.ext this

private theorem parent_childEdge (k : ℕ) (j : Fin (k + 1)) :
    parent (childEdge k j) = branchParent k := by
  simp only [parent, childEdge_ne_zero, ↓reduceIte, branchOf_childEdge]

private theorem parent_lt {e : ℕ} (he : e ≠ 0) : parent e < e := by
  simp only [parent, he, ↓reduceIte, branchParent]
  have h1 : (Nat.unpair (branchOf e)).1 ≤ branchOf e := Nat.unpair_left_le _
  have hdec : 1 + tri (branchOf e) + childIdx e = e := childEdge_decode he
  by_cases hk : branchOf e = 0
  · have htri0 : tri 0 = 0 := rfl
    have hunp0 : (Nat.unpair 0).1 = 0 := rfl
    rw [hk, hunp0]
    rw [hk, htri0] at hdec
    omega
  · have htri : branchOf e ≤ tri (branchOf e) := le_tri_of_pos (by omega)
    omega

private theorem edgeLen_zero : edgeLen 0 = 1 := by simp only [edgeLen, one_div, pow_zero]

private theorem edgeLen_pos (e : ℕ) : 0 < edgeLen e := by unfold edgeLen; positivity

private theorem edgeLen_le_one (e : ℕ) : edgeLen e ≤ 1 := by
  unfold edgeLen
  exact pow_le_one₀ (by norm_num) (by norm_num)

private theorem summable_edgeLen : Summable edgeLen :=
  summable_geometric_of_lt_one (by norm_num) (by norm_num)

private theorem branchAttach_pos (k : ℕ) : 0 < branchAttach k :=
  mul_pos (dyadic_pos _) (edgeLen_pos _)

private theorem branchAttach_lt (k : ℕ) : branchAttach k < edgeLen (branchParent k) :=
  mul_lt_of_lt_one_left (edgeLen_pos _) (dyadic_lt_one _)

private theorem attach_childEdge (k : ℕ) (j : Fin (k + 1)) :
    attach (childEdge k j) = branchAttach k := by
  simp only [attach, branchOf_childEdge]

private theorem attach_pos (e : ℕ) : 0 < attach e := branchAttach_pos _

private theorem attach_lt_parent {e : ℕ} (he : e ≠ 0) : attach e < edgeLen (parent e) := by
  simp only [attach, parent, he, ↓reduceIte]
  exact branchAttach_lt _

private theorem branchOf_eq_of_parent_attach {e : ℕ} (he : e ≠ 0) {k : ℕ}
    (hp : parent e = branchParent k) (ha : attach e = branchAttach k) : branchOf e = k := by
  simp only [parent, he, ↓reduceIte] at hp
  simp only [attach, branchAttach] at ha
  rw [hp] at ha
  have hdy : dyadic (branchSlot (branchOf e)) = dyadic (branchSlot k) :=
    mul_right_cancel₀ (edgeLen_pos _).ne' ha
  have hslot : branchSlot (branchOf e) = branchSlot k := dyadic_injective hdy
  have hunp : Nat.unpair (branchOf e) = Nat.unpair k := Prod.ext hp hslot
  have hpair := congrArg (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) hunp
  simpa only [Nat.pair_unpair] using hpair

/-! ### Ancestors in the rooted edge tree -/

/-- The finite set of all ancestors of edge `e` (including `e` and `0`). -/
private def ancestors (e : ℕ) : Finset ℕ :=
  if h : e = 0 then {0} else insert e (ancestors (parent e))
termination_by e
decreasing_by exact parent_lt h

/-- Proper ancestors of edge `e`. -/
private def strictAncestors (e : ℕ) : Finset ℕ := (ancestors e).erase e

private theorem mem_ancestors_self (e : ℕ) : e ∈ ancestors e := by
  rw [ancestors]
  by_cases h : e = 0
  · subst h; simp only [↓reduceDIte, Finset.mem_singleton]
  · rw [dite_eq_right h]; exact Finset.mem_insert_self _ _

private theorem le_of_mem_ancestors {a e : ℕ} (h : a ∈ ancestors e) : a ≤ e := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors] at h
    by_cases h0 : e = 0
    · subst h0; simp only [↓reduceDIte, Finset.mem_singleton] at h; omega
    · rw [dite_eq_right h0, Finset.mem_insert] at h
      rcases h with rfl | h'
      · exact le_rfl
      · exact (ih (parent e) (parent_lt h0) h').trans (parent_lt h0).le

private theorem notMem_ancestors_parent {e : ℕ} (he : e ≠ 0) : e ∉ ancestors (parent e) :=
  fun h ↦ not_lt_of_ge (le_of_mem_ancestors h) (parent_lt he)

private theorem strictAncestors_zero : strictAncestors 0 = ∅ := by
  simp only [strictAncestors, ancestors, ↓reduceDIte, Finset.erase_singleton]

private theorem strictAncestors_eq_ancestors_parent {e : ℕ} (he : e ≠ 0) :
    strictAncestors e = ancestors (parent e) := by
  unfold strictAncestors
  rw [ancestors, dite_eq_right he, Finset.erase_insert (notMem_ancestors_parent he)]

private theorem zero_mem_ancestors (e : ℕ) : 0 ∈ ancestors e := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors]
    by_cases h0 : e = 0
    · subst h0; simp only [↓reduceDIte, Finset.mem_singleton]
    · rw [dite_eq_right h0]
      exact Finset.mem_insert_of_mem (ih (parent e) (parent_lt h0))

private theorem ancestors_trans {a b c : ℕ} (hab : a ∈ ancestors b) (hbc : b ∈ ancestors c) :
    a ∈ ancestors c := by
  induction c using Nat.strong_induction_on with
  | ind c ih =>
    rw [ancestors] at hbc ⊢
    by_cases h0 : c = 0
    · subst h0
      simp only [↓reduceDIte, Finset.mem_singleton] at hbc ⊢
      subst hbc
      rw [ancestors] at hab
      simpa only [↓reduceDIte, Finset.mem_singleton] using hab
    · rw [dite_eq_right h0, Finset.mem_insert] at hbc
      rw [dite_eq_right h0]
      rcases hbc with rfl | hbc'
      · rw [ancestors, dite_eq_right h0] at hab
        exact hab
      · exact Finset.mem_insert_of_mem (ih (parent c) (parent_lt h0) hbc')

private theorem exists_child_of_strictAncestors {a e : ℕ} (h : a ∈ strictAncestors e) :
    ∃ c ∈ ancestors e, c ≠ 0 ∧ parent c = a := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    by_cases h0 : e = 0
    · subst h0; simp only [strictAncestors_zero, Finset.notMem_empty] at h
    · rw [strictAncestors_eq_ancestors_parent h0] at h
      by_cases hpe : a = parent e
      · exact ⟨e, mem_ancestors_self e, h0, hpe.symm⟩
      · have hstrict : a ∈ strictAncestors (parent e) := Finset.mem_erase.2 ⟨hpe, h⟩
        obtain ⟨c, hc, hc0, hpc⟩ := ih (parent e) (parent_lt h0) hstrict
        exact ⟨c, ancestors_trans hc (by
          rw [ancestors, dite_eq_right h0]
          exact Finset.mem_insert_of_mem (mem_ancestors_self _)), hc0, hpc⟩

private theorem ancestors_comparable {d₁ d₂ e : ℕ} (h1 : d₁ ∈ ancestors e) (h2 : d₂ ∈ ancestors e) :
    d₁ ∈ ancestors d₂ ∨ d₂ ∈ ancestors d₁ := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors] at h1 h2
    by_cases h0 : e = 0
    · subst h0
      simp only [↓reduceDIte, Finset.mem_singleton] at h1 h2
      subst h1; subst h2
      exact Or.inl (mem_ancestors_self 0)
    · rw [dite_eq_right h0, Finset.mem_insert] at h1 h2
      rcases h1 with rfl | h1'
      · refine Or.inr ?_
        rw [ancestors, dite_eq_right h0]
        exact h2.elim (fun h ↦ h ▸ Finset.mem_insert_self _ _) Finset.mem_insert_of_mem
      · rcases h2 with rfl | h2'
        · refine Or.inl ?_
          rw [ancestors, dite_eq_right h0]
          exact Finset.mem_insert_of_mem h1'
        · exact ih (parent e) (parent_lt h0) h1' h2'

/-! ### Pairwise-disjoint stem edges on edge `0` -/

/-- The `n`-th stem edge attached to edge `0` at `dyadic n`. -/
def stemEdge (n : ℕ) : ℕ := childEdge (Nat.pair 0 n) 0

private theorem stemEdge_ne_zero (n : ℕ) : stemEdge n ≠ 0 := childEdge_ne_zero _ _

private theorem branchOf_stemEdge (n : ℕ) : branchOf (stemEdge n) = Nat.pair 0 n :=
  branchOf_childEdge _ _

private theorem parent_stemEdge (n : ℕ) : parent (stemEdge n) = 0 := by
  rw [stemEdge, parent_childEdge, branchParent, Nat.unpair_pair]

private theorem attach_stemEdge (n : ℕ) : attach (stemEdge n) = dyadic n := by
  rw [stemEdge, attach_childEdge, branchAttach, branchSlot, branchParent, Nat.unpair_pair,
    edgeLen_zero, mul_one]

private theorem stemEdge_injective : Injective stemEdge := fun n₁ n₂ h ↦ by
  have hb := congrArg branchOf h
  rw [branchOf_stemEdge, branchOf_stemEdge] at hb
  have hu := congrArg (fun k ↦ (Nat.unpair k).2) hb
  simpa only [Nat.unpair_pair] using hu

private theorem lt_stemEdge (n : ℕ) : n < stemEdge n := by
  unfold stemEdge childEdge
  have hle : n ≤ Nat.pair 0 n := by
    have := Nat.unpair_right_le (Nat.pair 0 n)
    simpa only [ge_iff_le, Nat.unpair_pair] using this
  by_cases hp : Nat.pair 0 n = 0
  · have : n = 0 := by omega
    subst this; simp only [tri, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, add_zero,
        add_pos_iff, Order.lt_one_iff, Nat.div_pos_iff, Order.lt_two_iff, zero_le, true_and,
        true_or]
  · have htri := le_tri_of_pos (show 1 ≤ Nat.pair 0 n by omega)
    simp only [Fin.val_zero, add_zero]
    omega

private theorem ancestors_stemEdge (n : ℕ) : ancestors (stemEdge n) = {stemEdge n, 0} := by
  rw [ancestors, dite_eq_right (stemEdge_ne_zero n), parent_stemEdge]
  simp only [ancestors, ↓reduceDIte]

private theorem stemEdge_eq_of_ancestors {n₁ n₂ e : ℕ}
    (h1 : stemEdge n₁ ∈ ancestors e) (h2 : stemEdge n₂ ∈ ancestors e) : n₁ = n₂ := by
  rcases ancestors_comparable h1 h2 with h12 | h21
  · rw [ancestors_stemEdge, Finset.mem_insert, Finset.mem_singleton] at h12
    rcases h12 with heq | h0
    · exact stemEdge_injective heq
    · exact (stemEdge_ne_zero n₁ h0).elim
  · rw [ancestors_stemEdge, Finset.mem_insert, Finset.mem_singleton] at h21
    rcases h21 with heq | h0
    · exact (stemEdge_injective heq).symm
    · exact (stemEdge_ne_zero n₂ h0).elim

/-! ### Basic dendrite coordinate lemmas -/

private theorem dendrite_pos_of_ancestor {x : ℕ → I} (hx : IsDendritePoint x) {a e : ℕ}
    (ha : a ∈ ancestors e) (hpos : 0 < (x e : ℝ)) : 0 < (x a : ℝ) := by
  induction e using Nat.strong_induction_on with
  | ind e ih =>
    rw [ancestors] at ha
    by_cases h0 : e = 0
    · subst h0
      simp only [↓reduceDIte, Finset.mem_singleton] at ha
      exact ha ▸ hpos
    · rw [dite_eq_right h0, Finset.mem_insert] at ha
      rcases ha with rfl | ha'
      · exact hpos
      · have hp : 0 < (x (parent e) : ℝ) := by
          rw [hx.2.1 e h0 hpos]; exact attach_pos e
        exact ih (parent e) (parent_lt h0) ha' hp

private theorem dendrite_eq_of_strictAncestor {x y : ℕ → I} (hx : IsDendritePoint x)
    (hy : IsDendritePoint y) {a e : ℕ} (ha : a ∈ strictAncestors e)
    (hxe : 0 < (x e : ℝ)) (hye : 0 < (y e : ℝ)) : (x a : ℝ) = (y a : ℝ) := by
  obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors ha
  have hxc : 0 < (x c : ℝ) := dendrite_pos_of_ancestor hx hc hxe
  have hyc : 0 < (y c : ℝ) := dendrite_pos_of_ancestor hy hc hye
  rw [← hpc, hx.2.1 c hc0 hxc, hy.2.1 c hc0 hyc]

private theorem dendrite_support_comparable {x : ℕ → I} (hx : IsDendritePoint x) {a b : ℕ}
    (ha : 0 < (x a : ℝ)) (hb : 0 < (x b : ℝ)) : a ∈ ancestors b ∨ b ∈ ancestors a := by
  suffices h : ∀ s a b, a + b = s → 0 < (x a : ℝ) → 0 < (x b : ℝ) →
      a ∈ ancestors b ∨ b ∈ ancestors a from h (a + b) a b rfl ha hb
  intro s
  induction s using Nat.strong_induction_on with
  | ind s ih =>
    intro a b hab ha hb
    by_cases heq : a = b
    · subst heq; exact Or.inl (mem_ancestors_self a)
    · rcases lt_or_gt_of_ne heq with hlt | hgt
      · have hb0 : b ≠ 0 := by omega
        have hpb_pos : 0 < (x (parent b) : ℝ) := by
          rw [hx.2.1 b hb0 hb]; exact attach_pos b
        have hsum : a + parent b < s := by have := parent_lt hb0; omega
        rcases ih (a + parent b) hsum a (parent b) rfl ha hpb_pos with h1 | h2
        · left
          rw [ancestors, dite_eq_right hb0]
          exact Finset.mem_insert_of_mem h1
        · by_cases hpa : parent b = a
          · left
            rw [ancestors, dite_eq_right hb0]
            exact Finset.mem_insert_of_mem (hpa ▸ mem_ancestors_self _)
          · exfalso
            have hstrict : parent b ∈ strictAncestors a := Finset.mem_erase.2 ⟨hpa, h2⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hstrict
            have hcb : c ≠ b := fun h ↦ by
              subst h; exact not_lt_of_ge (le_of_mem_ancestors hc) hlt
            have hxc : 0 < (x c : ℝ) := dendrite_pos_of_ancestor hx hc ha
            rcases hx.2.2 c b hc0 hb0 hcb hpc with h0 | h0 <;> linarith
      · have ha0 : a ≠ 0 := by omega
        have hpa_pos : 0 < (x (parent a) : ℝ) := by
          rw [hx.2.1 a ha0 ha]; exact attach_pos a
        have hsum : parent a + b < s := by have := parent_lt ha0; omega
        rcases ih (parent a + b) hsum (parent a) b rfl hpa_pos hb with h1 | h2
        · by_cases hpb : parent a = b
          · right
            rw [ancestors, dite_eq_right ha0]
            exact Finset.mem_insert_of_mem (hpb ▸ mem_ancestors_self _)
          · exfalso
            have hstrict : parent a ∈ strictAncestors b := Finset.mem_erase.2 ⟨hpb, h1⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hstrict
            have hca : c ≠ a := fun h ↦ by
              subst h; exact not_lt_of_ge (le_of_mem_ancestors hc) hgt
            have hxc : 0 < (x c : ℝ) := dendrite_pos_of_ancestor hx hc hb
            rcases hx.2.2 c a hc0 ha0 hca hpc with h0 | h0 <;> linarith
        · right
          rw [ancestors, dite_eq_right ha0]
          exact Finset.mem_insert_of_mem h2

private theorem isClosed_isDendritePoint : IsClosed {x : ℕ → I | IsDendritePoint x} := by
  have h1 : IsClosed {x : ℕ → I | ∀ e, (x e : ℝ) ≤ edgeLen e} := by
    have heq : {x : ℕ → I | ∀ e, (x e : ℝ) ≤ edgeLen e} =
        ⋂ e : ℕ, {x : ℕ → I | (x e : ℝ) ≤ edgeLen e} := by ext x; simp only [mem_ofPred_eq,
            mem_iInter]
    rw [heq]
    exact isClosed_iInter fun e ↦ isClosed_le
      (continuous_subtypeVal.comp (continuous_apply e)) continuous_const
  have h2 : IsClosed {x : ℕ → I | ∀ e, e ≠ 0 → 0 < (x e : ℝ) →
      (x (parent e) : ℝ) = attach e} := by
    have heq : {x : ℕ → I | ∀ e, e ≠ 0 → 0 < (x e : ℝ) → (x (parent e) : ℝ) = attach e} =
        ⋂ (e : ℕ) (_ : e ≠ 0),
          ({x : ℕ → I | (x e : ℝ) = 0} ∪ {x : ℕ → I | (x (parent e) : ℝ) = attach e}) := by
      ext x
      simp only [mem_ofPred_eq, mem_iInter, mem_union]
      constructor
      · intro hx e he
        by_cases hxe : (x e : ℝ) = 0
        · exact Or.inl hxe
        · exact Or.inr (hx e he (lt_of_le_of_ne (x e).property.1 (Ne.symm hxe)))
      · intro hx e he hpos
        rcases hx e he with h0 | ha
        · linarith
        · exact ha
    rw [heq]
    refine isClosed_iInter fun e ↦ isClosed_iInter fun _ ↦ IsClosed.union ?_ ?_
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply e)) continuous_const
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply (parent e))) continuous_const
  have h3 : IsClosed {x : ℕ → I | ∀ e₁ e₂, e₁ ≠ 0 → e₂ ≠ 0 → e₁ ≠ e₂ → parent e₁ = parent e₂ →
      (x e₁ : ℝ) = 0 ∨ (x e₂ : ℝ) = 0} := by
    have heq : {x : ℕ → I | ∀ e₁ e₂, e₁ ≠ 0 → e₂ ≠ 0 → e₁ ≠ e₂ → parent e₁ = parent e₂ →
        (x e₁ : ℝ) = 0 ∨ (x e₂ : ℝ) = 0} =
        ⋂ (e₁ : ℕ) (e₂ : ℕ) (_ : e₁ ≠ 0) (_ : e₂ ≠ 0) (_ : e₁ ≠ e₂) (_ : parent e₁ = parent e₂),
          ({x : ℕ → I | (x e₁ : ℝ) = 0} ∪ {x : ℕ → I | (x e₂ : ℝ) = 0}) := by
      ext x; simp only [ne_eq, Icc.coe_eq_zero, mem_ofPred_eq, mem_iInter, mem_union]
    rw [heq]
    refine isClosed_iInter fun e₁ ↦ isClosed_iInter fun e₂ ↦ isClosed_iInter fun _ ↦
      isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ IsClosed.union ?_ ?_
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply e₁)) continuous_const
    · exact isClosed_eq (continuous_subtypeVal.comp (continuous_apply e₂)) continuous_const
  have heq : {x : ℕ → I | IsDendritePoint x} =
      {x : ℕ → I | ∀ e, (x e : ℝ) ≤ edgeLen e} ∩
      {x : ℕ → I | ∀ e, e ≠ 0 → 0 < (x e : ℝ) → (x (parent e) : ℝ) = attach e} ∩
      {x : ℕ → I | ∀ e₁ e₂, e₁ ≠ 0 → e₂ ≠ 0 → e₁ ≠ e₂ → parent e₁ = parent e₂ →
        (x e₁ : ℝ) = 0 ∨ (x e₂ : ℝ) = 0} := by
    ext x; simp only [IsDendritePoint, ne_eq, coe_pos, Icc.coe_eq_zero, mem_ofPred_eq,
        mem_inter_iff, and_assoc]
  rw [heq]
  exact (h1.inter h2).inter h3

/-! ### Explicit edge points -/

private def edgeCoord (e : ℕ) (t : ℝ) : ℕ → ℝ :=
  if _ : e = 0 then Function.update 0 0 t
  else Function.update (edgeCoord (parent e) (attach e)) e t
termination_by e
decreasing_by exact parent_lt ‹_›

private theorem edgeCoord_self (e : ℕ) (t : ℝ) : edgeCoord e t e = t := by
  rw [edgeCoord]
  by_cases h : e = 0
  · subst h; simp only [↓reduceDIte, update_self]
  · rw [dite_eq_right h]; simp only [update_self]

private theorem edgeCoord_of_notMem (e : ℕ) (t : ℝ) {d : ℕ} (hd : d ∉ ancestors e) :
    edgeCoord e t d = 0 := by
  induction e using Nat.strong_induction_on generalizing t with
  | ind e ih =>
    rw [edgeCoord]
    by_cases h0 : e = 0
    · subst h0
      have hd0 : d ≠ 0 := fun h ↦ hd (by rw [h]; exact mem_ancestors_self 0)
      simp only [↓reduceDIte, ne_eq, hd0, not_false_eq_true, update_of_ne, Pi.zero_apply]
    · rw [dite_eq_right h0]
      have hde : d ≠ e := fun h ↦ hd (h ▸ mem_ancestors_self e)
      rw [Function.update_of_ne hde]
      have hd' : d ∉ ancestors (parent e) := fun h ↦ hd (by
        rw [ancestors, dite_eq_right h0]; exact Finset.mem_insert_of_mem h)
      exact ih (parent e) (parent_lt h0) (attach e) hd'

private theorem edgeCoord_of_ne {e : ℕ} (he : e ≠ 0) (t : ℝ) {d : ℕ} (hd : d ≠ e) :
    edgeCoord e t d = edgeCoord (parent e) (attach e) d := by
  rw [edgeCoord, dite_eq_right he, Function.update_of_ne hd]

private theorem edgeCoord_mem_unit (e : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) (d : ℕ) :
    0 ≤ edgeCoord e t d ∧ edgeCoord e t d ≤ edgeLen d := by
  induction e using Nat.strong_induction_on generalizing t with
  | ind e ih =>
    by_cases hde : d = e
    · subst hde; rw [edgeCoord_self]; exact ⟨ht0, ht1⟩
    · by_cases h0 : e = 0
      · subst h0
        rw [edgeCoord, dite_eq_left rfl, Function.update_of_ne hde]
        exact ⟨le_rfl, (edgeLen_pos d).le⟩
      · rw [edgeCoord_of_ne h0 t hde]
        exact ih (parent e) (parent_lt h0) (attach_pos e).le (attach_lt_parent h0).le

private theorem edgeCoord_isDendritePoint (e : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) :
    IsDendritePoint (fun d ↦ ⟨edgeCoord e t d, (edgeCoord_mem_unit e ht0 ht1 d).1,
      (edgeCoord_mem_unit e ht0 ht1 d).2.trans (edgeLen_le_one d)⟩) := by
  induction e using Nat.strong_induction_on generalizing t with
  | ind e ih =>
    refine ⟨fun d ↦ (edgeCoord_mem_unit e ht0 ht1 d).2, fun d hd hpos ↦ ?_,
      fun d₁ d₂ hd₁ hd₂ hne hp ↦ ?_⟩
    · dsimp only at hpos ⊢
      by_cases hde : d = e
      · subst hde
        rw [edgeCoord_of_ne hd t (parent_lt hd).ne, edgeCoord_self]
      · by_cases h0 : e = 0
        · subst h0
          rw [edgeCoord, dite_eq_left rfl, Function.update_of_ne hde] at hpos
          simp only [Pi.zero_apply, lt_self_iff_false] at hpos
        · have hne_p : parent d ≠ e := by
            intro hpe
            have hd_anc : d ∈ ancestors e := by
              by_contra hnot
              rw [edgeCoord_of_notMem e t hnot] at hpos
              linarith
            have hle := le_of_mem_ancestors hd_anc
            have hlt := parent_lt hd
            omega
          rw [edgeCoord_of_ne h0 t hde] at hpos
          rw [edgeCoord_of_ne h0 t hne_p]
          exact (ih (parent e) (parent_lt h0) (attach_pos e).le (attach_lt_parent h0).le).2.1
            d hd hpos
    · by_cases h1 : d₁ ∈ ancestors e
      · by_cases h2 : d₂ ∈ ancestors e
        · exfalso
          rcases ancestors_comparable h1 h2 with h1d2 | h2d1
          · rw [ancestors, dite_eq_right hd₂, Finset.mem_insert] at h1d2
            rcases h1d2 with rfl | h1p2
            · exact hne rfl
            · have hle := le_of_mem_ancestors h1p2
              rw [← hp] at hle
              exact not_lt_of_ge hle (parent_lt hd₁)
          · rw [ancestors, dite_eq_right hd₁, Finset.mem_insert] at h2d1
            rcases h2d1 with rfl | h2p1
            · exact hne rfl
            · have hle := le_of_mem_ancestors h2p1
              rw [hp] at hle
              exact not_lt_of_ge hle (parent_lt hd₂)
        · exact Or.inr (edgeCoord_of_notMem e t h2)
      · exact Or.inl (edgeCoord_of_notMem e t h1)

/-! ### Zero-shifted rigid dendrite subtrees `IsSubtreePoint n` -/

/-- The `n`-th dyadic value as an element of `unitInterval`. -/
def dyadicI (n : ℕ) : I := ⟨dyadic n, (dyadic_pos n).le, (dyadic_lt_one n).le⟩

/-- Restore coordinate `0` to `dyadicI n`. -/
def unshift (n : ℕ) (z : ℕ → I) : ℕ → I := Function.update z 0 (dyadicI n)

private theorem continuous_unshift (n : ℕ) : Continuous (unshift n) := by
  refine continuous_pi fun e ↦ ?_
  by_cases he : e = 0
  · subst he
    simpa [unshift] using (continuous_const : Continuous (fun _ : ℕ → I ↦ dyadicI n))
  · simpa [unshift, Function.update_of_ne he] using
      (continuous_apply e : Continuous fun z : ℕ → I ↦ z e)

/-- Predicate asserting that `z : ℕ → I` belongs to the zero-shifted `n`-th rigid dendrite
subtree `T_n` of `RigidDendrite`: either `z = 0`, or restoring `z 0` to `dyadic n` produces a
point of `RigidDendrite` with positive `stemEdge n` coordinate. -/
def IsSubtreePoint (n : ℕ) (z : ℕ → I) : Prop :=
  z = 0 ∨ (z 0 = 0 ∧ 0 < (z (stemEdge n) : ℝ) ∧ IsDendritePoint (unshift n z))

private theorem isSubtreePoint_zero (n : ℕ) : IsSubtreePoint n 0 := Or.inl rfl

private theorem isSubtreePoint_coord_zero {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z) :
    z 0 = 0 := by
  rcases hz with rfl | ⟨h0, _, _⟩
  · rfl
  · exact h0

private theorem isSubtreePoint_le_len {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z) (e : ℕ) :
    (z e : ℝ) ≤ edgeLen e := by
  rcases hz with rfl | ⟨h0, _, hd⟩
  · simp only [Pi.zero_apply, Icc.coe_zero, (edgeLen_pos e).le]
  · by_cases he : e = 0
    · subst he; rw [h0]; simp only [Icc.coe_zero, (edgeLen_pos 0).le]
    · have := hd.1 e
      simpa only [ge_iff_le, unshift, Function.update_of_ne he] using this

private theorem isSubtreePoint_stemEdge_mem_ancestors {n : ℕ} {z : ℕ → I}
    (hz : IsSubtreePoint n z) {e : ℕ} (hpos : 0 < (z e : ℝ)) :
    stemEdge n ∈ ancestors e := by
  rcases hz with rfl | ⟨h0, hstem, hd⟩
  · simp only [Pi.zero_apply, Icc.coe_zero, lt_self_iff_false] at hpos
  · have he0 : e ≠ 0 := by
      rintro rfl; rw [h0] at hpos; simp only [Icc.coe_zero, lt_self_iff_false] at hpos
    have hye : 0 < (unshift n z e : ℝ) := by
      simpa only [unshift, Function.update_of_ne he0, coe_pos] using hpos
    have hys : 0 < (unshift n z (stemEdge n) : ℝ) := by
      simpa only [unshift, Function.update_of_ne (stemEdge_ne_zero n), coe_pos] using hstem
    rcases dendrite_support_comparable hd hye hys with h1 | h2
    · rw [ancestors_stemEdge, Finset.mem_insert, Finset.mem_singleton] at h1
      rcases h1 with hEq | h0'
      · exact hEq ▸ mem_ancestors_self _
      · exact (he0 h0').elim
    · exact h2

private theorem isSubtreePoint_ne_zero_iff {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z) :
    z ≠ 0 ↔ 0 < (z (stemEdge n) : ℝ) := by
  constructor
  · intro hne
    rcases hz with rfl | ⟨_, hstem, _⟩
    · exact (hne rfl).elim
    · exact hstem
  · intro hpos h0
    subst h0
    simp only [Pi.zero_apply, Icc.coe_zero, lt_self_iff_false] at hpos

private theorem isSubtreePoint_unique_index {n₁ n₂ : ℕ} {z : ℕ → I}
    (h1 : IsSubtreePoint n₁ z) (h2 : IsSubtreePoint n₂ z) (hne : z ≠ 0) : n₁ = n₂ := by
  have hpos1 : 0 < (z (stemEdge n₁) : ℝ) := (isSubtreePoint_ne_zero_iff h1).1 hne
  have hanc : stemEdge n₂ ∈ ancestors (stemEdge n₁) :=
    isSubtreePoint_stemEdge_mem_ancestors h2 hpos1
  exact stemEdge_eq_of_ancestors (mem_ancestors_self _) hanc

private theorem isSubtreePoint_parent_of_pos {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z)
    {e : ℕ} (he : e ≠ stemEdge n) (hpos : 0 < (z e : ℝ)) :
    (z (parent e) : ℝ) = attach e := by
  rcases hz with rfl | ⟨h0, hstem, hd⟩
  · simp only [Pi.zero_apply, Icc.coe_zero, lt_self_iff_false] at hpos
  · have he0 : e ≠ 0 := by rintro rfl; rw [h0] at hpos; simp only [Icc.coe_zero,
      lt_self_iff_false] at hpos
    have hanc : stemEdge n ∈ ancestors e :=
      isSubtreePoint_stemEdge_mem_ancestors (Or.inr ⟨h0, hstem, hd⟩) hpos
    have hpe0 : parent e ≠ 0 := by
      intro hpe
      rw [ancestors, dite_eq_right he0, hpe, Finset.mem_insert] at hanc
      rcases hanc with hEq | h0'
      · exact he hEq.symm
      · simp only [ancestors, ↓reduceDIte, Finset.mem_singleton] at h0'
        exact stemEdge_ne_zero n h0'
    have hye : 0 < (unshift n z e : ℝ) := by
      simpa only [unshift, Function.update_of_ne he0, coe_pos] using hpos
    have hp := hd.2.1 e he0 hye
    simpa only [unshift, Function.update_of_ne hpe0] using hp

private theorem isSubtreePoint_disjoint_siblings {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z)
    {e₁ e₂ : ℕ} (h1 : e₁ ≠ 0) (h2 : e₂ ≠ 0) (hne : e₁ ≠ e₂) (hp : parent e₁ = parent e₂) :
    (z e₁ : ℝ) = 0 ∨ (z e₂ : ℝ) = 0 := by
  rcases hz with rfl | ⟨_, _, hd⟩
  · left; rfl
  · simpa [unshift, Function.update_of_ne h1, Function.update_of_ne h2] using
      hd.2.2 e₁ e₂ h1 h2 hne hp

private theorem isSubtreePoint_isDendritePoint_unshift {n : ℕ} {z : ℕ → I}
    (hz : IsSubtreePoint n z) : IsDendritePoint (unshift n z) := by
  rcases hz with rfl | ⟨_, _, hd⟩
  · refine ⟨fun e ↦ ?_, fun e he hpos ↦ ?_, fun e₁ e₂ h1 h2 _ _ ↦ ?_⟩
    · by_cases he : e = 0
      · subst he; simp only [unshift, dyadicI, update_self, edgeLen_zero, (dyadic_lt_one n).le]
      · simp only [unshift, Function.update_of_ne he, Pi.zero_apply, Icc.coe_zero,
          (edgeLen_pos e).le]
    · simp only [unshift, Function.update_of_ne he, Pi.zero_apply, Icc.coe_zero,
        lt_self_iff_false] at hpos
    · left; simp only [unshift, Function.update_of_ne h1, Pi.zero_apply, Icc.coe_zero]
  · exact hd

private theorem isClosed_isSubtreePoint (n : ℕ) : IsClosed {z : ℕ → I | IsSubtreePoint n z} := by
  rw [← closure_subset_iff_isClosed]
  intro z hz
  by_cases hz0 : z = 0
  · exact Or.inl hz0
  · have hzero : z 0 = 0 := by
      have hcl : IsClosed {w : ℕ → I | w 0 = 0} := isClosed_eq (continuous_apply 0) continuous_const
      exact closure_minimal (fun w hw ↦ isSubtreePoint_coord_zero hw) hcl hz
    have hex : ∃ e : ℕ, 0 < (z e : ℝ) := by
      by_contra hnone
      push Not at hnone
      apply hz0
      funext e
      exact Subtype.ext (le_antisymm (hnone e) (z e).property.1)
    obtain ⟨e, hepos⟩ := hex
    have he0 : e ≠ 0 := by rintro rfl; rw [hzero] at hepos; simp only [Icc.coe_zero,
        lt_self_iff_false] at hepos
    have hUo : IsOpen {w : ℕ → I | 0 < (w e : ℝ)} :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp (continuous_apply e))
    obtain ⟨w₀, hw₀U, hw₀S⟩ := mem_closure_iff.1 hz _ hUo hepos
    have hanc : stemEdge n ∈ ancestors e := isSubtreePoint_stemEdge_mem_ancestors hw₀S hw₀U
    have hd_cl : IsClosed {w : ℕ → I | IsDendritePoint (unshift n w)} :=
      isClosed_isDendritePoint.preimage (continuous_unshift n)
    have hdz : IsDendritePoint (unshift n z) :=
      closure_minimal (fun w hw ↦ isSubtreePoint_isDendritePoint_unshift hw) hd_cl hz
    have hye : 0 < (unshift n z e : ℝ) := by
      simpa only [unshift, Function.update_of_ne he0, coe_pos] using hepos
    have hstem : 0 < (z (stemEdge n) : ℝ) := by
      have := dendrite_pos_of_ancestor hdz hanc hye
      simpa only [coe_pos, gt_iff_lt, unshift,
          Function.update_of_ne (stemEdge_ne_zero n)] using this
    exact Or.inr ⟨hzero, hstem, hdz⟩

/-- Explicit edge point inside the zero-shifted `n`-th subtree (`stemEdge n ∈ ancestors e`). -/
private def subEdgePt (_ e : ℕ) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) : ℕ → I :=
  fun d ↦ if d = 0 then 0 else
    ⟨edgeCoord e t d, (edgeCoord_mem_unit e ht0 ht1 d).1,
      (edgeCoord_mem_unit e ht0 ht1 d).2.trans (edgeLen_le_one d)⟩

private theorem subEdgePt_zero (n e : ℕ) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e) :
    subEdgePt n e t ht0 ht1 0 = 0 := by simp only [subEdgePt, ↓reduceIte]

private theorem subEdgePt_self (n e : ℕ) (he : e ≠ 0) (t : ℝ) (ht0 : 0 ≤ t)
    (ht1 : t ≤ edgeLen e) : (subEdgePt n e t ht0 ht1 e : ℝ) = t := by
  simp only [subEdgePt, he, ↓reduceIte, edgeCoord_self]

private theorem subEdgePt_of_notMem (n e : ℕ) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen e)
    {d : ℕ} (hd : d ∉ ancestors e) : (subEdgePt n e t ht0 ht1 d : ℝ) = 0 := by
  by_cases hd0 : d = 0
  · subst hd0; simp only [subEdgePt, ↓reduceIte, Icc.coe_zero]
  · simp only [subEdgePt, hd0, ↓reduceIte, edgeCoord_of_notMem e t hd, Icc.mk_zero, Icc.coe_zero]

private theorem isSubtreePoint_subEdgePt {n e : ℕ} (hanc : stemEdge n ∈ ancestors e)
    {t : ℝ} (htpos : 0 < t) (ht1 : t ≤ edgeLen e) :
    IsSubtreePoint n (subEdgePt n e t htpos.le ht1) := by
  have he0 : e ≠ 0 := by
    rintro rfl
    simp only [ancestors, ↓reduceDIte, Finset.mem_singleton] at hanc
    exact stemEdge_ne_zero n hanc
  have hd_raw := edgeCoord_isDendritePoint e htpos.le ht1
  have hstem_raw : 0 < edgeCoord e t (stemEdge n) := by
    have := dendrite_pos_of_ancestor hd_raw hanc (by simp only [edgeCoord_self, htpos])
    exact this
  have hzero_raw : edgeCoord e t 0 = dyadic n := by
    have hp := hd_raw.2.1 (stemEdge n) (stemEdge_ne_zero n) hstem_raw
    simpa only [parent_stemEdge, attach_stemEdge] using hp
  have hunshift : unshift n (subEdgePt n e t htpos.le ht1) =
      fun d ↦ ⟨edgeCoord e t d, (edgeCoord_mem_unit e htpos.le ht1 d).1,
        (edgeCoord_mem_unit e htpos.le ht1 d).2.trans (edgeLen_le_one d)⟩ := by
    funext d
    by_cases hd0 : d = 0
    · subst hd0
      apply Subtype.ext
      simpa only [unshift, dyadicI, update_self] using hzero_raw.symm
    · simp only [unshift, Function.update_of_ne hd0, subEdgePt, hd0, ↓reduceIte]
  refine Or.inr ⟨subEdgePt_zero n e t htpos.le ht1, ?_, hunshift ▸ hd_raw⟩
  simpa only [subEdgePt, stemEdge_ne_zero n, ↓reduceIte] using hstem_raw

private theorem continuous_subEdgeSegment (n e : ℕ) {a b : ℝ} (ha0 : 0 ≤ a) (ha1 : a ≤ edgeLen e)
    (hb0 : 0 ≤ b) (hb1 : b ≤ edgeLen e) :
    Continuous (fun s : I ↦
      subEdgePt n e ((1 - (s : ℝ)) * a + (s : ℝ) * b)
        (by nlinarith [s.property.1, s.property.2])
        (by nlinarith [s.property.1, s.property.2])) := by
  refine continuous_pi fun d ↦ ?_
  by_cases hd0 : d = 0
  · subst hd0; simp only [subEdgePt, ↓reduceIte]; exact continuous_const
  · by_cases hde : d = e
    · subst hde
      have heq : (fun s : I ↦ subEdgePt n d ((1 - (s : ℝ)) * a + (s : ℝ) * b)
          (by nlinarith [s.property.1, s.property.2])
          (by nlinarith [s.property.1, s.property.2]) d) =
          fun s : I ↦ ⟨(1 - (s : ℝ)) * a + (s : ℝ) * b,
            by nlinarith [s.property.1, s.property.2],
            (by nlinarith [s.property.1, s.property.2] : _ ≤ edgeLen d).trans
              (edgeLen_le_one d)⟩ := by
        funext s; apply Subtype.ext; simp only [subEdgePt, hd0, ↓reduceIte, edgeCoord_self]
      rw [heq]
      exact Continuous.subtype_mk (by fun_prop) _
    · have heq : (fun s : I ↦ subEdgePt n e ((1 - (s : ℝ)) * a + (s : ℝ) * b)
          (by nlinarith [s.property.1, s.property.2])
          (by nlinarith [s.property.1, s.property.2]) d) =
          fun _ : I ↦ subEdgePt n e a ha0 ha1 d := by
        funext s
        apply Subtype.ext
        by_cases he0 : e = 0
        · subst he0
          simp only [subEdgePt, hd0, ↓reduceIte, edgeCoord, ↓reduceDIte, ne_eq, not_false_eq_true,
              update_of_ne, Pi.zero_apply, Icc.mk_zero, Icc.coe_zero]
        · simp only [subEdgePt, hd0, ↓reduceIte, edgeCoord_of_ne he0 _ hde]
      rw [heq]
      exact continuous_const

/-! ### Geodesic contraction on zero-shifted subtrees -/

/-- Total arc-length `∑' e, (z e : ℝ)` of a coordinate vector `z : ℕ → I`. -/
private def subTotalLen (z : ℕ → I) : ℝ := ∑' e : ℕ, (z e : ℝ)

/-- Arc-length along proper ancestors of `e` for `z : ℕ → I`. -/
private def subPrefixLen (e : ℕ) (z : ℕ → I) : ℝ := ∑ a ∈ strictAncestors e, (z a : ℝ)

private theorem continuous_subPrefixLen (e : ℕ) : Continuous (subPrefixLen e) := by
  unfold subPrefixLen
  induction (strictAncestors e) using Finset.cons_induction with
  | empty => simpa only [Finset.sum_empty] using continuous_const
  | cons a s has ih =>
    have heq : (fun z : ℕ → I ↦ ∑ i ∈ Finset.cons a s has, (z i : ℝ)) =
        fun z ↦ (z a : ℝ) + ∑ i ∈ s, (z i : ℝ) := by
      funext z; exact Finset.sum_cons has
    rw [heq]
    exact (continuous_subtypeVal.comp (continuous_apply a)).add ih

private theorem subPrefixLen_nonneg (e : ℕ) (z : ℕ → I) : 0 ≤ subPrefixLen e z :=
  Finset.sum_nonneg fun a _ ↦ (z a).property.1

private theorem subPrefixLen_eq_parent_add {e : ℕ} (he : e ≠ 0) (z : ℕ → I) :
    subPrefixLen e z = subPrefixLen (parent e) z + (z (parent e) : ℝ) := by
  unfold subPrefixLen
  rw [strictAncestors_eq_ancestors_parent he]
  unfold strictAncestors
  rw [add_comm, Finset.add_sum_erase (ancestors (parent e)) (fun a ↦ (z a : ℝ))
    (mem_ancestors_self (parent e))]

/-- Geodesic truncation of `z : ℕ → I` to arc-length `s ≥ 0`. -/
private def subGeodesic (s : ℝ) (z : ℕ → I) : ℕ → I :=
  fun e ↦ ⟨max 0 (min (z e : ℝ) (s - subPrefixLen e z)), le_max_left _ _,
    max_le zero_le_one ((min_le_left _ _).trans (z e).property.2)⟩

private theorem continuous_subGeodesic :
    Continuous (fun p : ℝ × (ℕ → I) ↦ subGeodesic p.1 p.2) := by
  refine continuous_pi fun e ↦ Continuous.subtype_mk ?_ _
  have h1 : Continuous (fun p : ℝ × (ℕ → I) ↦ (p.2 e : ℝ)) :=
    continuous_subtypeVal.comp ((continuous_apply e).comp continuous_snd)
  exact continuous_const.max (h1.min
    (continuous_fst.sub ((continuous_subPrefixLen e).comp continuous_snd)))

private theorem subGeodesic_le (s : ℝ) (z : ℕ → I) (e : ℕ) :
    (subGeodesic s z e : ℝ) ≤ (z e : ℝ) :=
  max_le (z e).property.1 (min_le_left _ _)

private theorem subGeodesic_zero_coord (s : ℝ) {z : ℕ → I} (hz0 : z 0 = 0) :
    subGeodesic s z 0 = 0 := by
  apply Subtype.ext
  have hle := subGeodesic_le s z 0
  rw [hz0] at hle
  exact le_antisymm hle (subGeodesic s z 0).property.1

private theorem subGeodesic_zero_param (z : ℕ → I) : subGeodesic 0 z = 0 := by
  funext e
  apply Subtype.ext
  change max 0 (min (z e : ℝ) (0 - subPrefixLen e z)) = 0
  exact max_eq_left ((min_le_right _ _).trans (by linarith [subPrefixLen_nonneg e z]))

private theorem subGeodesic_of_zero (s : ℝ) : subGeodesic s 0 = 0 := by
  funext e
  apply Subtype.ext
  change max 0 (min ((0 : I) : ℝ) (s - subPrefixLen e 0)) = 0
  exact max_eq_left (min_le_left _ _)

private theorem subGeodesic_eq_of_ge {s : ℝ} {z : ℕ → I} {e : ℕ}
    (hs : subPrefixLen e z + (z e : ℝ) ≤ s) : (subGeodesic s z e : ℝ) = (z e : ℝ) := by
  change max 0 (min (z e : ℝ) (s - subPrefixLen e z)) = (z e : ℝ)
  rw [min_eq_left (by linarith), max_eq_right (z e).property.1]

private theorem subGeodesic_isSubtreePoint {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z)
    (s : ℝ) : IsSubtreePoint n (subGeodesic s z) := by
  rcases hz with rfl | ⟨h0, hstem, hd⟩
  · rw [subGeodesic_of_zero]; exact Or.inl rfl
  · by_cases hgs : (subGeodesic s z (stemEdge n) : ℝ) = 0
    · left
      funext e
      apply Subtype.ext
      by_cases he : e = 0
      · subst he; exact congrArg Subtype.val (subGeodesic_zero_coord s h0)
      · by_contra hne
        have hpos : 0 < (subGeodesic s z e : ℝ) :=
          lt_of_le_of_ne (subGeodesic s z e).property.1 (Ne.symm hne)
        have hze : 0 < (z e : ℝ) := lt_of_lt_of_le hpos (subGeodesic_le s z e)
        have hanc : stemEdge n ∈ ancestors e :=
          isSubtreePoint_stemEdge_mem_ancestors (Or.inr ⟨h0, hstem, hd⟩) hze
        by_cases hEq : e = stemEdge n
        · subst hEq; linarith
        · have hstrict : stemEdge n ∈ strictAncestors e := Finset.mem_erase.2 ⟨Ne.symm hEq, hanc⟩
          have hsub : ancestors (stemEdge n) ⊆ strictAncestors e := fun a ha ↦
            Finset.mem_erase.2 ⟨fun hae ↦ by
              have := le_of_mem_ancestors ha
              have := le_of_mem_ancestors hanc
              have hlt : stemEdge n < e := lt_of_le_of_ne this (Ne.symm hEq)
              omega, ancestors_trans ha hanc⟩
          have hsum : subPrefixLen (stemEdge n) z + (z (stemEdge n) : ℝ) ≤ subPrefixLen e z := by
            have heq : subPrefixLen (stemEdge n) z + (z (stemEdge n) : ℝ) =
                ∑ a ∈ ancestors (stemEdge n), (z a : ℝ) := by
              unfold subPrefixLen strictAncestors
              rw [add_comm, Finset.add_sum_erase (ancestors (stemEdge n)) (fun a ↦ (z a : ℝ))
                (mem_ancestors_self (stemEdge n))]
            rw [heq]
            exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun a _ _ ↦ (z a).property.1
          have hmin : 0 < min (z e : ℝ) (s - subPrefixLen e z) := by
            change 0 < max 0 (min (z e : ℝ) (s - subPrefixLen e z)) at hpos
            rcases lt_max_iff.1 hpos with h | h
            · exact (lt_irrefl 0 h).elim
            · exact h
          have hs : subPrefixLen e z < s := by linarith [lt_of_lt_of_le hmin (min_le_right _ _)]
          have heq_s := subGeodesic_eq_of_ge (s := s) (z := z) (e := stemEdge n) (by linarith)
          linarith
    · have hgs_pos : 0 < (subGeodesic s z (stemEdge n) : ℝ) :=
        lt_of_le_of_ne (subGeodesic s z (stemEdge n)).property.1 (Ne.symm hgs)
      refine Or.inr ⟨subGeodesic_zero_coord s h0, hgs_pos, ?_⟩
      refine ⟨fun e ↦ ?_, fun e he hpos ↦ ?_, fun e₁ e₂ h1 h2 hne hp ↦ ?_⟩
      · by_cases he0 : e = 0
        · subst he0; simp only [unshift, dyadicI, update_self, edgeLen_zero, (dyadic_lt_one n).le]
        · rw [unshift, Function.update_of_ne he0]
          exact (subGeodesic_le s z e).trans
            (isSubtreePoint_le_len (Or.inr ⟨h0, hstem, hd⟩) e)
      · rw [unshift, Function.update_of_ne he] at hpos
        have hmin : 0 < min (z e : ℝ) (s - subPrefixLen e z) := by
          change 0 < max 0 (min (z e : ℝ) (s - subPrefixLen e z)) at hpos
          rcases lt_max_iff.1 hpos with h | h
          · exact (lt_irrefl 0 h).elim
          · exact h
        have hze : 0 < (z e : ℝ) := lt_of_lt_of_le hmin (min_le_left _ _)
        have hs : subPrefixLen e z < s := by linarith [lt_of_lt_of_le hmin (min_le_right _ _)]
        by_cases hpe0 : parent e = 0
        · have hanc : stemEdge n ∈ ancestors e :=
            isSubtreePoint_stemEdge_mem_ancestors (Or.inr ⟨h0, hstem, hd⟩) hze
          have heq : e = stemEdge n := by
            rw [ancestors, dite_eq_right he, hpe0, Finset.mem_insert] at hanc
            rcases hanc with h | h
            · exact h.symm
            · simp only [ancestors, ↓reduceDIte, Finset.mem_singleton] at h
              exact (stemEdge_ne_zero n h).elim
          subst heq
          simp only [unshift, dyadicI, parent_stemEdge, update_self, attach_stemEdge]
        · rw [unshift, Function.update_of_ne hpe0]
          have hpre := subPrefixLen_eq_parent_add he z
          rw [subGeodesic_eq_of_ge (by linarith)]
          have hpar := hd.2.1 e he (by simpa [unshift, Function.update_of_ne he] using hze)
          simpa only [unshift, Function.update_of_ne hpe0] using hpar
      · rw [unshift, Function.update_of_ne h1, Function.update_of_ne h2]
        rcases isSubtreePoint_disjoint_siblings (Or.inr ⟨h0, hstem, hd⟩) h1 h2 hne hp with h | h
        · left
          exact le_antisymm ((subGeodesic_le s z e₁).trans h.le)
            (subGeodesic s z e₁).property.1
        · right
          exact le_antisymm ((subGeodesic_le s z e₂).trans h.le)
            (subGeodesic s z e₂).property.1

private theorem subGeodesic_totalLen {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z) :
    subGeodesic (subTotalLen z) z = z := by
  have hsum : Summable (fun e : ℕ ↦ (z e : ℝ)) :=
    Summable.of_nonneg_of_le (fun e ↦ (z e).property.1) (isSubtreePoint_le_len hz) summable_edgeLen
  funext e
  apply Subtype.ext
  apply subGeodesic_eq_of_ge
  have heq : subPrefixLen e z + (z e : ℝ) = ∑ a ∈ ancestors e, (z a : ℝ) := by
    unfold subPrefixLen strictAncestors
    rw [add_comm, Finset.add_sum_erase (ancestors e) (fun a ↦ (z a : ℝ)) (mem_ancestors_self e)]
  rw [heq]
  exact hsum.sum_le_tsum (ancestors e) (fun a _ ↦ (z a).property.1)

private theorem subGeodesic_at_edge {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z)
    {e : ℕ} (hpos : 0 < (z e : ℝ)) :
    subGeodesic (subPrefixLen e z + (z e : ℝ)) z =
      subEdgePt n e (z e : ℝ) (z e).property.1 (isSubtreePoint_le_len hz e) := by
  have hanc_s : stemEdge n ∈ ancestors e := isSubtreePoint_stemEdge_mem_ancestors hz hpos
  have hsub_e : IsSubtreePoint n
      (subEdgePt n e (z e : ℝ) (z e).property.1 (isSubtreePoint_le_len hz e)) :=
    isSubtreePoint_subEdgePt hanc_s hpos (isSubtreePoint_le_len hz e)
  have he0 : e ≠ 0 := by rintro rfl; rw [isSubtreePoint_coord_zero hz] at hpos; simp only [
      Icc.coe_zero, lt_self_iff_false] at hpos
  funext d
  apply Subtype.ext
  by_cases hd0 : d = 0
  · subst hd0
    rw [subEdgePt_zero, subGeodesic_zero_coord _ (isSubtreePoint_coord_zero hz)]
  · by_cases hde : d = e
    · subst hde
      rw [subGeodesic_eq_of_ge le_rfl, subEdgePt_self n d he0]
    · by_cases hd : d ∈ ancestors e
      · have hstrict : d ∈ strictAncestors e := Finset.mem_erase.2 ⟨hde, hd⟩
        have hsub : ancestors d ⊆ strictAncestors e := fun a ha ↦
          Finset.mem_erase.2 ⟨fun hae ↦ by
            have := le_of_mem_ancestors ha
            have := le_of_mem_ancestors hd
            have hlt : d < e := lt_of_le_of_ne this hde
            omega, ancestors_trans ha hd⟩
        have hsum : subPrefixLen d z + (z d : ℝ) ≤ subPrefixLen e z := by
          have heq : subPrefixLen d z + (z d : ℝ) = ∑ a ∈ ancestors d, (z a : ℝ) := by
            unfold subPrefixLen strictAncestors
            rw [add_comm, Finset.add_sum_erase (ancestors d) (fun a ↦ (z a : ℝ))
              (mem_ancestors_self d)]
          rw [heq]
          exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun a _ _ ↦ (z a).property.1
        rw [subGeodesic_eq_of_ge (by linarith [(z e).property.1])]
        have hdz := isSubtreePoint_isDendritePoint_unshift hz
        have hde_pt := isSubtreePoint_isDendritePoint_unshift hsub_e
        have heq_u := dendrite_eq_of_strictAncestor hdz hde_pt hstrict
          (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hpos)
          (by simpa [unshift, Function.update_of_ne he0, subEdgePt_self n e he0] using hpos)
        simpa only [unshift, Function.update_of_ne hd0] using heq_u
      · rw [subEdgePt_of_notMem n e _ _ _ hd]
        by_cases hzd : (z d : ℝ) = 0
        · exact le_antisymm ((subGeodesic_le _ z d).trans hzd.le) (subGeodesic _ z d).property.1
        · have hzd_pos : 0 < (z d : ℝ) := lt_of_le_of_ne (z d).property.1 (Ne.symm hzd)
          have hdz := isSubtreePoint_isDendritePoint_unshift hz
          rcases dendrite_support_comparable hdz (a := d) (b := e)
              (by simpa only [unshift, Function.update_of_ne hd0, coe_pos] using hzd_pos)
              (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hpos) with h1 | h2
          · exact (hd h1).elim
          · have hsub : ancestors e ⊆ strictAncestors d := fun a ha ↦
              Finset.mem_erase.2 ⟨fun had ↦ by subst had; exact hd ha, ancestors_trans ha h2⟩
            have hsum : subPrefixLen e z + (z e : ℝ) ≤ subPrefixLen d z := by
              have heq : subPrefixLen e z + (z e : ℝ) = ∑ a ∈ ancestors e, (z a : ℝ) := by
                unfold subPrefixLen strictAncestors
                rw [add_comm, Finset.add_sum_erase (ancestors e) (fun a ↦ (z a : ℝ))
                  (mem_ancestors_self e)]
              rw [heq]
              exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun a _ _ ↦ (z a).property.1
            change max 0 (min (z d : ℝ) (subPrefixLen e z + (z e : ℝ) - subPrefixLen d z)) = 0
            exact max_eq_left ((min_le_right _ _).trans (by linarith))

/-! ### General rigid-dendrite attachment space `RigidAttachment K d` -/

/-- Defining predicate of `RigidAttachment K d` inside `K × (ℕ → unitInterval)`: either on the
base `K × {0}` or in the `n`-th zero-shifted rigid dendrite subtree attached at `d n`. -/
def IsRigidAttachmentPoint {K : Type*} (d : ℕ → K) (p : K × (ℕ → I)) : Prop :=
  p.2 = 0 ∨ ∃ n : ℕ, p.1 = d n ∧ IsSubtreePoint n p.2

end RigidAttachmentsConstruction

open RigidAttachmentsConstruction

/-- The rigid-dendrite attachment space over a base space `K` along an attachment sequence
`d : ℕ → K`: the closed subspace `(K × {0}) ∪ ⋃ n, {d n} × T_n` of `K × (ℕ → unitInterval)`. -/
abbrev RigidAttachment (K : Type*) (d : ℕ → K) : Type _ :=
  {p : K × (ℕ → I) // IsRigidAttachmentPoint d p}

namespace RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

/-! ### Basic topology and Polishness -/

/-- `IsRigidAttachmentPoint d` defines a closed subset of `K × (ℕ → I)` whenever `K` is `T₂`. -/
theorem isClosed_isRigidAttachmentPoint [T2Space K] :
    IsClosed {p : K × (ℕ → I) | IsRigidAttachmentPoint d p} := by
  rw [← closure_subset_iff_isClosed]
  intro p hp
  by_cases hp0 : p.2 = 0
  · exact Or.inl hp0
  · have hzero : p.2 0 = 0 := by
      have hcl : IsClosed {q : K × (ℕ → I) | q.2 0 = 0} :=
        isClosed_eq ((continuous_apply 0).comp continuous_snd) continuous_const
      refine closure_minimal (fun q hq ↦ ?_) hcl hp
      change q.2 0 = 0
      rcases hq with hq0 | ⟨_, _, hsub⟩
      · rw [hq0]; rfl
      · exact isSubtreePoint_coord_zero hsub
    have hex : ∃ e : ℕ, 0 < (p.2 e : ℝ) := by
      by_contra hnone
      push Not at hnone
      apply hp0
      funext e
      exact Subtype.ext (le_antisymm (hnone e) (p.2 e).property.1)
    obtain ⟨e, hepos⟩ := hex
    let U : Set (K × (ℕ → I)) := {q | 0 < (q.2 e : ℝ)}
    have hUo : IsOpen U :=
      isOpen_lt continuous_const
        (continuous_subtypeVal.comp ((continuous_apply e).comp continuous_snd))
    obtain ⟨q₀, hq₀U, hq₀S⟩ := mem_closure_iff.1 hp U hUo hepos
    have hq₀ne : q₀.2 ≠ 0 := fun h ↦ by simp only [coe_pos, mem_ofPred_eq, h, Pi.zero_apply,
        lt_self_iff_false, U] at hq₀U
    obtain ⟨n₀, -, hsub₀⟩ : ∃ n, q₀.1 = d n ∧ IsSubtreePoint n q₀.2 :=
      hq₀S.resolve_left hq₀ne
    have hanc₀ : stemEdge n₀ ∈ ancestors e := isSubtreePoint_stemEdge_mem_ancestors hsub₀ hq₀U
    have hFcl : IsClosed ({d n₀} ×ˢ {w : ℕ → I | IsSubtreePoint n₀ w}) :=
      isClosed_singleton.prod (isClosed_isSubtreePoint n₀)
    have hp_cl : p ∈ closure (U ∩ {q : K × (ℕ → I) | IsRigidAttachmentPoint d q}) := by
      rw [mem_closure_iff]
      intro V hVo hpV
      obtain ⟨q, ⟨hqV, hqU⟩, hqS⟩ := mem_closure_iff.1 hp (V ∩ U) (hVo.inter hUo) ⟨hpV, hepos⟩
      exact ⟨q, hqV, hqU, hqS⟩
    have hsubF : U ∩ {q : K × (ℕ → I) | IsRigidAttachmentPoint d q} ⊆
        {d n₀} ×ˢ {w : ℕ → I | IsSubtreePoint n₀ w} := by
      rintro q ⟨hqU, hqS⟩
      have hqne : q.2 ≠ 0 := fun h ↦ by simp only [coe_pos, mem_ofPred_eq, h, Pi.zero_apply,
          lt_self_iff_false, U] at hqU
      obtain ⟨n, hq1, hsub⟩ := hqS.resolve_left hqne
      have hanc : stemEdge n ∈ ancestors e := isSubtreePoint_stemEdge_mem_ancestors hsub hqU
      have hnn : n = n₀ := stemEdge_eq_of_ancestors hanc hanc₀
      subst hnn
      exact ⟨hq1, hsub⟩
    have hpF := closure_minimal hsubF hFcl hp_cl
    exact Or.inr ⟨n₀, hpF.1, hpF.2⟩

/-- `RigidAttachment K d` is Hausdorff whenever `K` is Hausdorff. -/
theorem t2Space [T2Space K] : T2Space (RigidAttachment K d) := inferInstance

/-- `RigidAttachment K d` is compact whenever `K` is compact Hausdorff. -/
theorem compactSpace [T2Space K] [CompactSpace K] : CompactSpace (RigidAttachment K d) :=
  isCompact_iff_compactSpace.1 (isClosed_isRigidAttachmentPoint (d := d)).isCompact

/-- `RigidAttachment K d` is second-countable whenever `K` is second-countable. -/
theorem secondCountableTopology [SecondCountableTopology K] :
    SecondCountableTopology (RigidAttachment K d) :=
  (⟨rfl⟩ : Topology.IsInducing
    (Subtype.val : RigidAttachment K d → K × (ℕ → I))).secondCountableTopology

/-- `RigidAttachment K d` is separable whenever `K` is second-countable. -/
theorem separableSpace [SecondCountableTopology K] : SeparableSpace (RigidAttachment K d) := by
  have _ : SecondCountableTopology (RigidAttachment K d) := secondCountableTopology
  exact inferInstance

/-- `RigidAttachment K d` is metrizable whenever `K` is metrizable. -/
theorem metrizableSpace [MetrizableSpace K] : MetrizableSpace (RigidAttachment K d) :=
  (Topology.IsEmbedding.subtypeVal (p := IsRigidAttachmentPoint d)).metrizableSpace

/-- `RigidAttachment K d` is completely metrizable when `K` is completely metrizable and `T₂`. -/
theorem isCompletelyMetrizableSpace [T2Space K] [IsCompletelyMetrizableSpace K] :
    IsCompletelyMetrizableSpace (RigidAttachment K d) :=
  (isClosed_isRigidAttachmentPoint (d := d)).isCompletelyMetrizableSpace

/-- `RigidAttachment K d` is a Polish space whenever `K` is Polish. -/
theorem polishSpace [PolishSpace K] : PolishSpace (RigidAttachment K d) := by
  have _ : SecondCountableTopology (RigidAttachment K d) := secondCountableTopology
  have _ : IsCompletelyMetrizableSpace (RigidAttachment K d) := isCompletelyMetrizableSpace
  exact inferInstance

/-- Inclusion of the base `K` into `RigidAttachment K d` as `K × {0}`. -/
def baseIncl (k : K) : RigidAttachment K d := ⟨(k, 0), Or.inl rfl⟩

/-- `baseIncl` is a closed embedding whenever `K` is `T₂`. -/
theorem isClosedEmbedding_baseIncl : Topology.IsClosedEmbedding (baseIncl (d := d)) := by
  have hcont : Continuous (baseIncl (d := d)) :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  have hinj : Injective (baseIncl (d := d)) := fun _ _ h ↦
    congrArg (fun x : RigidAttachment K d ↦ x.val.1) h
  have hrange : range (baseIncl (d := d)) = {x : RigidAttachment K d | x.val.2 = 0} := by
    ext x
    simp only [mem_range, mem_ofPred_eq]
    constructor
    · rintro ⟨k, rfl⟩; rfl
    · intro h0
      exact ⟨x.val.1, Subtype.ext (Prod.ext rfl h0.symm)⟩
  have hcl : IsClosed (range (baseIncl (d := d))) := by
    rw [hrange]
    exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hind : Topology.IsInducing (baseIncl (d := d)) := by
    refine ⟨TopologicalSpace.ext_iff.2 fun U ↦ ?_⟩
    rw [isOpen_induced_iff]
    constructor
    · intro hUo
      refine ⟨(fun x : RigidAttachment K d ↦ x.val.1) ⁻¹' U,
        hUo.preimage (continuous_fst.comp continuous_subtypeVal), ?_⟩
      ext k; simp only [mem_preimage, baseIncl]
    · rintro ⟨W, hWo, rfl⟩
      exact hWo.preimage hcont
  exact ⟨⟨hind, hinj⟩, hcl⟩

/-- Continuous retraction `RigidAttachment K d → K` onto the base. -/
def baseRetract : C(RigidAttachment K d, K) :=
  ⟨fun x ↦ x.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- `baseRetract` is a left inverse to `baseIncl`. -/
theorem baseRetract_baseIncl (k : K) : baseRetract (baseIncl (d := d) k) = k := rfl

omit [TopologicalSpace K] in
/-- Coordinate bound for every point of `RigidAttachment K d`. -/
private theorem coord_le_len (x : RigidAttachment K d) (e : ℕ) : (x.val.2 e : ℝ) ≤ edgeLen e := by
  rcases x.property with h0 | ⟨_, _, hsub⟩
  · rw [h0]; simp only [Pi.zero_apply, Icc.coe_zero, (edgeLen_pos e).le]
  · exact isSubtreePoint_le_len hsub e

/-- Total arc-length is continuous on `RigidAttachment K d`. -/
private theorem continuous_subTotalLen_attach :
    Continuous (fun x : RigidAttachment K d ↦ subTotalLen x.val.2) :=
  continuous_tsum
    (fun e ↦ continuous_subtypeVal.comp
      ((continuous_apply e).comp (continuous_snd.comp continuous_subtypeVal)))
    summable_edgeLen fun e x ↦ by
      rw [Real.norm_eq_abs, abs_of_nonneg (x.val.2 e).property.1]
      exact coord_le_len x e

/-- Geodesic truncation stays inside `RigidAttachment K d`. -/
private def attachGeodesic (s : ℝ) (x : RigidAttachment K d) : RigidAttachment K d :=
  ⟨(x.val.1, subGeodesic s x.val.2), by
    rcases x.property with h0 | ⟨n, h1, hsub⟩
    · left; rw [h0]; exact subGeodesic_of_zero s
    · exact Or.inr ⟨n, h1, subGeodesic_isSubtreePoint hsub s⟩⟩

private theorem continuous_attachGeodesic :
    Continuous (fun p : ℝ × RigidAttachment K d ↦ attachGeodesic p.1 p.2) :=
  Continuous.subtype_mk
    ((continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)).prodMk
      (continuous_subGeodesic.comp (continuous_fst.prodMk
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))) _

omit [TopologicalSpace K] in
private theorem attachGeodesic_zero (x : RigidAttachment K d) :
    attachGeodesic 0 x = baseIncl x.val.1 := by
  apply Subtype.ext
  exact Prod.ext rfl (subGeodesic_zero_param x.val.2)

omit [TopologicalSpace K] in
private theorem attachGeodesic_totalLen (x : RigidAttachment K d) :
    attachGeodesic (subTotalLen x.val.2) x = x := by
  apply Subtype.ext
  refine Prod.ext rfl ?_
  change subGeodesic (subTotalLen x.val.2) x.val.2 = x.val.2
  rcases x.property with h0 | ⟨n, _, hsub⟩
  · rw [h0]; exact subGeodesic_of_zero _
  · exact subGeodesic_totalLen hsub

omit [TopologicalSpace K] in
/-- `RigidAttachment K d` is nontrivial (each attached subtree contains a nonzero point). -/
theorem nontrivial : Nontrivial (RigidAttachment K d) := by
  let a : RigidAttachment K d := baseIncl (d 0)
  let b : RigidAttachment K d :=
    ⟨(d 0, subEdgePt 0 (stemEdge 0) (edgeLen (stemEdge 0)) (edgeLen_pos _).le le_rfl),
      Or.inr ⟨0, rfl, isSubtreePoint_subEdgePt (mem_ancestors_self _) (edgeLen_pos _) le_rfl⟩⟩
  refine ⟨⟨a, b, fun h ↦ ?_⟩⟩
  have hval := congrArg (fun x : RigidAttachment K d ↦ (x.val.2 (stemEdge 0) : ℝ)) h
  dsimp only [baseIncl, Pi.zero_apply, Icc.coe_zero, a, b] at hval
  rw [subEdgePt_self 0 (stemEdge 0) (stemEdge_ne_zero 0)] at hval
  linarith [edgeLen_pos (stemEdge 0)]

/-- `RigidAttachment K d` is never nowhere locally compact (the open subtree `T_0 \ {0}` lies
inside the compact set `{d 0} × T_0`). -/
theorem not_nowhereLocallyCompactSpace :
    ¬NowhereLocallyCompactSpace (RigidAttachment K d) := by
  intro hnlc
  let C : Set (RigidAttachment K d) :=
    {x | x.val.1 = d 0 ∧ IsSubtreePoint 0 x.val.2}
  let U : Set (RigidAttachment K d) := {x | 0 < (x.val.2 (stemEdge 0) : ℝ)}
  have hCcmp : IsCompact C := by
    let S : Set (K × (ℕ → I)) := {d 0} ×ˢ {z : ℕ → I | IsSubtreePoint 0 z}
    have hScmp : IsCompact S :=
      isCompact_singleton.prod (isClosed_isSubtreePoint 0).isCompact
    have himg : Subtype.val '' C = S := by
      ext p
      simp only [C, S, mem_image, mem_prod, mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro ⟨x, ⟨h1, h2⟩, rfl⟩; exact ⟨h1, h2⟩
      · rintro ⟨h1, h2⟩; exact ⟨⟨p, Or.inr ⟨0, h1, h2⟩⟩, ⟨h1, h2⟩, rfl⟩
    have hci := (⟨rfl⟩ : Topology.IsInducing
      (Subtype.val : RigidAttachment K d → K × (ℕ → I))).isCompact_iff (s := C)
    rw [himg] at hci
    exact hci.2 hScmp
  have hUo : IsOpen U :=
    isOpen_lt continuous_const
      (continuous_subtypeVal.comp ((continuous_apply (stemEdge 0)).comp
        (continuous_snd.comp continuous_subtypeVal)))
  have hUC : U ⊆ C := by
    intro x hx
    have hne : x.val.2 ≠ 0 := fun h ↦ by simp only [coe_pos, mem_ofPred_eq, h, Pi.zero_apply,
        lt_self_iff_false, U] at hx
    obtain ⟨n, h1, hsub⟩ := x.property.resolve_left hne
    have hanc : stemEdge n ∈ ancestors (stemEdge 0) :=
      isSubtreePoint_stemEdge_mem_ancestors hsub hx
    have hn0 : n = 0 := stemEdge_eq_of_ancestors hanc (mem_ancestors_self _)
    subst hn0
    exact ⟨h1, hsub⟩
  let pt : RigidAttachment K d :=
    ⟨(d 0, subEdgePt 0 (stemEdge 0) (edgeLen (stemEdge 0)) (edgeLen_pos _).le le_rfl),
      Or.inr ⟨0, rfl, isSubtreePoint_subEdgePt (mem_ancestors_self _) (edgeLen_pos _) le_rfl⟩⟩
  have hptU : pt ∈ U := by
    change 0 < (subEdgePt 0 (stemEdge 0) (edgeLen (stemEdge 0))
      (edgeLen_pos _).le le_rfl (stemEdge 0) : ℝ)
    rw [subEdgePt_self 0 (stemEdge 0) (stemEdge_ne_zero 0)]
    exact edgeLen_pos _
  have hptInt : pt ∈ interior C := mem_interior.2 ⟨U, hUC, hUo, hptU⟩
  rw [hnlc.out C hCcmp] at hptInt
  exact hptInt

/-! ### Contractibility and connectedness -/

/-- `RigidAttachment K d` is contractible whenever `K` is contractible (geodesically deform every
subtree onto `K × {0}`, then contract `K`). -/
theorem contractibleSpace [ContractibleSpace K] : ContractibleSpace (RigidAttachment K d) := by
  obtain ⟨k₀, ⟨HK⟩⟩ := id_nullhomotopic K
  let clamp : I × RigidAttachment K d → I := fun p ↦
    ⟨max 0 (min 1 (2 * (p.1 : ℝ) - 1)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  let Hfun : I × RigidAttachment K d → RigidAttachment K d := fun p ↦
    if (p.1 : ℝ) ≤ 1 / 2 then
      attachGeodesic ((1 - 2 * (p.1 : ℝ)) * subTotalLen p.2.val.2) p.2
    else
      baseIncl (HK (clamp p, p.2.val.1))
  let H : ContinuousMap.Homotopy (ContinuousMap.id (RigidAttachment K d))
      (ContinuousMap.const (RigidAttachment K d) (baseIncl k₀)) :=
    { toFun := Hfun
      continuous_toFun := by
        refine Continuous.if_le ?_ ?_
          (continuous_subtypeVal.comp continuous_fst) continuous_const ?_
        · exact continuous_attachGeodesic.comp
            (((continuous_const.sub (continuous_const.mul
              (continuous_subtypeVal.comp continuous_fst))).mul
              (continuous_subTotalLen_attach.comp continuous_snd)).prodMk continuous_snd)
        · have hbase : Continuous (baseIncl (d := d)) :=
            (continuous_id.prodMk continuous_const).subtype_mk _
          have hclamp : Continuous clamp := Continuous.subtype_mk
            (continuous_const.max (continuous_const.min
              ((continuous_const.mul (continuous_subtypeVal.comp continuous_fst)).sub
                continuous_const))) _
          exact hbase.comp (HK.continuous.comp
            (hclamp.prodMk (continuous_fst.comp (continuous_subtypeVal.comp continuous_snd))))
        · intro p hp
          have h1 : (1 - 2 * (p.1 : ℝ)) * subTotalLen p.2.val.2 = 0 := by rw [hp]; ring
          rw [h1, attachGeodesic_zero]
          have h0 : clamp p = 0 := by
            apply Subtype.ext; change max 0 (min 1 (2 * (p.1 : ℝ) - 1)) = 0; rw [hp]; norm_num
          rw [h0, HK.apply_zero]
          rfl
      map_zero_left := fun x ↦ by
        have h0 : ((0 : I) : ℝ) ≤ 1 / 2 := by norm_num
        dsimp only [Hfun]
        rw [ite_eq_left h0]
        have hval : (1 - 2 * ((0 : I) : ℝ)) * subTotalLen x.val.2 = subTotalLen x.val.2 := by
          norm_num
        rw [hval, attachGeodesic_totalLen]
        rfl
      map_one_left := fun x ↦ by
        have h1 : ¬((1 : I) : ℝ) ≤ 1 / 2 := by norm_num
        dsimp only [Hfun]
        rw [ite_eq_right h1]
        have hone : clamp (1, x) = 1 := by
          apply Subtype.ext; change max 0 (min 1 (2 * ((1 : I) : ℝ) - 1)) = 1; norm_num
        rw [hone, HK.apply_one]
        rfl }
  exact (contractible_iff_id_nullhomotopic (RigidAttachment K d)).2 ⟨baseIncl k₀, ⟨H⟩⟩

/-- `RigidAttachment K d` is path-preconnected whenever `K` is contractible. -/
theorem pathPreconnectedSpace [ContractibleSpace K] :
    PathPreconnectedSpace (RigidAttachment K d) := by
  have _ : ContractibleSpace (RigidAttachment K d) := contractibleSpace
  exact PolishSpaces.contractible_pathPreconnected

/-- `RigidAttachment K d` is preconnected whenever `K` is contractible. -/
theorem preconnectedSpace [ContractibleSpace K] : PreconnectedSpace (RigidAttachment K d) := by
  have _ : ContractibleSpace (RigidAttachment K d) := contractibleSpace
  have _ : Nonempty (RigidAttachment K d) := PolishSpaces.nonempty_of_contractible
  have _ : PathPreconnectedSpace (RigidAttachment K d) := pathPreconnectedSpace
  have _ : PathConnectedSpace (RigidAttachment K d) :=
    ⟨inferInstance, PathPreconnectedSpace.joined⟩
  infer_instance

/-! ### Local connectedness -/

/-- A subset `S` containing a preconnected base `B` where every `x ∈ S` is joined by a path in `S`
to some point of `B` is preconnected. -/
private theorem isPreconnected_of_paths_to_set {X : Type*} [TopologicalSpace X] {S B : Set X}
    (hB : IsPreconnected B) (hBS : B ⊆ S)
    (hpath : ∀ x ∈ S, ∃ b ∈ B, ∃ γ : Path x b, range γ ⊆ S) : IsPreconnected S := by
  intro U V hUo hVo hcov ⟨x, hxS, hxU⟩ ⟨y, hyS, hyV⟩
  obtain ⟨bx, hbxB, γx, hγx⟩ := hpath x hxS
  obtain ⟨by_, hbyB, γy, hγy⟩ := hpath y hyS
  by_cases hbxU : bx ∈ U
  · by_cases hbyV : by_ ∈ V
    · obtain ⟨z, hzB, hzU, hzV⟩ :=
        hB U V hUo hVo (hBS.trans hcov) ⟨bx, hbxB, hbxU⟩ ⟨by_, hbyB, hbyV⟩
      exact ⟨z, hBS hzB, hzU, hzV⟩
    · have hbyU : by_ ∈ U := (hcov (hBS hbyB)).resolve_right hbyV
      have hconn : IsPreconnected (range γy) := isPreconnected_range γy.continuous
      obtain ⟨z, hz, hzU, hzV⟩ := hconn U V hUo hVo (hγy.trans hcov)
        ⟨by_, ⟨1, γy.target⟩, hbyU⟩ ⟨y, ⟨0, γy.source⟩, hyV⟩
      exact ⟨z, hγy hz, hzU, hzV⟩
  · have hbxV : bx ∈ V := (hcov (hBS hbxB)).resolve_left hbxU
    have hconn : IsPreconnected (range γx) := isPreconnected_range γx.continuous
    obtain ⟨z, hz, hzU, hzV⟩ := hconn U V hUo hVo (hγx.trans hcov)
      ⟨x, ⟨0, γx.source⟩, hxU⟩ ⟨bx, ⟨1, γx.target⟩, hbxV⟩
    exact ⟨z, hγx hz, hzU, hzV⟩

/-- Helper: extract a finite coordinate box around `0 : ℕ → I` inside an open set `O ∋ 0`. -/
private theorem exists_finset_eps_nhds_zero {O : Set (ℕ → I)} (hOo : IsOpen O)
    (h0 : (0 : ℕ → I) ∈ O) :
    ∃ (F : Finset ℕ) (ε : ℝ), 0 < ε ∧ {z : ℕ → I | ∀ m ∈ F, (z m : ℝ) < ε} ⊆ O := by
  classical
  obtain ⟨F, u, hu, hFsub⟩ := (isOpen_pi_iff.1 hOo) 0 h0
  have hball : ∀ m : F, ∃ r : ℝ, 0 < r ∧ Metric.ball (0 : I) r ⊆ u m.val := fun m ↦
    Metric.mem_nhds_iff.1 ((hu m.val m.property).1.mem_nhds (hu m.val m.property).2)
  choose r hrpos hrsub using hball
  let radii : Finset ℝ := insert 1 (Finset.univ.image r)
  have hne : radii.Nonempty := ⟨1, Finset.mem_insert_self _ _⟩
  let ε : ℝ := radii.min' hne
  have hεpos : 0 < ε := by
    rw [Finset.lt_min'_iff]
    intro y hy
    rcases Finset.mem_insert.1 hy with rfl | hy'
    · exact zero_lt_one
    · obtain ⟨m, _, rfl⟩ := Finset.mem_image.1 hy'
      exact hrpos m
  refine ⟨F, ε, hεpos, fun z hz ↦ hFsub fun m hm ↦ ?_⟩
  have hεr : ε ≤ r ⟨m, hm⟩ :=
    Finset.min'_le radii _
      (Finset.mem_insert_of_mem (Finset.mem_image_of_mem r (Finset.mem_univ _)))
  apply hrsub ⟨m, hm⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
    abs_of_nonneg (z m).property.1]
  exact lt_of_lt_of_le (hz m hm) hεr

omit [TopologicalSpace K] in
/-- Uniform stem-threshold lemma: given a finite coordinate set `F` and `ε > 0`, there exist
`N : ℕ` and `δ > 0` such that any point `x` of `RigidAttachment K d` with `x.2 (stemEdge n) < δ`
for all `n < N` satisfies `x.2 m < ε` for all `m ∈ F`. -/
private theorem exists_stem_threshold (F : Finset ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ (N : ℕ) (δ : ℝ), 0 < δ ∧ δ ≤ ε ∧
      ∀ (x : RigidAttachment K d), (∀ n < N, (x.val.2 (stemEdge n) : ℝ) < δ) →
        ∀ m ∈ F, (x.val.2 m : ℝ) < ε := by
  classical
  let M : ℕ := F.sup id
  let N : ℕ := M + 1
  let cands : Finset ℝ := insert ε ((Finset.range (M + 1)).image attach)
  have hne : cands.Nonempty := ⟨ε, Finset.mem_insert_self _ _⟩
  let δ : ℝ := cands.min' hne / 2
  have hmin_pos : 0 < cands.min' hne := by
    rw [Finset.lt_min'_iff]
    intro y hy
    rcases Finset.mem_insert.1 hy with rfl | hy'
    · exact hε
    · obtain ⟨c, _, rfl⟩ := Finset.mem_image.1 hy'
      exact attach_pos c
  have hδpos : 0 < δ := half_pos hmin_pos
  have hδle_eps : δ ≤ ε := by
    have hle : cands.min' hne ≤ ε := Finset.min'_le cands ε (Finset.mem_insert_self _ _)
    dsimp only [δ]; linarith
  refine ⟨N, δ, hδpos, hδle_eps, fun x hx m hmF ↦ ?_⟩
  rcases x.property with h0 | ⟨n, _, hsub⟩
  · rw [h0]; simpa only [Pi.zero_apply, Icc.coe_zero] using hε
  · by_cases hne0 : x.val.2 = 0
    · rw [hne0]; simpa only [Pi.zero_apply, Icc.coe_zero] using hε
    · by_cases hzm : (x.val.2 m : ℝ) = 0
      · rw [hzm]; exact hε
      · have hzm_pos : 0 < (x.val.2 m : ℝ) := lt_of_le_of_ne (x.val.2 m).property.1 (Ne.symm hzm)
        have hanc : stemEdge n ∈ ancestors m := isSubtreePoint_stemEdge_mem_ancestors hsub hzm_pos
        have hmM : m ≤ M := Finset.le_sup (f := id) hmF
        have hle_sm : stemEdge n ≤ m := le_of_mem_ancestors hanc
        have hnN : n < N := by
          have := lt_stemEdge n
          omega
        by_cases hmeq : m = stemEdge n
        · subst hmeq
          exact (hx n hnN).trans_le hδle_eps
        · exfalso
          have hstrict : stemEdge n ∈ strictAncestors m := Finset.mem_erase.2 ⟨Ne.symm hmeq, hanc⟩
          obtain ⟨c, hc_anc, hc0, hpc⟩ := exists_child_of_strictAncestors hstrict
          have hc_le : c ≤ M := (le_of_mem_ancestors hc_anc).trans hmM
          have hc_pos : 0 < (x.val.2 c : ℝ) := by
            have hdz := isSubtreePoint_isDendritePoint_unshift hsub
            have hm0 : m ≠ 0 := by
              rintro rfl
              rw [isSubtreePoint_coord_zero hsub] at hzm_pos
              simp only [Icc.coe_zero, lt_self_iff_false] at hzm_pos
            have := dendrite_pos_of_ancestor hdz hc_anc
              (by simpa only [unshift, Function.update_of_ne hm0, coe_pos] using hzm_pos)
            simpa only [coe_pos, gt_iff_lt, unshift, Function.update_of_ne hc0] using this
          have hc_ne_s : c ≠ stemEdge n := by
            intro hEq; subst hEq; rw [parent_stemEdge] at hpc; exact stemEdge_ne_zero n hpc.symm
          have hpar := isSubtreePoint_parent_of_pos hsub hc_ne_s hc_pos
          rw [hpc] at hpar
          have hle_att : cands.min' hne ≤ attach c :=
            Finset.min'_le cands _ (Finset.mem_insert_of_mem
              (Finset.mem_image_of_mem attach (Finset.mem_range.2 (Nat.lt_succ_of_le hc_le))))
          have hlt := hx n hnN
          dsimp only [δ] at hlt
          linarith

/-- `RigidAttachment K d` is locally connected whenever `K` is locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace K] :
    LocallyConnectedSpace (RigidAttachment K d) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x W hW
  rcases eq_or_ne x.val.2 0 with hx0 | hxne
  · obtain ⟨W', hW'sub, hW'o, hxW'⟩ := mem_nhds_iff.1 hW
    obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 hW'o
    have hxO : x.val ∈ O := by
      have : x ∈ Subtype.val ⁻¹' O := hOpre.symm ▸ hxW'
      exact this
    obtain ⟨U, V, hUo, hVo, hxU, hxV, hUVO⟩ := isOpen_prod_iff.1 hOo x.val.1 x.val.2 hxO
    rw [hx0] at hxV
    obtain ⟨F, ε, hεpos, hFV⟩ := exists_finset_eps_nhds_zero hVo hxV
    obtain ⟨N, δ, hδpos, -, hthresh⟩ := exists_stem_threshold (K := K) (d := d) F hεpos
    obtain ⟨U₀, hU₀nhds, hU₀conn, hU₀U⟩ :=
      (locallyConnectedSpace_iff_connected_subsets.1 inferInstance) x.val.1 U (hUo.mem_nhds hxU)
    obtain ⟨U₁, hU₁sub, hU₁o, hxU₁⟩ := mem_nhds_iff.1 hU₀nhds
    let G : Set (RigidAttachment K d) :=
      {y | y.val.1 ∈ U₀ ∧ ∀ n < N, (y.val.2 (stemEdge n) : ℝ) < δ}
    let Gopen : Set (RigidAttachment K d) :=
      {y | y.val.1 ∈ U₁ ∧ ∀ n < N, (y.val.2 (stemEdge n) : ℝ) < δ}
    have hGopen_o : IsOpen Gopen := by
      have h1 : IsOpen {y : RigidAttachment K d | y.val.1 ∈ U₁} :=
        hU₁o.preimage (continuous_fst.comp continuous_subtypeVal)
      have h2 : IsOpen {y : RigidAttachment K d | ∀ n < N, (y.val.2 (stemEdge n) : ℝ) < δ} := by
        have heq : {y : RigidAttachment K d | ∀ n < N, (y.val.2 (stemEdge n) : ℝ) < δ} =
            ⋂ n : Fin N, {y : RigidAttachment K d | (y.val.2 (stemEdge n.val) : ℝ) < δ} := by
          ext y
          simp only [mem_ofPred_eq, mem_iInter]
          exact ⟨fun h n ↦ h n.val n.isLt, fun h n hn ↦ h ⟨n, hn⟩⟩
        rw [heq]
        exact isOpen_iInter_of_finite fun n ↦
          isOpen_lt (continuous_subtypeVal.comp
            ((continuous_apply (stemEdge n.val)).comp (continuous_snd.comp continuous_subtypeVal)))
            continuous_const
      exact h1.inter h2
    have hGnhds : G ∈ 𝓝 x :=
      mem_nhds_iff.2 ⟨Gopen, fun y ⟨h1, h2⟩ ↦ ⟨hU₁sub h1, h2⟩, hGopen_o,
        ⟨hxU₁, fun n _ ↦ by rw [hx0]; simpa only [Pi.zero_apply, Icc.coe_zero] using hδpos⟩⟩
    have hGW : G ⊆ W := fun y ⟨hy1, hy2⟩ ↦ by
      apply hW'sub
      rw [← hOpre]
      exact hUVO ⟨hU₀U hy1, hFV (hthresh y hy2)⟩
    have hGconn : IsPreconnected G := by
      let B : Set (RigidAttachment K d) := baseIncl '' U₀
      have hBconn : IsPreconnected B :=
        hU₀conn.image baseIncl ((continuous_id.prodMk continuous_const).subtype_mk _).continuousOn
      have hBG : B ⊆ G := by
        rintro _ ⟨k, hk, rfl⟩
        exact ⟨hk, fun _ _ ↦ by simpa only [baseIncl, Pi.zero_apply, Icc.coe_zero] using hδpos⟩
      refine isPreconnected_of_paths_to_set hBconn hBG fun y ⟨hy1, hy2⟩ ↦ ?_
      let γ : Path y (baseIncl y.val.1) :=
        { toFun := fun t ↦ attachGeodesic ((1 - (t : ℝ)) * subTotalLen y.val.2) y
          continuous_toFun := continuous_attachGeodesic.comp
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
              continuous_const)
          source' := by simp only [Icc.coe_zero, sub_zero, one_mul, attachGeodesic_totalLen]
          target' := by simp only [Icc.coe_one, sub_self, zero_mul, attachGeodesic_zero] }
      refine ⟨baseIncl y.val.1, ⟨y.val.1, hy1, rfl⟩, γ, ?_⟩
      rintro _ ⟨t, rfl⟩
      refine ⟨hy1, fun n hn ↦ ?_⟩
      exact lt_of_le_of_lt (subGeodesic_le _ y.val.2 (stemEdge n)) (hy2 n hn)
    exact ⟨G, hGnhds, hGconn, hGW⟩
  · obtain ⟨n, hx1, hsub⟩ := x.property.resolve_left hxne
    have hstem_pos : 0 < (x.val.2 (stemEdge n) : ℝ) := (isSubtreePoint_ne_zero_iff hsub).1 hxne
    let O_A : Set (RigidAttachment K d) := {y | 0 < (y.val.2 (stemEdge n) : ℝ)}
    let O_D : Set RigidDendrite := {z | 0 < (z.val (stemEdge n) : ℝ)}
    have hOAo : IsOpen O_A :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp
        ((continuous_apply (stemEdge n)).comp (continuous_snd.comp continuous_subtypeVal)))
    have hODo : IsOpen O_D :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp
        ((continuous_apply (stemEdge n)).comp continuous_subtypeVal))
    let e : O_A ≃ₜ O_D :=
      { toFun := fun y ↦
          ⟨⟨unshift n y.val.val.2, by
            have hypos : 0 < (y.val.val.2 (stemEdge n) : ℝ) := y.property
            have hyne : y.val.val.2 ≠ 0 := fun h ↦ by rw [h] at hypos; simp only [Pi.zero_apply,
                Icc.coe_zero, lt_self_iff_false] at hypos
            obtain ⟨m, _, hmsub⟩ := y.val.property.resolve_left hyne
            have hmn : m = n := stemEdge_eq_of_ancestors
              (isSubtreePoint_stemEdge_mem_ancestors hmsub hypos) (mem_ancestors_self _)
            subst hmn
            exact isSubtreePoint_isDendritePoint_unshift hmsub⟩,
            by
              have hypos : 0 < (y.val.val.2 (stemEdge n) : ℝ) := y.property
              change 0 < (unshift n y.val.val.2 (stemEdge n) : ℝ)
              rwa [unshift, Function.update_of_ne (stemEdge_ne_zero n)]⟩
        invFun := fun z ↦
          ⟨⟨(d n, Function.update z.val.val 0 0), by
            have hzpos : 0 < (z.val.val (stemEdge n) : ℝ) := z.property
            right
            refine ⟨n, rfl, Or.inr ⟨by simp only [update_self], ?_, ?_⟩⟩
            · dsimp only
              rwa [Function.update_of_ne (stemEdge_ne_zero n)]
            · have hz0 : (z.val.val 0 : ℝ) = dyadic n := by
                have := z.val.property.2.1 (stemEdge n) (stemEdge_ne_zero n) hzpos
                simpa only [parent_stemEdge, attach_stemEdge] using this
              have heq : unshift n (Function.update z.val.val 0 0) = z.val.val := by
                funext k
                by_cases hk : k = 0
                · subst hk; exact Subtype.ext (by simpa [unshift, dyadicI] using hz0.symm)
                · simp only [unshift, Function.update_of_ne hk]
              rw [heq]
              exact z.val.property⟩,
            by
              have hzpos : 0 < (z.val.val (stemEdge n) : ℝ) := z.property
              change 0 < (Function.update z.val.val 0 0 (stemEdge n) : ℝ)
              rwa [Function.update_of_ne (stemEdge_ne_zero n)]⟩
        left_inv := fun y ↦ by
          apply Subtype.ext; apply Subtype.ext
          have hypos : 0 < (y.val.val.2 (stemEdge n) : ℝ) := y.property
          have hyne : y.val.val.2 ≠ 0 := fun h ↦ by rw [h] at hypos; simp only [Pi.zero_apply,
              Icc.coe_zero, lt_self_iff_false] at hypos
          obtain ⟨m, hm1, hmsub⟩ := y.val.property.resolve_left hyne
          have hmn : m = n := stemEdge_eq_of_ancestors
            (isSubtreePoint_stemEdge_mem_ancestors hmsub hypos) (mem_ancestors_self _)
          subst hmn
          refine Prod.ext hm1.symm (funext fun k ↦ ?_)
          by_cases hk : k = 0
          · subst hk; simp only [update_self, isSubtreePoint_coord_zero hmsub]
          · simp only [unshift, Function.update_of_ne hk]
        right_inv := fun z ↦ by
          apply Subtype.ext; apply Subtype.ext
          have hzpos : 0 < (z.val.val (stemEdge n) : ℝ) := z.property
          have hz0 : (z.val.val 0 : ℝ) = dyadic n := by
            have := z.val.property.2.1 (stemEdge n) (stemEdge_ne_zero n) hzpos
            simpa only [parent_stemEdge, attach_stemEdge] using this
          funext k
          by_cases hk : k = 0
          · subst hk; exact Subtype.ext (by simpa [unshift, dyadicI] using hz0.symm)
          · simp only [unshift, Function.update_of_ne hk]
        continuous_toFun := by
          refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
          exact (continuous_unshift n).comp
            (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
        continuous_invFun := by
          have hupd : Continuous (fun z : O_D ↦ Function.update z.val.val 0 (0 : I)) := by
            refine continuous_pi fun k ↦ ?_
            by_cases hk : k = 0
            · subst hk; simpa only [
                update_self] using (continuous_const : Continuous fun _ : O_D ↦ (0 : I))
            · have heq : (fun z : O_D ↦ Function.update z.val.val 0 (0 : I) k) =
                  (fun f : ℕ → I ↦ f k) ∘ (Subtype.val ∘ Subtype.val) := by
                funext z; simp only [Function.update_of_ne hk, comp_apply]
              rw [heq]
              exact (continuous_apply k).comp (continuous_subtypeVal.comp continuous_subtypeVal)
          exact ((continuous_const.prodMk hupd).subtype_mk _).subtype_mk _ }
    have _ : LocallyConnectedSpace RigidDendrite := RigidDendrite.locallyConnectedSpace
    have _ : LocallyConnectedSpace O_D := hODo.locallyConnectedSpace
    have _ : LocallyConnectedSpace O_A :=
      (Homeomorph.locallyConnectedSpace_iff e).2 inferInstance
    let xO : O_A := ⟨x, hstem_pos⟩
    have hWpre : Subtype.val ⁻¹' W ∈ 𝓝 xO :=
      continuous_subtypeVal.continuousAt.preimage_mem_nhds hW
    obtain ⟨V', hV'nhds, hV'conn, hV'sub⟩ :=
      (locallyConnectedSpace_iff_connected_subsets.1 inferInstance) xO _ hWpre
    refine ⟨Subtype.val '' V', hOAo.isOpenMap_subtypeVal.image_mem_nhds hV'nhds,
      hV'conn.image Subtype.val continuous_subtypeVal.continuousOn, image_subset_iff.2 hV'sub⟩

/-! ### Fixed-point property for compact FPP bases -/

/-- Retracting a space with the fixed-point property yields the fixed-point property. -/
private theorem fixedPointProperty_of_retract {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [FixedPointProperty X] (i : C(Y, X)) (r : C(X, Y))
    (hri : ∀ y, r (i y) = y) : FixedPointProperty Y := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := FixedPointProperty.out (fun x ↦ i (f (r x)))
    (i.continuous.comp (hf.comp r.continuous))
  refine ⟨r x, ?_⟩
  have h1 := congrArg r hx
  rwa [hri] at h1

/-- Each zero-shifted rigid dendrite subtree `{z : ℕ → I // IsSubtreePoint n z}` has the
fixed-point property (as a continuous retract of `RigidDendrite`). -/
private theorem fixedPointProperty_subtree (n : ℕ) :
    FixedPointProperty {z : ℕ → I // IsSubtreePoint n z} := by
  classical
  have _ : FixedPointProperty RigidDendrite := RigidDendrite.fixedPointProperty
  let T := {z : ℕ → I // IsSubtreePoint n z}
  let i : C(T, RigidDendrite) :=
    ⟨fun z ↦ ⟨unshift n z.val, isSubtreePoint_isDendritePoint_unshift z.property⟩,
      ((continuous_unshift n).comp continuous_subtypeVal).subtype_mk _⟩
  let A : Set RigidDendrite := {y | (y.val (stemEdge n) : ℝ) = 0}
  let B : Set RigidDendrite := {y | 0 < (y.val (stemEdge n) : ℝ) ∨ y.val = unshift n 0}
  have hAc : IsClosed A :=
    isClosed_eq (continuous_subtypeVal.comp ((continuous_apply (stemEdge n)).comp
      continuous_subtypeVal)) continuous_const
  have hBc : IsClosed B := by
    have heq : B = (fun y : RigidDendrite ↦ Function.update y.val 0 0) ⁻¹'
        {z : ℕ → I | IsSubtreePoint n z} ∩ {y : RigidDendrite | y.val 0 = dyadicI n} := by
      ext y
      simp only [B, mem_ofPred_eq, mem_inter_iff, mem_preimage]
      constructor
      · rintro (hpos | heq0)
        · have hy0 : y.val 0 = dyadicI n := by
            apply Subtype.ext
            have := y.property.2.1 (stemEdge n) (stemEdge_ne_zero n) hpos
            simpa only [dyadicI, parent_stemEdge, attach_stemEdge] using this
          refine ⟨Or.inr ⟨by simp, by simpa [Function.update_of_ne (stemEdge_ne_zero n)] using hpos,
            ?_⟩, hy0⟩
          have hrest : unshift n (Function.update y.val 0 0) = y.val := by
            funext k
            by_cases hk : k = 0
            · subst hk; simp only [unshift, update_self, hy0]
            · simp only [unshift, Function.update_of_ne hk]
          rw [hrest]
          exact y.property
        · refine ⟨?_, ?_⟩
          · have hupd : Function.update y.val 0 0 = 0 := by
              funext k
              by_cases hk : k = 0
              · subst hk; simp only [update_self, Pi.zero_apply]
              · simp only [heq0, unshift, Function.update_of_ne hk, Pi.zero_apply]
            rw [hupd]; exact Or.inl rfl
          · simp only [heq0, unshift, update_self]
      · rintro ⟨hsub, hy0⟩
        rcases hsub with h0 | ⟨_, hpos, _⟩
        · right
          funext k
          by_cases hk : k = 0
          · subst hk; simpa only [unshift, update_self] using hy0
          · have hk0 := congrFun h0 k
            simp only [Function.update_of_ne hk, Pi.zero_apply] at hk0
            simp only [hk0, unshift, Function.update_of_ne hk, Pi.zero_apply]
        · left
          simpa only [coe_pos, Function.update_of_ne (stemEdge_ne_zero n)] using hpos
    rw [heq]
    have hupd_cont : Continuous (fun y : RigidDendrite ↦ Function.update y.val 0 (0 : I)) := by
      refine continuous_pi fun k ↦ ?_
      by_cases hk : k = 0
      · subst hk; simpa only [
          update_self] using (continuous_const : Continuous fun _ : RigidDendrite ↦ (0 : I))
      · have heq : (fun y : RigidDendrite ↦ Function.update y.val 0 (0 : I) k) =
            (fun f : ℕ → I ↦ f k) ∘ Subtype.val := by
          funext y; simp only [Function.update_of_ne hk, comp_apply]
        rw [heq]
        exact (continuous_apply k).comp continuous_subtypeVal
    exact ((isClosed_isSubtreePoint n).preimage hupd_cont).inter
      (isClosed_eq ((continuous_apply 0).comp continuous_subtypeVal) continuous_const)
  let rfun : RigidDendrite → ℕ → I := fun y ↦
    if (y.val (stemEdge n) : ℝ) = 0 then 0 else Function.update y.val 0 0
  have hr_mem : ∀ y : RigidDendrite, IsSubtreePoint n (rfun y) := fun y ↦ by
    dsimp only [rfun]
    by_cases h0 : (y.val (stemEdge n) : ℝ) = 0
    · rw [ite_eq_left h0]; exact Or.inl rfl
    · rw [ite_eq_right h0]
      have hpos : 0 < (y.val (stemEdge n) : ℝ) :=
        lt_of_le_of_ne (y.val (stemEdge n)).property.1 (Ne.symm h0)
      have hy0 : y.val 0 = dyadicI n := by
        apply Subtype.ext
        have := y.property.2.1 (stemEdge n) (stemEdge_ne_zero n) hpos
        simpa only [dyadicI, parent_stemEdge, attach_stemEdge] using this
      refine Or.inr ⟨by simp, by simpa [Function.update_of_ne (stemEdge_ne_zero n)] using hpos, ?_⟩
      have hrest : unshift n (Function.update y.val 0 0) = y.val := by
        funext k
        by_cases hk : k = 0
        · subst hk; simp only [unshift, update_self, hy0]
        · simp only [unshift, Function.update_of_ne hk]
      rw [hrest]
      exact y.property
  have hr_cont : Continuous rfun := by
    have hcov : A ∪ B = univ := eq_univ_of_forall fun y ↦ by
      by_cases h0 : (y.val (stemEdge n) : ℝ) = 0
      · exact Or.inl h0
      · exact Or.inr (Or.inl (lt_of_le_of_ne (y.val (stemEdge n)).property.1 (Ne.symm h0)))
    have hcontA : ContinuousOn rfun A := by
      have heq : EqOn rfun (fun _ ↦ 0) A := fun y hy ↦ by
        have h0 : (y.val (stemEdge n) : ℝ) = 0 := hy
        dsimp only [rfun]; rw [ite_eq_left h0]
      exact continuousOn_const.congr heq
    have hcontB : ContinuousOn rfun B := by
      have heq : EqOn rfun (fun y ↦ Function.update y.val 0 0) B := fun y hy ↦ by
        rcases hy with hpos | heq0
        · dsimp only [rfun]; rw [ite_eq_right (ne_of_gt hpos)]
        · have h0 : (y.val (stemEdge n) : ℝ) = 0 := by
            simp only [heq0, unshift, Function.update_of_ne (stemEdge_ne_zero n), Pi.zero_apply,
                Icc.coe_zero]
          dsimp only [rfun]; rw [ite_eq_left h0]
          funext k
          by_cases hk : k = 0
          · subst hk; simp only [Pi.zero_apply, update_self]
          · simp only [Pi.zero_apply, heq0, unshift, Function.update_of_ne hk]
      have hupd_cont : Continuous (fun y : RigidDendrite ↦ Function.update y.val 0 (0 : I)) := by
        refine continuous_pi fun k ↦ ?_
        by_cases hk : k = 0
        · subst hk; simpa only [
            update_self] using (continuous_const : Continuous fun _ : RigidDendrite ↦ (0 : I))
        · have heq' : (fun y : RigidDendrite ↦ Function.update y.val 0 (0 : I) k) =
              (fun f : ℕ → I ↦ f k) ∘ Subtype.val := by
            funext y; simp only [Function.update_of_ne hk, comp_apply]
          rw [heq']
          exact (continuous_apply k).comp continuous_subtypeVal
      exact hupd_cont.continuousOn.congr heq
    rw [← continuousOn_univ, ← hcov]
    exact hcontA.union_of_isClosed hcontB hAc hBc
  let r : C(RigidDendrite, T) := ⟨fun y ↦ ⟨rfun y, hr_mem y⟩, hr_cont.subtype_mk hr_mem⟩
  refine fixedPointProperty_of_retract i r fun z ↦ ?_
  apply Subtype.ext
  change (if (unshift n z.val (stemEdge n) : ℝ) = 0 then 0
    else Function.update (unshift n z.val) 0 0) = z.val
  by_cases h0 : (unshift n z.val (stemEdge n) : ℝ) = 0
  · rw [ite_eq_left h0]
    have hz0 : (z.val (stemEdge n) : ℝ) = 0 := by
      simpa only [Icc.coe_eq_zero, unshift, Function.update_of_ne (stemEdge_ne_zero n)] using h0
    by_contra hne
    have hpos := (isSubtreePoint_ne_zero_iff z.property).1 (Ne.symm hne)
    linarith
  · rw [ite_eq_right h0]
    funext k
    by_cases hk : k = 0
    · subst hk; simp only [update_self, isSubtreePoint_coord_zero z.property]
    · simp only [unshift, Function.update_of_ne hk]

/-- Closed one-point wedge lemma for the fixed-point property: if `Y = A ∪ B` for two closed
subspaces `A` and `B` meeting at a single point `p`, and both `A` and `B` have the fixed-point
property, then `Y` has the fixed-point property. -/
private theorem fixedPointProperty_of_closed_wedge {Y : Type*} [TopologicalSpace Y]
    {A B : Set Y} (hAc : IsClosed A) (hBc : IsClosed B) (hAB : A ∪ B = univ)
    {p : Y} (hinter : A ∩ B = {p}) [FixedPointProperty A] [FixedPointProperty B] :
    FixedPointProperty Y := by
  classical
  have hpA : p ∈ A := (hinter.symm ▸ mem_singleton p).1
  have hpB : p ∈ B := (hinter.symm ▸ mem_singleton p).2
  let rAfun : Y → Y := fun y ↦ if y ∈ A then y else p
  have hrA_mem : ∀ y, rAfun y ∈ A := fun y ↦ by
    dsimp only [rAfun]
    split_ifs with h
    · exact h
    · exact hpA
  have hrA_cont : Continuous rAfun := by
    have h1 : ContinuousOn rAfun A :=
      continuousOn_id.congr fun y hy ↦ by simp only [hy, ↓reduceIte, id_eq, rAfun]
    have h2 : ContinuousOn rAfun B :=
      (continuousOn_const (c := p)).congr fun y hy ↦ by
        by_cases hyA : y ∈ A
        · have : y = p := mem_singleton_iff.1 (hinter ▸ ⟨hyA, hy⟩)
          simp only [this, ite_self, rAfun]
        · simp only [hyA, ↓reduceIte, rAfun]
    rw [← continuousOn_univ, ← hAB]
    exact h1.union_of_isClosed h2 hAc hBc
  let rBfun : Y → Y := fun y ↦ if y ∈ B then y else p
  have hrB_mem : ∀ y, rBfun y ∈ B := fun y ↦ by
    dsimp only [rBfun]
    split_ifs with h
    · exact h
    · exact hpB
  have hrB_cont : Continuous rBfun := by
    have h1 : ContinuousOn rBfun B :=
      continuousOn_id.congr fun y hy ↦ by simp only [hy, ↓reduceIte, id_eq, rBfun]
    have h2 : ContinuousOn rBfun A :=
      (continuousOn_const (c := p)).congr fun y hy ↦ by
        by_cases hyB : y ∈ B
        · have : y = p := mem_singleton_iff.1 (hinter ▸ ⟨hy, hyB⟩)
          simp only [this, ite_self, rBfun]
        · simp only [hyB, ↓reduceIte, rBfun]
    rw [← continuousOn_univ, ← hAB, union_comm]
    exact h1.union_of_isClosed h2 hBc hAc
  refine ⟨fun f hf ↦ ?_⟩
  rcases (hAB ▸ mem_univ (f p) : f p ∈ A ∪ B) with hfpA | hfpB
  · let gA : A → A := fun a ↦ ⟨rAfun (f a.val), hrA_mem _⟩
    have hgA : Continuous gA := (hrA_cont.comp (hf.comp continuous_subtypeVal)).subtype_mk _
    obtain ⟨a, ha⟩ := FixedPointProperty.out gA hgA
    have hval : rAfun (f a.val) = a.val := congrArg Subtype.val ha
    by_cases hfaA : f a.val ∈ A
    · refine ⟨a.val, ?_⟩
      simpa [rAfun, hfaA] using hval
    · have hap : a.val = p := by simpa [rAfun, hfaA] using hval.symm
      rw [hap] at hfaA
      exact (hfaA hfpA).elim
  · let gB : B → B := fun b ↦ ⟨rBfun (f b.val), hrB_mem _⟩
    have hgB : Continuous gB := (hrB_cont.comp (hf.comp continuous_subtypeVal)).subtype_mk _
    obtain ⟨b, hb⟩ := FixedPointProperty.out gB hgB
    have hval : rBfun (f b.val) = b.val := congrArg Subtype.val hb
    by_cases hfbB : f b.val ∈ B
    · refine ⟨b.val, ?_⟩
      simpa [rBfun, hfbB] using hval
    · have hbp : b.val = p := by simpa [rBfun, hfbB] using hval.symm
      rw [hbp] at hfbB
      exact (hfbB hfpB).elim

/-- The `N`-th finite truncation of `RigidAttachment K d`, keeping only the first `N` trees. -/
private def TruncSet (d : ℕ → K) (N : ℕ) : Set (RigidAttachment K d) :=
  {x | x.val.2 = 0 ∨ ∃ n < N, x.val.1 = d n ∧ IsSubtreePoint n x.val.2}

private theorem truncSet_fixedPointProperty [T2Space K] [FixedPointProperty K] (N : ℕ) :
    FixedPointProperty (TruncSet d N) := by
  induction N with
  | zero =>
    let e : K ≃ₜ TruncSet d 0 :=
      { toFun := fun k ↦ ⟨baseIncl k, Or.inl rfl⟩
        invFun := fun x ↦ x.val.val.1
        left_inv := fun _ ↦ rfl
        right_inv := fun x ↦ by
          apply Subtype.ext; apply Subtype.ext
          rcases x.property with h0 | ⟨n, hn, _⟩
          · exact Prod.ext rfl h0.symm
          · omega
        continuous_toFun := ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _
        continuous_invFun :=
          continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal) }
    exact (Homeomorph.fixedPointProperty_iff e).1 inferInstance
  | succ N ih =>
    let A : Set (TruncSet d (N + 1)) := {x | x.val ∈ TruncSet d N}
    let B : Set (TruncSet d (N + 1)) := {x | x.val.val.1 = d N ∧ IsSubtreePoint N x.val.val.2}
    have hAc : IsClosed A := by
      have heq : A = {x : TruncSet d (N + 1) | (x.val.val.2 (stemEdge N) : ℝ) = 0} := by
        ext x
        simp only [A, TruncSet, mem_ofPred_eq]
        constructor
        · rintro (h0 | ⟨n, hn, _, hsub⟩)
          · change (x.val.val.2 (stemEdge N) : ℝ) = 0
            rw [h0]; rfl
          · change (x.val.val.2 (stemEdge N) : ℝ) = 0
            by_contra hne
            have hpos : 0 < (x.val.val.2 (stemEdge N) : ℝ) :=
              lt_of_le_of_ne (x.val.val.2 (stemEdge N)).property.1 (Ne.symm hne)
            have hanc := isSubtreePoint_stemEdge_mem_ancestors hsub hpos
            have : n = N := stemEdge_eq_of_ancestors hanc (mem_ancestors_self _)
            omega
        · intro h0
          change (x.val.val.2 (stemEdge N) : ℝ) = 0 at h0
          rcases x.property with hzero | ⟨n, hn, h1, hsub⟩
          · exact Or.inl hzero
          · by_cases hnN : n = N
            · subst hnN
              left
              by_contra hne
              have := (isSubtreePoint_ne_zero_iff hsub).1 hne
              linarith
            · exact Or.inr ⟨n, by omega, h1, hsub⟩
      rw [heq]
      exact isClosed_eq (continuous_subtypeVal.comp ((continuous_apply (stemEdge N)).comp
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))) continuous_const
    have hBc : IsClosed B :=
      (isClosed_eq (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
        continuous_const).inter
        ((isClosed_isSubtreePoint N).preimage
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    have hAB : A ∪ B = univ := eq_univ_of_forall fun x ↦ by
      rcases x.property with h0 | ⟨n, hn, h1, hsub⟩
      · exact Or.inl (Or.inl h0)
      · by_cases hnN : n = N
        · subst hnN; exact Or.inr ⟨h1, hsub⟩
        · exact Or.inl (Or.inr ⟨n, by omega, h1, hsub⟩)
    let p : TruncSet d (N + 1) := ⟨baseIncl (d N), Or.inl rfl⟩
    have hinter : A ∩ B = {p} := by
      ext x
      simp only [A, B, mem_inter_iff, mem_ofPred_eq, mem_singleton_iff]
      constructor
      · rintro ⟨hxA, hx1, hxsub⟩
        apply Subtype.ext; apply Subtype.ext
        refine Prod.ext hx1 ?_
        rcases hxA with h0 | ⟨n, hn, _, hsub'⟩
        · exact h0
        · by_contra hne
          have hnn := isSubtreePoint_unique_index hxsub hsub' hne
          omega
      · rintro rfl
        exact ⟨Or.inl rfl, rfl, Or.inl rfl⟩
    have hsub_tr : ∀ x : TruncSet d N, x.val ∈ TruncSet d (N + 1) := fun x ↦ by
      rcases x.property with h0 | ⟨n, hn, h1, hsub⟩
      · exact Or.inl h0
      · exact Or.inr ⟨n, Nat.lt_succ_of_lt hn, h1, hsub⟩
    let eA : TruncSet d N ≃ₜ A :=
      { toFun := fun x ↦ ⟨⟨x.val, hsub_tr x⟩, x.property⟩
        invFun := fun x ↦ ⟨x.val.val, x.property⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun :=
          (continuous_subtypeVal.subtype_mk hsub_tr).subtype_mk (fun x ↦ x.property)
        continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _ }
    let eB : {z : ℕ → I // IsSubtreePoint N z} ≃ₜ B :=
      { toFun := fun z ↦ ⟨⟨⟨(d N, z.val), Or.inr ⟨N, rfl, z.property⟩⟩,
          Or.inr ⟨N, Nat.lt_succ_self N, rfl, z.property⟩⟩, ⟨rfl, z.property⟩⟩
        invFun := fun x ↦ ⟨x.val.val.val.2, x.property.2⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun x ↦ by
          apply Subtype.ext; apply Subtype.ext; apply Subtype.ext
          exact Prod.ext x.property.1.symm rfl
        continuous_toFun :=
          (((continuous_const.prodMk continuous_subtypeVal).subtype_mk _).subtype_mk _).subtype_mk _
        continuous_invFun :=
          (continuous_snd.comp (continuous_subtypeVal.comp
            (continuous_subtypeVal.comp continuous_subtypeVal))).subtype_mk _ }
    have _ : FixedPointProperty A := (Homeomorph.fixedPointProperty_iff eA).1 ih
    have _ : FixedPointProperty B :=
      (Homeomorph.fixedPointProperty_iff eB).1 (fixedPointProperty_subtree N)
    exact fixedPointProperty_of_closed_wedge hAc hBc hAB hinter

/-- Coordinate-projection retraction of `RigidAttachment K d` onto `TruncSet d N`. -/
private def truncRetract (N : ℕ) (x : RigidAttachment K d) : TruncSet d N := by
  classical
  let keep : ℕ → Prop := fun m ↦ ∃ n < N, stemEdge n ∈ ancestors m
  let z' : ℕ → I := fun m ↦ if keep m then x.val.2 m else 0
  have hmem : z' = 0 ∨ ∃ n < N, x.val.1 = d n ∧ IsSubtreePoint n z' := by
    rcases x.property with h0 | ⟨n, h1, hsub⟩
    · left; funext m; simp only [h0, Pi.zero_apply, ite_self, z']
    · by_cases hnN : n < N
      · right
        have heq : z' = x.val.2 := by
          funext m
          by_cases hkm : keep m
          · simp only [hkm, ↓reduceIte, z']
          · simp only [z', ite_eq_right hkm]
            symm; apply Subtype.ext
            by_contra hne
            have hpos : 0 < (x.val.2 m : ℝ) := lt_of_le_of_ne (x.val.2 m).property.1 (Ne.symm hne)
            exact hkm ⟨n, hnN, isSubtreePoint_stemEdge_mem_ancestors hsub hpos⟩
        exact ⟨n, hnN, h1, heq.symm ▸ hsub⟩
      · left
        funext m
        by_cases hkm : keep m
        · rcases hkm with ⟨n', hn'N, hanc'⟩
          simp only [z', ite_eq_left (show keep m from ⟨n', hn'N, hanc'⟩)]
          apply Subtype.ext
          by_contra hne
          have hpos : 0 < (x.val.2 m : ℝ) := lt_of_le_of_ne (x.val.2 m).property.1 (Ne.symm hne)
          have hanc := isSubtreePoint_stemEdge_mem_ancestors hsub hpos
          have : n = n' := stemEdge_eq_of_ancestors hanc hanc'
          omega
        · simp only [hkm, ↓reduceIte, Pi.zero_apply, z']
  refine ⟨⟨(x.val.1, z'), hmem.imp id (fun ⟨n, _, h1, hsub⟩ ↦ ⟨n, h1, hsub⟩)⟩, hmem⟩

private theorem continuous_truncRetract (N : ℕ) : Continuous (truncRetract (d := d) N) := by
  classical
  refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
  refine (continuous_fst.comp continuous_subtypeVal).prodMk (continuous_pi fun m ↦ ?_)
  by_cases h : ∃ n < N, stemEdge n ∈ ancestors m
  · have heq : (fun x : RigidAttachment K d ↦ (truncRetract N x).val.val.2 m) =
        (fun f : ℕ → I ↦ f m) ∘ (Prod.snd ∘ Subtype.val) := by
      funext x; simp only [truncRetract, h, ↓reduceIte, comp_apply]
    exact heq ▸ (continuous_apply m).comp (continuous_snd.comp continuous_subtypeVal)
  · have heq : (fun x : RigidAttachment K d ↦ (truncRetract N x).val.val.2 m) =
        fun _ ↦ (0 : I) := by
      funext x; simp only [truncRetract, h, ↓reduceIte]
    exact heq ▸ continuous_const

omit [TopologicalSpace K] in
private theorem truncRetract_fst (N : ℕ) (x : RigidAttachment K d) :
    (truncRetract N x).val.val.1 = x.val.1 := rfl

omit [TopologicalSpace K] in
private theorem truncRetract_snd_eq {N m : ℕ} (hm : m < N) (x : RigidAttachment K d) :
    (truncRetract N x).val.val.2 m = x.val.2 m := by
  classical
  change (if ∃ n < N, stemEdge n ∈ ancestors m then x.val.2 m else 0) = x.val.2 m
  by_cases h : ∃ n < N, stemEdge n ∈ ancestors m
  · rw [ite_eq_left h]
  · rw [ite_eq_right h]
    symm; apply Subtype.ext
    by_contra hne
    have hpos : 0 < (x.val.2 m : ℝ) := lt_of_le_of_ne (x.val.2 m).property.1 (Ne.symm hne)
    rcases x.property with h0 | ⟨n, _, hsub⟩
    · rw [h0] at hpos; simp only [Pi.zero_apply, Icc.coe_zero, lt_self_iff_false] at hpos
    · have hanc := isSubtreePoint_stemEdge_mem_ancestors hsub hpos
      have hlt1 := lt_stemEdge n
      have hle2 := le_of_mem_ancestors hanc
      exact h ⟨n, by omega, hanc⟩

/-- `RigidAttachment K d` has the fixed-point property whenever `K` is compact metrizable and has
the fixed-point property. -/
theorem fixedPointProperty [T2Space K] [CompactSpace K] [MetrizableSpace K]
    [FixedPointProperty K] : FixedPointProperty (RigidAttachment K d) := by
  have _ : CompactSpace (RigidAttachment K d) := compactSpace
  have _ : MetrizableSpace (RigidAttachment K d) := metrizableSpace
  let _ := metrizableSpaceMetric (RigidAttachment K d)
  refine ⟨fun f hf ↦ ?_⟩
  have hex : ∀ N : ℕ, ∃ x : RigidAttachment K d, (truncRetract N (f x)).val = x := fun N ↦ by
    have _ : FixedPointProperty (TruncSet d N) := truncSet_fixedPointProperty N
    let g : TruncSet d N → TruncSet d N := fun y ↦ truncRetract N (f y.val)
    have hg : Continuous g := (continuous_truncRetract N).comp (hf.comp continuous_subtypeVal)
    obtain ⟨y, hy⟩ := FixedPointProperty.out g hg
    exact ⟨y.val, congrArg Subtype.val hy⟩
  choose seq hseq using hex
  obtain ⟨x₀, -, φ, hφ_mono, hφ_lim⟩ :=
    isCompact_univ.tendsto_subseq (fun N ↦ mem_univ (seq N))
  refine ⟨x₀, Subtype.ext (Prod.ext ?_ (funext fun m ↦ ?_))⟩
  · have h1 : Tendsto (fun k ↦ (f (seq (φ k))).val.1) atTop (𝓝 (f x₀).val.1) :=
      ((continuous_fst.comp continuous_subtypeVal).comp hf).continuousAt.tendsto.comp hφ_lim
    have h2 : Tendsto (fun k ↦ (seq (φ k)).val.1) atTop (𝓝 x₀.val.1) :=
      (continuous_fst.comp continuous_subtypeVal).continuousAt.tendsto.comp hφ_lim
    have heq : (fun k ↦ (f (seq (φ k))).val.1) = (fun k ↦ (seq (φ k)).val.1) := by
      funext k
      have := congrArg (fun y : RigidAttachment K d ↦ y.val.1) (hseq (φ k))
      simpa only [truncRetract_fst] using this
    rw [heq] at h1
    exact tendsto_nhds_unique h1 h2
  · have h1 : Tendsto (fun k ↦ (f (seq (φ k))).val.2 m) atTop (𝓝 ((f x₀).val.2 m)) :=
      (((continuous_apply m).comp (continuous_snd.comp continuous_subtypeVal)).comp
        hf).continuousAt.tendsto.comp hφ_lim
    have h2 : Tendsto (fun k ↦ (seq (φ k)).val.2 m) atTop (𝓝 (x₀.val.2 m)) :=
      ((continuous_apply m).comp
        (continuous_snd.comp continuous_subtypeVal)).continuousAt.tendsto.comp hφ_lim
    have hev : ∀ᶠ k in atTop, (f (seq (φ k))).val.2 m = (seq (φ k)).val.2 m := by
      refine Filter.eventually_atTop.2 ⟨m + 1, fun k hk ↦ ?_⟩
      have hmk : m < φ k := lt_of_lt_of_le (Nat.lt_succ_self m) (hk.trans (hφ_mono.id_le k))
      have htr := truncRetract_snd_eq hmk (f (seq (φ k)))
      have hfx := congrArg (fun y : RigidAttachment K d ↦ y.val.2 m) (hseq (φ k))
      exact htr.symm.trans hfx
    exact tendsto_nhds_unique h1 (h2.congr' (hev.mono fun _ h ↦ h.symm))

/-! ### Finite covering dimension for compact finite-dimensional bases -/

/-- Normal-space finite shrinking lemma for open covers. -/
private theorem normal_finite_shrinking {X : Type*} [TopologicalSpace X] [NormalSpace X] {m : ℕ}
    (U : Fin m → Set X) (hUo : ∀ i, IsOpen (U i)) (hUcov : (⋃ i, U i) = univ) :
    ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, closure (W i) ⊆ U i) ∧
      (⋃ i, W i) = univ := by
  have hstep : ∀ k ≤ m, ∃ W : Fin m → Set X,
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i) = univ ∧
      (∀ i : Fin m, i.val < k → closure (W i) ⊆ U i) ∧
      (∀ i : Fin m, k ≤ i.val → W i = U i) := by
    intro k
    induction k with
    | zero =>
      intro _; exact ⟨U, hUo, hUcov, fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ _ ↦ rfl⟩
    | succ k ih =>
      intro hkm
      have hklt : k < m := Nat.lt_of_succ_le hkm
      obtain ⟨W, hWo, hWcov, hWlt, hWge⟩ := ih (Nat.le_of_succ_le hkm)
      let i₀ : Fin m := ⟨k, hklt⟩
      let F : Set X := (⋃ (j : Fin m) (_ : j ≠ i₀), W j)ᶜ
      have hFc : IsClosed F :=
        (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hWo j).isClosed_compl
      have hFW : F ⊆ W i₀ := by
        intro x hxF
        obtain ⟨j, hj⟩ := mem_iUnion.1 (hWcov ▸ mem_univ x)
        by_cases hji : j = i₀
        · exact hji ▸ hj
        · exact (hxF (mem_iUnion₂.2 ⟨j, hji, hj⟩)).elim
      obtain ⟨V₀, hV₀o, hFV₀, hclV₀⟩ := normal_exists_closure_subset hFc (hWo i₀) hFW
      classical
      let W' : Fin m → Set X := fun j ↦ if j = i₀ then V₀ else W j
      refine ⟨W', fun j ↦ ?_, ?_, ?_, ?_⟩
      · by_cases hji : j = i₀ <;> simp [W', hji, hV₀o, hWo j]
      · refine eq_univ_of_forall fun x ↦ ?_
        by_cases hxF : x ∈ F
        · exact mem_iUnion.2 ⟨i₀, by simp only [↓reduceIte, hFV₀ hxF, W']⟩
        · simp only [F, mem_compl_iff, not_not] at hxF
          obtain ⟨j, hji, hj⟩ := mem_iUnion₂.1 hxF
          exact mem_iUnion.2 ⟨j, by simp [W', hji, hj]⟩
      · intro j hjlt
        by_cases hji : j = i₀
        · subst hji; simpa [W', hWge i₀ le_rfl] using hclV₀
        · have hjlt' : j.val < k := by
            have hne : j.val ≠ k := fun h ↦ hji (Fin.ext h)
            omega
          simpa [W', hji] using hWlt j hjlt'
      · intro j hjge
        have hji : j ≠ i₀ := fun h ↦ by have : j.val = k := congrArg Fin.val h; omega
        simp only [hji, ↓reduceIte, hWge j (Nat.le_of_succ_le hjge), W']
  obtain ⟨W, hWo, hWcov, hWlt, _⟩ := hstep m le_rfl
  exact ⟨W, hWo, fun i ↦ hWlt i i.isLt, hWcov⟩

/-- If `K` is compact Hausdorff with `CoveringDimLe K dimK`, then `RigidAttachment K d` has
`CoveringDimLe (RigidAttachment K d) (dimK + 2)`. -/
theorem coveringDimLe_add_two [T2Space K] [CompactSpace K] {dimK : ℕ} (hK : CoveringDimLe K dimK) :
    CoveringDimLe (RigidAttachment K d) (dimK + 2) := by
  classical
  have _ : CompactSpace (RigidAttachment K d) := compactSpace
  intro m U hUo hUcov
  have hU_amb : ∀ i : Fin m, ∃ W : Set (K × (ℕ → I)), IsOpen W ∧ Subtype.val ⁻¹' W = U i :=
    fun i ↦ isOpen_induced_iff.1 (hUo i)
  choose W hWo hWpre using hU_amb
  let UK : Fin m → Set K := fun i ↦ baseIncl (d := d) ⁻¹' U i
  have hUKo : ∀ i, IsOpen (UK i) := fun i ↦ (hUo i).preimage isClosedEmbedding_baseIncl.continuous
  have hUKcov : (⋃ i, UK i) = univ := by
    rw [← preimage_iUnion, hUcov, preimage_univ]
  obtain ⟨V₀, hV₀o, hV₀U, hV₀cov, hV₀ord⟩ := hK m UK hUKo hUKcov
  obtain ⟨V₁, hV₁o, hV₁cl, hV₁cov⟩ := normal_finite_shrinking V₀ hV₀o hV₀cov
  have htube : ∀ i : Fin m, ∃ O : Set (ℕ → I), IsOpen O ∧ (0 : ℕ → I) ∈ O ∧
      closure (V₁ i) ×ˢ O ⊆ W i := fun i ↦ by
    have hsub : closure (V₁ i) ×ˢ ({0} : Set (ℕ → I)) ⊆ W i := by
      rintro ⟨k, z⟩ ⟨hk, rfl⟩
      have hkU : baseIncl (d := d) k ∈ U i := hV₀U i (hV₁cl i hk)
      rw [← hWpre i] at hkU
      exact hkU
    obtain ⟨U', O, _, hOo, hclU', h0O, hU'O⟩ :=
      generalized_tube_lemma isClosed_closure.isCompact isCompact_singleton (hWo i) hsub
    exact ⟨O, hOo, h0O rfl, (prod_mono hclU' Subset.rfl).trans hU'O⟩
  choose O hOo h0O hOsub using htube
  let Oall : Set (ℕ → I) := ⋂ i : Fin m, O i
  have hOallo : IsOpen Oall := isOpen_iInter_of_finite hOo
  have h0Oall : (0 : ℕ → I) ∈ Oall := mem_iInter.2 h0O
  obtain ⟨F, ε, hεpos, hFOall⟩ := exists_finset_eps_nhds_zero hOallo h0Oall
  obtain ⟨N, δ, hδpos, -, hthresh⟩ := exists_stem_threshold (K := K) (d := d) F hεpos
  let H : Set (RigidAttachment K d) := {x | ∀ n < N, (x.val.2 (stemEdge n) : ℝ) < δ}
  have hHo : IsOpen H := by
    have heq : H = ⋂ n : Fin N, {x : RigidAttachment K d | (x.val.2 (stemEdge n.val) : ℝ) < δ} := by
      ext x; simp only [H, mem_ofPred_eq, mem_iInter]
      exact ⟨fun h n ↦ h n.val n.isLt, fun h n hn ↦ h ⟨n, hn⟩⟩
    rw [heq]
    exact isOpen_iInter_of_finite fun n ↦
      isOpen_lt (continuous_subtypeVal.comp
        ((continuous_apply (stemEdge n.val)).comp (continuous_snd.comp continuous_subtypeVal)))
        continuous_const
  let G : Fin m → Set (RigidAttachment K d) := fun i ↦ {x | x.val.1 ∈ V₁ i} ∩ H
  have hGo : ∀ i, IsOpen (G i) := fun i ↦
    ((hV₁o i).preimage (continuous_fst.comp continuous_subtypeVal)).inter hHo
  have hGU : ∀ i, G i ⊆ U i := fun i x ⟨hxV₁, hxH⟩ ↦ by
    rw [← hWpre i]
    exact hOsub i ⟨subset_closure hxV₁, mem_iInter.1 (hFOall (hthresh x hxH)) i⟩
  -- Closed tail region `C'` outside the open neighborhood `H`, embedded into `RigidDendrite`.
  let C' : Set (RigidAttachment K d) := {x | ∃ n < N, δ / 2 ≤ (x.val.2 (stemEdge n) : ℝ)}
  have hC'c : IsClosed C' := by
    have heq : C' =
        ⋃ n : Fin N, {x : RigidAttachment K d | δ / 2 ≤ (x.val.2 (stemEdge n.val) : ℝ)} := by
      ext x; simp only [C', mem_ofPred_eq, mem_iUnion]
      exact ⟨fun ⟨n, hn, h⟩ ↦ ⟨⟨n, hn⟩, h⟩, fun ⟨n, h⟩ ↦ ⟨n.val, n.isLt, h⟩⟩
    rw [heq]
    exact isClosed_iUnion_of_finite fun n ↦
      isClosed_le continuous_const (continuous_subtypeVal.comp
        ((continuous_apply (stemEdge n.val)).comp (continuous_snd.comp continuous_subtypeVal)))
  have _ : CompactSpace C' := isCompact_iff_compactSpace.1 hC'c.isCompact
  have hC'dim : CoveringDimLe C' 1 := by
    have hidx : ∀ x : C', ∃ n : Fin N, δ / 2 ≤ (x.val.val.2 (stemEdge n.val) : ℝ) := fun x ↦ by
      obtain ⟨n, hn, h⟩ := x.property; exact ⟨⟨n, hn⟩, h⟩
    choose nOf hnOf using hidx
    have hnOf_uniq : ∀ (x : C') (n : ℕ), 0 < (x.val.val.2 (stemEdge n) : ℝ) → (nOf x).val = n := by
      intro x n hpos
      have hpos' : 0 < (x.val.val.2 (stemEdge (nOf x).val) : ℝ) :=
        lt_of_lt_of_le (half_pos hδpos) (hnOf x)
      have hne : x.val.val.2 ≠ 0 := fun h ↦ by simp only [h, Pi.zero_apply, Icc.coe_zero,
          lt_self_iff_false] at hpos
      obtain ⟨k, _, hsub⟩ := x.val.property.resolve_left hne
      have h1 : k = (nOf x).val :=
        stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hsub hpos')
          (mem_ancestors_self _)
      have h2 : k = n :=
        stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hsub hpos)
          (mem_ancestors_self _)
      exact h1.symm.trans h2
    have hsub_of : ∀ x : C',
        x.val.val.1 = d (nOf x).val ∧ IsSubtreePoint (nOf x).val x.val.val.2 := by
      intro x
      have hpos : 0 < (x.val.val.2 (stemEdge (nOf x).val) : ℝ) :=
        lt_of_lt_of_le (half_pos hδpos) (hnOf x)
      have hne : x.val.val.2 ≠ 0 := fun h ↦ by simp only [h, Pi.zero_apply, Icc.coe_zero,
          lt_self_iff_false] at hpos
      obtain ⟨k, hk1, hksub⟩ := x.val.property.resolve_left hne
      have hk : k = (nOf x).val :=
        stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hksub hpos)
          (mem_ancestors_self _)
      subst hk; exact ⟨hk1, hksub⟩
    let emb : C' → RigidDendrite := fun x ↦
      ⟨unshift (nOf x).val x.val.val.2, isSubtreePoint_isDendritePoint_unshift (hsub_of x).2⟩
    have hemb_cont : Continuous emb := by
      rw [Topology.IsInducing.subtypeVal.continuous_iff, continuous_iff_isClosed]
      intro S hSc
      have hpiece : ∀ j : Fin N, IsClosed {x : C' | δ / 2 ≤ (x.val.val.2 (stemEdge j.val) : ℝ)} :=
        fun j ↦ isClosed_le continuous_const (continuous_subtypeVal.comp
          ((continuous_apply (stemEdge j.val)).comp
            (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))))
      have hpre : (fun x : C' ↦ (emb x).val) ⁻¹' S =
          ⋃ j : Fin N, ({x : C' | δ / 2 ≤ (x.val.val.2 (stemEdge j.val) : ℝ)} ∩
            (fun x : C' ↦ unshift j.val x.val.val.2) ⁻¹' S) := by
        ext x
        simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_ofPred_eq]
        constructor
        · intro hx
          refine ⟨nOf x, hnOf x, hx⟩
        · rintro ⟨j, hj, hx⟩
          have hjeq : (nOf x).val = j.val := hnOf_uniq x j.val (lt_of_lt_of_le (half_pos hδpos) hj)
          simpa [emb, hjeq] using hx
      exact hpre ▸ isClosed_iUnion_of_finite fun j ↦ (hpiece j).inter
        (hSc.preimage ((continuous_unshift j.val).comp
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))))
    have hemb_inj : Injective emb := fun x₁ x₂ h ↦ by
      have hval : unshift (nOf x₁).val x₁.val.val.2 = unshift (nOf x₂).val x₂.val.val.2 :=
        congrArg Subtype.val h
      have h0 : dyadic (nOf x₁).val = dyadic (nOf x₂).val := by
        have := congrArg (fun f : ℕ → I ↦ (f 0 : ℝ)) hval
        simpa only [unshift, dyadicI, update_self] using this
      have hn_eq : (nOf x₁).val = (nOf x₂).val := dyadic_injective h0
      apply Subtype.ext; apply Subtype.ext
      refine Prod.ext ((hsub_of x₁).1.trans (hn_eq ▸ (hsub_of x₂).1.symm)) (funext fun k ↦ ?_)
      by_cases hk : k = 0
      · subst hk
        rw [isSubtreePoint_coord_zero (hsub_of x₁).2, isSubtreePoint_coord_zero (hsub_of x₂).2]
      · have := congrFun hval k
        simpa only [unshift, Function.update_of_ne hk] using this
    have _ : DimAtMostOneSpace RigidDendrite := RigidDendrite.dimAtMostOneSpace
    exact PolishSpaces.coveringDimLe_of_isClosedEmbedding (hemb_cont.isClosedEmbedding hemb_inj)
      DimAtMostOneSpace.out
  obtain ⟨B', hB'o, hB'U, hB'cov, hB'ord⟩ := hC'dim m (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (hUo i).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hUcov, preimage_univ])
  let Q : Set (RigidAttachment K d) := {x | ∃ n < N, δ / 2 < (x.val.2 (stemEdge n) : ℝ)}
  have hQo : IsOpen Q := by
    have heq : Q =
        ⋃ n : Fin N, {x : RigidAttachment K d | δ / 2 < (x.val.2 (stemEdge n.val) : ℝ)} := by
      ext x; simp only [Q, mem_ofPred_eq, mem_iUnion]
      exact ⟨fun ⟨n, hn, h⟩ ↦ ⟨⟨n, hn⟩, h⟩, fun ⟨n, h⟩ ↦ ⟨n.val, n.isLt, h⟩⟩
    rw [heq]
    exact isOpen_iUnion fun n ↦
      isOpen_lt continuous_const (continuous_subtypeVal.comp
        ((continuous_apply (stemEdge n.val)).comp (continuous_snd.comp continuous_subtypeVal)))
  let B : Fin m → Set (RigidAttachment K d) := fun i ↦ Subtype.val '' B' i ∩ Q
  have hBo : ∀ i, IsOpen (B i) := fun i ↦ by
    obtain ⟨W', hW'o, hW'pre⟩ := isOpen_induced_iff.1 (hB'o i)
    have heq : B i = W' ∩ Q := by
      ext x
      simp only [B, mem_inter_iff, mem_image]
      constructor
      · rintro ⟨⟨y, hyB', rfl⟩, hxQ⟩
        have : y ∈ Subtype.val ⁻¹' W' := hW'pre.symm ▸ hyB'
        exact ⟨this, hxQ⟩
      · rintro ⟨hxW', hxQ⟩
        have hxC' : x ∈ C' := by
          obtain ⟨n, hn, hlt⟩ := hxQ
          exact ⟨n, hn, hlt.le⟩
        refine ⟨⟨⟨x, hxC'⟩, ?_, rfl⟩, hxQ⟩
        rw [← hW'pre]; exact hxW'
    rw [heq]
    exact hW'o.inter hQo
  have hBU : ∀ i, B i ⊆ U i := by
    rintro i _ ⟨⟨y, hyB', rfl⟩, _⟩
    exact hB'U i hyB'
  refine ⟨fun i ↦ G i ∪ B i, fun i ↦ (hGo i).union (hBo i),
    fun i ↦ union_subset (hGU i) (hBU i), ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hxH : x ∈ H
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hV₁cov ▸ mem_univ x.val.1)
      exact mem_iUnion.2 ⟨i, Or.inl ⟨hi, hxH⟩⟩
    · simp only [H, mem_ofPred_eq, not_forall, not_lt] at hxH
      obtain ⟨n, hnN, hle⟩ := hxH
      have hxQ : x ∈ Q := ⟨n, hnN, by linarith⟩
      have hxC' : x ∈ C' := ⟨n, hnN, by linarith⟩
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hB'cov ▸ mem_univ (⟨x, hxC'⟩ : C'))
      exact mem_iUnion.2 ⟨i, Or.inr ⟨⟨⟨x, hxC'⟩, hi, rfl⟩, hxQ⟩⟩
  · intro x
    have hsub : {i : Fin m | x ∈ G i ∪ B i} ⊆ {i : Fin m | x ∈ G i} ∪ {i : Fin m | x ∈ B i} :=
      fun _ h ↦ h
    have hGcard : {i : Fin m | x ∈ G i}.ncard ≤ dimK + 1 := by
      have hsubG : {i : Fin m | x ∈ G i} ⊆ {i : Fin m | x.val.1 ∈ V₀ i} :=
        fun i hi ↦ hV₁cl i (subset_closure hi.1)
      exact (ncard_le_ncard hsubG (toFinite _)).trans (hV₀ord x.val.1)
    have hBcard : {i : Fin m | x ∈ B i}.ncard ≤ 2 := by
      by_cases hxC' : x ∈ C'
      · have hsubB : {i : Fin m | x ∈ B i} ⊆ {i : Fin m | (⟨x, hxC'⟩ : C') ∈ B' i} := by
          rintro i ⟨⟨y, hyB', hyx⟩, _⟩
          have : y = ⟨x, hxC'⟩ := Subtype.ext hyx
          rwa [← this]
        exact (ncard_le_ncard hsubB (toFinite _)).trans (hB'ord ⟨x, hxC'⟩)
      · have hempty : {i : Fin m | x ∈ B i} = ∅ := by
          ext i
          simp only [B, mem_ofPred_eq, mem_inter_iff, mem_image, mem_empty_iff_false, iff_false]
          rintro ⟨⟨y, _, rfl⟩, _⟩
          exact hxC' y.property
        rw [hempty, ncard_empty]; omega
    calc {i : Fin m | x ∈ G i ∪ B i}.ncard
        ≤ ({i : Fin m | x ∈ G i} ∪ {i : Fin m | x ∈ B i}).ncard :=
          ncard_le_ncard hsub (toFinite _)
      _ ≤ {i : Fin m | x ∈ G i}.ncard + {i : Fin m | x ∈ B i}.ncard := ncard_union_le _ _
      _ ≤ (dimK + 1) + 2 := Nat.add_le_add hGcard hBcard
      _ = dimK + 2 + 1 := by omega

/-- `RigidAttachment K d` is finite-dimensional whenever `K` is compact Hausdorff and
finite-dimensional. -/
theorem finiteDimensionalSpace [T2Space K] [CompactSpace K] [FiniteDimensionalSpace K] :
    FiniteDimensionalSpace (RigidAttachment K d) := by
  obtain ⟨dimK, hK⟩ := FiniteDimensionalSpace.out (X := K)
  exact ⟨dimK + 2, coveringDimLe_add_two hK⟩

/-! ### Rigidity of `RigidAttachment K d` -/

/-- A branch point `branchPoint k` of `RigidDendrite` belongs to the `n`-th attached subtree iff
`stemEdge n ∈ ancestors (branchParent k)`. -/
private def IsTreeBranch (n k : ℕ) : Prop := stemEdge n ∈ ancestors (branchParent k)

/-- The `k`-th branch point inside the `n`-th attached subtree of `RigidAttachment K d`. -/
private def treeBranchPt (d : ℕ → K) (n k : ℕ) (hk : IsTreeBranch n k) : RigidAttachment K d :=
  ⟨(d n, subEdgePt n (branchParent k) (branchAttach k) (branchAttach_pos k).le
    (branchAttach_lt k).le),
   Or.inr ⟨n, rfl, isSubtreePoint_subEdgePt hk (branchAttach_pos k) (branchAttach_lt k).le⟩⟩

private theorem branchParent_ne_zero_of_isTreeBranch {n k : ℕ} (hk : IsTreeBranch n k) :
    branchParent k ≠ 0 := by
  intro h0
  rw [IsTreeBranch, h0, ancestors, dite_eq_left rfl, Finset.mem_singleton] at hk
  exact stemEdge_ne_zero n hk

private theorem card_le_of_open_disjoint_and_preconnected_cover {Y : Type*} [TopologicalSpace Y]
    {m n : ℕ} (U : Fin m → Set Y) (hUo : ∀ i, IsOpen (U i))
    (hUne : ∀ i, (U i).Nonempty) (hUdisj : Pairwise (Disjoint on U)) (hUcov : (⋃ i, U i) = univ)
    (V : Fin n → Set Y) (hVc : ∀ j, IsPreconnected (V j)) (hVcov : (⋃ j, V j) = univ) :
    m ≤ n := by
  have hUcl : ∀ i, IsClopen (U i) := fun i ↦ by
    refine ⟨?_, hUo i⟩
    have hcomp : (U i)ᶜ = ⋃ (k : Fin m) (_ : k ≠ i), U k := by
      ext y
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hy
        obtain ⟨k, hk⟩ := mem_iUnion.1 (hUcov ▸ mem_univ y)
        exact ⟨k, fun h ↦ hy (h ▸ hk), hk⟩
      · rintro ⟨k, hki, hk⟩ hy
        exact Set.disjoint_left.1 (hUdisj hki) hk hy
    rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hUo k
  have hpick : ∀ i : Fin m, ∃ j : Fin n, (U i ∩ V j).Nonempty := fun i ↦ by
    obtain ⟨y, hy⟩ := hUne i
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hVcov ▸ mem_univ y)
    exact ⟨j, y, hy, hj⟩
  choose f hf using hpick
  have hfinj : Injective f := fun i₁ i₂ hfeq ↦ by
    obtain ⟨y₁, hy₁U, hy₁V⟩ := hf i₁
    obtain ⟨y₂, hy₂U, hy₂V⟩ := hf i₂
    rw [← hfeq] at hy₂V
    by_contra hne12
    have hy₂c : y₂ ∈ (U i₁)ᶜ := fun hy₂U1 ↦ Set.disjoint_left.1 (hUdisj hne12) hy₂U1 hy₂U
    obtain ⟨z, -, hz1, hz2⟩ := hVc (f i₁) (U i₁) (U i₁)ᶜ
      (hUcl i₁).isOpen (hUcl i₁).isClosed.isOpen_compl
      (by rw [union_compl_self]; exact subset_univ _)
      ⟨y₁, hy₁V, hy₁U⟩ ⟨y₂, hy₂V, hy₂c⟩
    exact hz2 hz1
  simpa only [ge_iff_le, Fintype.card_fin] using Fintype.card_le_of_injective f hfinj

private theorem lt_convex_comb {a b c s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1)
    (hc1 : c < a) (hc2 : c < b) : c < (1 - s) * a + s * b := by
  by_cases hs : s = 0
  · subst hs; linarith
  · have hspos : 0 < s := lt_of_le_of_ne hs0 (Ne.symm hs)
    have h1 : (1 - s) * c ≤ (1 - s) * a := mul_le_mul_of_nonneg_left hc1.le (by linarith)
    have h2 : s * c < s * b := mul_lt_mul_of_pos_left hc2 hspos
    linarith

/-- The upper open half-space `{x | c < x.2 e}` in `RigidAttachment K d` is preconnected for
`0 ≤ c < edgeLen e` and `stemEdge n ∈ ancestors e`. -/
private theorem isPreconnected_upper_attach {n e : ℕ} (hanc : stemEdge n ∈ ancestors e)
    {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c < edgeLen e) :
    IsPreconnected {x : RigidAttachment K d | c < (x.val.2 e : ℝ)} := by
  have he0 : e ≠ 0 := by
    rintro rfl
    simp only [ancestors, ↓reduceDIte, Finset.mem_singleton] at hanc
    exact stemEdge_ne_zero n hanc
  let tip : RigidAttachment K d :=
    ⟨(d n, subEdgePt n e (edgeLen e) (edgeLen_pos e).le le_rfl),
      Or.inr ⟨n, rfl, isSubtreePoint_subEdgePt hanc (edgeLen_pos e) le_rfl⟩⟩
  have htip : tip ∈ {x : RigidAttachment K d | c < (x.val.2 e : ℝ)} := by
    change c < (subEdgePt n e (edgeLen e) (edgeLen_pos e).le le_rfl e : ℝ)
    rw [subEdgePt_self n e he0]
    exact hc1
  refine isPreconnected_of_paths_to_set isPreconnected_singleton (singleton_subset_iff.2 htip) ?_
  intro x hx
  have hpos : 0 < (x.val.2 e : ℝ) := lt_of_le_of_lt hc0 hx
  have hne : x.val.2 ≠ 0 := fun h ↦ by rw [h] at hpos; simp only [Pi.zero_apply, Icc.coe_zero,
      lt_self_iff_false] at hpos
  obtain ⟨m, hx1, hsub⟩ := x.property.resolve_left hne
  have hmn : m = n :=
    stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hsub hpos) hanc
  subst hmn
  let xe : RigidAttachment K d :=
    ⟨(d m, subEdgePt m e (x.val.2 e : ℝ) (x.val.2 e).property.1 (coord_le_len x e)),
      Or.inr ⟨m, rfl, isSubtreePoint_subEdgePt hanc hpos (coord_le_len x e)⟩⟩
  have hle_tot : subPrefixLen e x.val.2 + (x.val.2 e : ℝ) ≤ subTotalLen x.val.2 := by
    have hsum : Summable (fun a : ℕ ↦ (x.val.2 a : ℝ)) :=
      Summable.of_nonneg_of_le (fun a ↦ (x.val.2 a).property.1) (coord_le_len x) summable_edgeLen
    have heq : subPrefixLen e x.val.2 + (x.val.2 e : ℝ) = ∑ a ∈ ancestors e, (x.val.2 a : ℝ) := by
      unfold subPrefixLen strictAncestors
      rw [add_comm, Finset.add_sum_erase (ancestors e) (fun a ↦ (x.val.2 a : ℝ))
        (mem_ancestors_self e)]
    rw [heq]
    exact hsum.sum_le_tsum (ancestors e) (fun a _ ↦ (x.val.2 a).property.1)
  let γ1 : Path x xe :=
    { toFun := fun t ↦ attachGeodesic ((1 - (t : ℝ)) * subTotalLen x.val.2 +
        (t : ℝ) * (subPrefixLen e x.val.2 + (x.val.2 e : ℝ))) x
      continuous_toFun := continuous_attachGeodesic.comp
        ((by fun_prop : Continuous fun t : I ↦ (1 - (t : ℝ)) * subTotalLen x.val.2 +
          (t : ℝ) * (subPrefixLen e x.val.2 + (x.val.2 e : ℝ))).prodMk continuous_const)
      source' := by simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero,
          attachGeodesic_totalLen]
      target' := by
        apply Subtype.ext; apply Prod.ext
        · exact hx1
        · simpa [attachGeodesic, xe] using subGeodesic_at_edge hsub hpos }
  let γ2 : Path xe tip :=
    { toFun := fun t ↦
        ⟨(d m, subEdgePt m e ((1 - (t : ℝ)) * (x.val.2 e : ℝ) + (t : ℝ) * edgeLen e)
          (by nlinarith [t.property.1, t.property.2, (x.val.2 e).property.1, (edgeLen_pos e).le])
          (by nlinarith [t.property.1, t.property.2, coord_le_len x e])),
         Or.inr ⟨m, rfl, isSubtreePoint_subEdgePt hanc
           (lt_convex_comb t.property.1 t.property.2 hpos (edgeLen_pos e))
           (by nlinarith [t.property.1, t.property.2, coord_le_len x e])⟩⟩
      continuous_toFun :=
        (continuous_const.prodMk (continuous_subEdgeSegment m e (x.val.2 e).property.1
          (coord_le_len x e) (edgeLen_pos e).le le_rfl)).subtype_mk _
      source' := by
        apply Subtype.ext; refine Prod.ext rfl (funext fun a ↦ Subtype.ext ?_)
        simp only [xe, subEdgePt]
        by_cases ha0 : a = 0
        · simp only [ha0, ↓reduceIte, Icc.coe_zero]
        · simp only [ha0, ↓reduceIte, Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]
      target' := by
        apply Subtype.ext; refine Prod.ext rfl (funext fun a ↦ Subtype.ext ?_)
        simp only [tip, subEdgePt]
        by_cases ha0 : a = 0
        · simp only [ha0, ↓reduceIte, Icc.coe_zero]
        · simp only [ha0, ↓reduceIte, Icc.coe_one, sub_self, zero_mul, one_mul, zero_add] }
  have hγ2 : ∀ s : I, c < ((γ2 s).val.2 e : ℝ) := fun s ↦ by
    have hval : ((γ2 s).val.2 e : ℝ) = (1 - (s : ℝ)) * (x.val.2 e : ℝ) + (s : ℝ) * edgeLen e :=
      subEdgePt_self m e he0 _
        (by nlinarith [s.property.1, s.property.2, (x.val.2 e).property.1, (edgeLen_pos e).le])
        (by nlinarith [s.property.1, s.property.2, coord_le_len x e])
    rw [hval]
    exact lt_convex_comb s.property.1 s.property.2 hx hc1
  refine ⟨tip, rfl, γ1.trans γ2, ?_⟩
  rintro _ ⟨t, rfl⟩
  simp only [Path.trans_apply]
  split_ifs with ht
  · change c < (subGeodesic _ x.val.2 e : ℝ)
    rw [subGeodesic_eq_of_ge (by nlinarith [(t.property.1), (t.property.2), hle_tot])]
    exact hx
  · exact hγ2 _

/-- The lower open half-space `{x | x.2 e < c}` in `RigidAttachment K d` is preconnected for
`0 < c` whenever `K` is connected. -/
private theorem isPreconnected_lower_attach [PreconnectedSpace K] (e : ℕ) {c : ℝ} (hc : 0 < c) :
    IsPreconnected {x : RigidAttachment K d | (x.val.2 e : ℝ) < c} := by
  let B : Set (RigidAttachment K d) := range (baseIncl (d := d))
  have hB : IsPreconnected B :=
    isPreconnected_range ((continuous_id.prodMk continuous_const).subtype_mk _)
  have hBS : B ⊆ {x : RigidAttachment K d | (x.val.2 e : ℝ) < c} := by
    rintro _ ⟨k, rfl⟩; simpa only [baseIncl, mem_ofPred_eq, Pi.zero_apply, Icc.coe_zero] using hc
  refine isPreconnected_of_paths_to_set hB hBS fun x hx ↦ ?_
  let γ : Path x (baseIncl x.val.1) :=
    { toFun := fun t ↦ attachGeodesic ((1 - (t : ℝ)) * subTotalLen x.val.2) x
      continuous_toFun := continuous_attachGeodesic.comp
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
          continuous_const)
      source' := by simp only [Icc.coe_zero, sub_zero, one_mul, attachGeodesic_totalLen]
      target' := by simp only [Icc.coe_one, sub_self, zero_mul, attachGeodesic_zero] }
  refine ⟨baseIncl x.val.1, ⟨x.val.1, rfl⟩, γ, ?_⟩
  rintro _ ⟨t, rfl⟩
  exact lt_of_le_of_lt (subGeodesic_le _ x.val.2 e) hx

/-- Deleting `treeBranchPt d n k hk` splits `RigidAttachment K d` into `k + 3` nonempty pairwise
disjoint open preconnected sets. -/
private theorem treeBranchPt_complement_partition [PreconnectedSpace K] {n k : ℕ}
    (hk : IsTreeBranch n k) :
    ∃ U : Fin (k + 3) → Set (RigidAttachment K d),
      (∀ i, IsOpen (U i)) ∧
      (∀ i, (U i).Nonempty) ∧
      Pairwise (Disjoint on U) ∧
      (∀ i, IsPreconnected (U i)) ∧
      (⋃ i, U i) = {treeBranchPt d n k hk}ᶜ := by
  let p := branchParent k
  let a := branchAttach k
  have hp0 : p ≠ 0 := branchParent_ne_zero_of_isTreeBranch hk
  let U : Fin (k + 3) → Set (RigidAttachment K d) := fun i ↦
    if h0 : i.val = 0 then {x | (x.val.2 p : ℝ) < a}
    else if h1 : i.val = 1 then {x | a < (x.val.2 p : ℝ)}
    else {x | 0 < (x.val.2 (childEdge k ⟨i.val - 2, by omega⟩) : ℝ)}
  refine ⟨U, ?_, ?_, ?_, ?_, ?_⟩
  · intro i
    have hcoord : ∀ j : ℕ, Continuous (fun x : RigidAttachment K d ↦ (x.val.2 j : ℝ)) := fun j ↦
      continuous_subtypeVal.comp
        ((continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal))
    dsimp only [U]
    split_ifs
    · exact isOpen_Iio.preimage (hcoord p)
    · exact isOpen_Ioi.preimage (hcoord p)
    · exact isOpen_Ioi.preimage (hcoord _)
  · intro i
    dsimp only [U]
    split_ifs with h0 h1
    · exact ⟨baseIncl (d n), by simpa [baseIncl] using branchAttach_pos k⟩
    · refine ⟨⟨(d n, subEdgePt n p (edgeLen p) (edgeLen_pos p).le le_rfl),
        Or.inr ⟨n, rfl, isSubtreePoint_subEdgePt hk (edgeLen_pos p) le_rfl⟩⟩, ?_⟩
      change a < (subEdgePt n p (edgeLen p) (edgeLen_pos p).le le_rfl p : ℝ)
      rw [subEdgePt_self n p hp0]
      exact branchAttach_lt k
    · let c := childEdge k ⟨i.val - 2, by omega⟩
      have hc0 : c ≠ 0 := childEdge_ne_zero _ _
      have hanc_c : stemEdge n ∈ ancestors c := by
        rw [ancestors, dite_eq_right hc0, parent_childEdge]
        exact Finset.mem_insert_of_mem hk
      refine ⟨⟨(d n, subEdgePt n c (edgeLen c) (edgeLen_pos c).le le_rfl),
        Or.inr ⟨n, rfl, isSubtreePoint_subEdgePt hanc_c (edgeLen_pos c) le_rfl⟩⟩, ?_⟩
      change 0 < (subEdgePt n c (edgeLen c) (edgeLen_pos c).le le_rfl c : ℝ)
      rw [subEdgePt_self n c hc0]
      exact edgeLen_pos c
  · intro i₁ i₂ hne
    refine Set.disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
    dsimp only [U] at hx₁ hx₂
    have hchild_p : ∀ (j : Fin (k + 1)), 0 < (x.val.2 (childEdge k j) : ℝ) →
        (x.val.2 p : ℝ) = a := fun j hpos ↦ by
      have hne0 : x.val.2 ≠ 0 := fun h ↦ by rw [h] at hpos; simp only [Pi.zero_apply, Icc.coe_zero,
          lt_self_iff_false] at hpos
      obtain ⟨m, _, hsub⟩ := x.property.resolve_left hne0
      have hc_ne_s : childEdge k j ≠ stemEdge m := by
        intro hEq
        have hp_eq := congrArg parent hEq
        rw [parent_childEdge, parent_stemEdge] at hp_eq
        exact hp0 hp_eq
      have hpar := isSubtreePoint_parent_of_pos hsub hc_ne_s hpos
      rwa [parent_childEdge, attach_childEdge] at hpar
    split_ifs at hx₁ hx₂ with h10 h11 h20 h21 h20' h21' h20'' h21''
    · exact hne (Fin.ext (by omega))
    · linarith [show (x.val.2 p : ℝ) < a from hx₁, show a < (x.val.2 p : ℝ) from hx₂]
    · have := hchild_p _ hx₂; linarith [show (x.val.2 p : ℝ) < a from hx₁]
    · linarith [show a < (x.val.2 p : ℝ) from hx₁, show (x.val.2 p : ℝ) < a from hx₂]
    · exact hne (Fin.ext (by omega))
    · have := hchild_p _ hx₂; linarith [show a < (x.val.2 p : ℝ) from hx₁]
    · have := hchild_p _ hx₁; linarith [show (x.val.2 p : ℝ) < a from hx₂]
    · have := hchild_p _ hx₁; linarith [show a < (x.val.2 p : ℝ) from hx₂]
    · have hne0 : x.val.2 ≠ 0 := fun h ↦ by
        have : 0 < (x.val.2 (childEdge k ⟨i₁.val - 2, by omega⟩) : ℝ) := hx₁
        rw [h] at this; simp only [Pi.zero_apply, Icc.coe_zero, lt_self_iff_false] at this
      obtain ⟨m, _, hsub⟩ := x.property.resolve_left hne0
      have hce_ne : childEdge k ⟨i₁.val - 2, by omega⟩ ≠ childEdge k ⟨i₂.val - 2, by omega⟩ :=
        fun h ↦ hne (Fin.ext (by
          have := congrArg Fin.val (childEdge_injective k h)
          dsimp only at this; omega))
      rcases isSubtreePoint_disjoint_siblings hsub (childEdge_ne_zero _ _)
          (childEdge_ne_zero _ _) hce_ne (by rw [parent_childEdge, parent_childEdge]) with h0 | h0
      · linarith [show 0 < (x.val.2 (childEdge k ⟨i₁.val - 2, by omega⟩) : ℝ) from hx₁]
      · linarith [show 0 < (x.val.2 (childEdge k ⟨i₂.val - 2, by omega⟩) : ℝ) from hx₂]
  · intro i
    dsimp only [U]
    split_ifs
    · exact isPreconnected_lower_attach p (branchAttach_pos k)
    · exact isPreconnected_upper_attach hk (branchAttach_pos k).le (branchAttach_lt k)
    · let c := childEdge k ⟨i.val - 2, by omega⟩
      have hanc_c : stemEdge n ∈ ancestors c := by
        rw [ancestors, dite_eq_right (childEdge_ne_zero _ _), parent_childEdge]
        exact Finset.mem_insert_of_mem hk
      exact isPreconnected_upper_attach hanc_c le_rfl (edgeLen_pos c)
  · ext x
    simp only [mem_iUnion, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨i, hi⟩ rfl
      dsimp only [U] at hi
      split_ifs at hi with h0 h1
      · change (subEdgePt n p a (branchAttach_pos k).le (branchAttach_lt k).le p : ℝ) < a at hi
        rw [subEdgePt_self n p hp0] at hi; exact lt_irrefl _ hi
      · change a < (subEdgePt n p a (branchAttach_pos k).le (branchAttach_lt k).le p : ℝ) at hi
        rw [subEdgePt_self n p hp0] at hi; exact lt_irrefl _ hi
      · have hnot : childEdge k ⟨i.val - 2, by omega⟩ ∉ ancestors p := fun h ↦ by
          have hle := le_of_mem_ancestors h
          have hlt := parent_lt (childEdge_ne_zero k ⟨i.val - 2, by omega⟩)
          rw [parent_childEdge] at hlt; omega
        change 0 < (subEdgePt n p a (branchAttach_pos k).le (branchAttach_lt k).le
          (childEdge k ⟨i.val - 2, by omega⟩) : ℝ) at hi
        rw [subEdgePt_of_notMem n p a _ _ hnot] at hi; exact lt_irrefl _ hi
    · intro hne
      by_cases hlt : (x.val.2 p : ℝ) < a
      · exact ⟨⟨0, by omega⟩, by simp [U, hlt]⟩
      · by_cases hgt : a < (x.val.2 p : ℝ)
        · exact ⟨⟨1, by omega⟩, by simp [U, hgt]⟩
        · have heq_p : (x.val.2 p : ℝ) = a := le_antisymm (not_lt.1 hgt) (not_lt.1 hlt)
          have hpos_p : 0 < (x.val.2 p : ℝ) := heq_p.symm ▸ branchAttach_pos k
          have hxne0 : x.val.2 ≠ 0 := fun h ↦ by rw [h] at hpos_p; simp only [Pi.zero_apply,
              Icc.coe_zero, lt_self_iff_false] at hpos_p
          obtain ⟨m, hx1, hsub⟩ := x.property.resolve_left hxne0
          have hmn : m = n :=
            stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hsub hpos_p) hk
          subst hmn
          have hex : ∃ e, e ∉ ancestors p ∧ 0 < (x.val.2 e : ℝ) := by
            by_contra hnone
            push Not at hnone
            refine hne (Subtype.ext (Prod.ext hx1 (funext fun e ↦ Subtype.ext ?_)))
            change (x.val.2 e : ℝ) =
              (subEdgePt m p a (branchAttach_pos k).le (branchAttach_lt k).le e : ℝ)
            by_cases he0 : e = 0
            · subst he0
              rw [isSubtreePoint_coord_zero hsub, subEdgePt_zero]
            · by_cases hep : e = p
              · subst hep; rw [heq_p, subEdgePt_self m p hp0]
              · by_cases he : e ∈ ancestors p
                · have hstrict : e ∈ strictAncestors p := Finset.mem_erase.2 ⟨hep, he⟩
                  have hdz := isSubtreePoint_isDendritePoint_unshift hsub
                  have hdb := isSubtreePoint_isDendritePoint_unshift
                    (isSubtreePoint_subEdgePt hk (branchAttach_pos k) (branchAttach_lt k).le)
                  have heq_u := dendrite_eq_of_strictAncestor hdz hdb hstrict
                    (by simpa only [unshift, Function.update_of_ne hp0, coe_pos] using hpos_p)
                    (by
                      change 0 < (unshift m (subEdgePt m p a _ _) p : ℝ)
                      rw [unshift, Function.update_of_ne hp0, subEdgePt_self m p hp0]
                      exact branchAttach_pos k)
                  simpa only [unshift, Function.update_of_ne he0] using heq_u
                · rw [subEdgePt_of_notMem m p a _ _ he]
                  exact le_antisymm (hnone e he) (x.val.2 e).property.1
          obtain ⟨e, he_not, hxe⟩ := hex
          have he0 : e ≠ 0 := by rintro rfl; exact he_not (zero_mem_ancestors p)
          have hdz := isSubtreePoint_isDendritePoint_unshift hsub
          rcases dendrite_support_comparable hdz (a := e) (b := p)
              (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hxe)
              (by simpa [unshift, Function.update_of_ne hp0] using hpos_p) with h1 | h2
          · exact (he_not h1).elim
          · have hp_strict : p ∈ strictAncestors e :=
              Finset.mem_erase.2 ⟨fun h ↦ he_not (h ▸ mem_ancestors_self _), h2⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hp_strict
            have hxc : 0 < (x.val.2 c : ℝ) := by
              have := dendrite_pos_of_ancestor hdz hc
                (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hxe)
              simpa only [coe_pos, gt_iff_lt, unshift, Function.update_of_ne hc0] using this
            have hc_ne_s : c ≠ stemEdge m := by
              intro hEq; subst hEq; rw [parent_stemEdge] at hpc; exact hp0 hpc.symm
            have hatc : attach c = a := by
              have := isSubtreePoint_parent_of_pos hsub hc_ne_s hxc
              rw [hpc, heq_p] at this; exact this.symm
            have hbo : branchOf c = k := branchOf_eq_of_parent_attach hc0 hpc hatc
            have hci : childIdx c < k + 1 := hbo ▸ childIdx_lt c
            refine ⟨⟨childIdx c + 2, by omega⟩, ?_⟩
            dsimp only [U]
            rw [dite_eq_right (by omega), dite_eq_right (by omega)]
            change 0 < (x.val.2 (childEdge k ⟨childIdx c + 2 - 2, _⟩) : ℝ)
            have hceq : childEdge k ⟨childIdx c + 2 - 2, by omega⟩ = c := by
              have h1 := childEdge_decode hc0
              have hfin : (⟨childIdx c + 2 - 2, by omega⟩ : Fin (k + 1)) =
                  (⟨childIdx c, hci⟩ : Fin (k + 1)) := by
                apply Fin.ext; change childIdx c + 2 - 2 = childIdx c; omega
              rw [hfin]; subst hbo; exact h1
            rwa [hceq]

/-- Base-point case of `nonTreeBranchPt_complement_le_two`. -/
private theorem nonTreeBranchPt_complement_base
    (hKpunct : ∀ k : K, IsPreconnected ({k}ᶜ : Set K)) (hd_inj : Injective d)
    {y : RigidAttachment K d} (hy0 : y.val.2 = 0) :
    ∃ V : Fin 2 → Set (RigidAttachment K d), (∀ j, IsPreconnected (V j)) ∧ (⋃ j, V j) = {y}ᶜ := by
  let k₀ : K := y.val.1
  let V0 : Set (RigidAttachment K d) := {x | x.val.1 ≠ k₀}
  let V1 : Set (RigidAttachment K d) := {x | x.val.1 = k₀ ∧ x.val.2 ≠ 0}
  have hV0 : IsPreconnected V0 := by
    let B : Set (RigidAttachment K d) := baseIncl '' ({k₀}ᶜ : Set K)
    have hB : IsPreconnected B :=
      (hKpunct k₀).image baseIncl
        ((continuous_id.prodMk continuous_const).subtype_mk _).continuousOn
    have hBV0 : B ⊆ V0 := by rintro _ ⟨k, hk, rfl⟩; exact hk
    refine isPreconnected_of_paths_to_set hB hBV0 fun x hx ↦ ?_
    let γ : Path x (baseIncl x.val.1) :=
      { toFun := fun t ↦ attachGeodesic ((1 - (t : ℝ)) * subTotalLen x.val.2) x
        continuous_toFun := continuous_attachGeodesic.comp
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
            continuous_const)
        source' := by simp only [Icc.coe_zero, sub_zero, one_mul, attachGeodesic_totalLen]
        target' := by simp only [Icc.coe_one, sub_self, zero_mul, attachGeodesic_zero] }
    refine ⟨baseIncl x.val.1, ⟨x.val.1, hx, rfl⟩, γ, ?_⟩
    rintro _ ⟨t, rfl⟩; exact hx
  have hV1 : IsPreconnected V1 := by
    by_cases hk0 : ∃ n, d n = k₀
    · obtain ⟨n, hn⟩ := hk0
      have heq : V1 = {x : RigidAttachment K d | 0 < (x.val.2 (stemEdge n) : ℝ)} := by
        ext x
        simp only [V1, mem_ofPred_eq]
        constructor
        · rintro ⟨hx1, hxne⟩
          obtain ⟨m, hm1, hmsub⟩ := x.property.resolve_left hxne
          have hmn : m = n := hd_inj (hm1.symm.trans (hx1.trans hn.symm))
          subst hmn
          exact (isSubtreePoint_ne_zero_iff hmsub).1 hxne
        · intro hpos
          have hxne : x.val.2 ≠ 0 := fun h ↦ by rw [h] at hpos; simp only [Pi.zero_apply,
              Icc.coe_zero, lt_self_iff_false] at hpos
          obtain ⟨m, hm1, hmsub⟩ := x.property.resolve_left hxne
          have hmn : m = n := stemEdge_eq_of_ancestors
            (isSubtreePoint_stemEdge_mem_ancestors hmsub hpos) (mem_ancestors_self _)
          subst hmn
          exact ⟨hm1.trans hn, hxne⟩
      rw [heq]
      exact isPreconnected_upper_attach (mem_ancestors_self (stemEdge n)) le_rfl (edgeLen_pos _)
    · have hempty : V1 = ∅ := eq_empty_iff_forall_notMem.2 fun x ⟨hx1, hxne⟩ ↦ by
        obtain ⟨m, hm1, _⟩ := x.property.resolve_left hxne
        exact hk0 ⟨m, hm1.symm.trans hx1⟩
      rw [hempty]
      exact isPreconnected_empty
  refine ⟨![V0, V1], fun j ↦ by
    fin_cases j
    · exact hV0
    · exact hV1, ?_⟩
  ext x
  simp only [mem_iUnion, Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one,
    mem_compl_iff, mem_singleton_iff, V0, V1, mem_ofPred_eq]
  constructor
  · rintro (hne1 | ⟨_, hne2⟩) rfl
    · exact hne1 rfl
    · exact hne2 hy0
  · intro hxy
    by_cases h1 : x.val.1 = k₀
    · right; refine ⟨h1, fun h2 ↦ hxy (Subtype.ext (Prod.ext h1 (h2.trans hy0.symm)))⟩
    · exact Or.inl h1

/-- Infinite-support endpoint case of `nonTreeBranchPt_complement_le_two`. -/
private theorem nonTreeBranchPt_complement_inf [PreconnectedSpace K]
    {y : RigidAttachment K d} (hy0 : y.val.2 ≠ 0) {n : ℕ} (hy1 : y.val.1 = d n)
    (hysub : IsSubtreePoint n y.val.2)
    (hbdd : ∀ e : ℕ, 0 < (y.val.2 e : ℝ) → ∃ e' : ℕ, 0 < (y.val.2 e' : ℝ) ∧ e < e') :
    IsPreconnected ({y}ᶜ : Set (RigidAttachment K d)) := by
  have hstem_y : 0 < (y.val.2 (stemEdge n) : ℝ) := (isSubtreePoint_ne_zero_iff hysub).1 hy0
  have hdy := isSubtreePoint_isDendritePoint_unshift hysub
  have hinf : ∀ N : ℕ, ∃ e : ℕ, N < e ∧ 0 < (y.val.2 e : ℝ) := by
    intro N
    induction N with
    | zero =>
      obtain ⟨e', he'pos, he'gt⟩ := hbdd (stemEdge n) hstem_y
      exact ⟨e', by omega, he'pos⟩
    | succ N ih =>
      obtain ⟨e, heN, hepos⟩ := ih
      obtain ⟨e', he'pos, he'gt⟩ := hbdd e hepos
      exact ⟨e', by omega, he'pos⟩
  let B : Set (RigidAttachment K d) := range (baseIncl (d := d))
  have hB : IsPreconnected B :=
    isPreconnected_range ((continuous_id.prodMk continuous_const).subtype_mk _)
  have hBsub : B ⊆ ({y}ᶜ : Set (RigidAttachment K d)) := by
    rintro _ ⟨k, rfl⟩ heq
    exact hy0 (congrArg (fun z : RigidAttachment K d ↦ z.val.2) heq.symm)
  refine isPreconnected_of_paths_to_set hB hBsub fun x hx ↦ ?_
  let γ : Path x (baseIncl x.val.1) :=
    { toFun := fun t ↦ attachGeodesic ((1 - (t : ℝ)) * subTotalLen x.val.2) x
      continuous_toFun := continuous_attachGeodesic.comp
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
          continuous_const)
      source' := by simp only [Icc.coe_zero, sub_zero, one_mul, attachGeodesic_totalLen]
      target' := by simp only [Icc.coe_one, sub_self, zero_mul, attachGeodesic_zero] }
  refine ⟨baseIncl x.val.1, ⟨x.val.1, rfl⟩, γ, ?_⟩
  rintro _ ⟨t, rfl⟩ heq
  have hx1 : x.val.1 = d n := (congrArg (fun z : RigidAttachment K d ↦ z.val.1) heq).trans hy1
  have hle_all : ∀ a, (y.val.2 a : ℝ) ≤ (x.val.2 a : ℝ) := fun a ↦ by
    have := congrArg (fun z : RigidAttachment K d ↦ (z.val.2 a : ℝ)) heq
    exact this ▸ subGeodesic_le _ x.val.2 a
  have hx_stem : 0 < (x.val.2 (stemEdge n) : ℝ) := lt_of_lt_of_le hstem_y (hle_all _)
  have hxne0 : x.val.2 ≠ 0 := fun h ↦ by rw [h] at hx_stem; simp only [Pi.zero_apply, Icc.coe_zero,
      lt_self_iff_false] at hx_stem
  obtain ⟨m, _, hxsub⟩ := x.property.resolve_left hxne0
  have hmn : m = n := stemEdge_eq_of_ancestors
    (isSubtreePoint_stemEdge_mem_ancestors hxsub hx_stem) (mem_ancestors_self _)
  subst hmn
  have hdx := isSubtreePoint_isDendritePoint_unshift hxsub
  refine hx (Subtype.ext (Prod.ext (hx1.trans hy1.symm) (funext fun a ↦ Subtype.ext ?_)))
  by_cases ha0 : a = 0
  · subst ha0; rw [isSubtreePoint_coord_zero hxsub, isSubtreePoint_coord_zero hysub]
  · obtain ⟨e, hae, he_pos⟩ := hinf a
    have he0 : e ≠ 0 := by omega
    have hxe_pos : 0 < (x.val.2 e : ℝ) := lt_of_lt_of_le he_pos (hle_all e)
    by_cases hxa : (x.val.2 a : ℝ) = 0
    · have hya : (y.val.2 a : ℝ) = 0 := le_antisymm (hxa ▸ hle_all a) (y.val.2 a).property.1
      exact hxa.trans hya.symm
    · have hxa_pos : 0 < (x.val.2 a : ℝ) :=
        lt_of_le_of_ne (x.val.2 a).property.1 (Ne.symm hxa)
      rcases dendrite_support_comparable hdx (a := a) (b := e)
          (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using hxa_pos)
          (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hxe_pos) with h1 | h2
      · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨by omega, h1⟩
        have heq_u := dendrite_eq_of_strictAncestor hdx hdy hstrict
          (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hxe_pos)
          (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
        simpa only [unshift, Function.update_of_ne ha0] using heq_u
      · exfalso
        have := le_of_mem_ancestors h2
        omega

/-- Every non-branch point of `RigidAttachment K d` has a complement covered by at most `2`
preconnected sets (assuming `K` is connected with connected point-complements and `d` is
injective). -/
private theorem nonTreeBranchPt_complement_le_two [PreconnectedSpace K]
    (hKpunct : ∀ k : K, IsPreconnected ({k}ᶜ : Set K)) (hd_inj : Injective d)
    {y : RigidAttachment K d}
    (hy : ∀ (n k : ℕ) (hk : IsTreeBranch n k), y ≠ treeBranchPt d n k hk) :
    ∃ V : Fin 2 → Set (RigidAttachment K d), (∀ j, IsPreconnected (V j)) ∧ (⋃ j, V j) = {y}ᶜ := by
  by_cases hy0 : y.val.2 = 0
  · exact nonTreeBranchPt_complement_base hKpunct hd_inj hy0
  · obtain ⟨n, hy1, hysub⟩ := y.property.resolve_left hy0
    have hdy := isSubtreePoint_isDendritePoint_unshift hysub
    by_cases hbdd : ∃ e : ℕ, 0 < (y.val.2 e : ℝ) ∧ ∀ e' : ℕ, 0 < (y.val.2 e' : ℝ) → e' ≤ e
    · obtain ⟨e, he_pos, he_max⟩ := hbdd
      have he0 : e ≠ 0 := by
        rintro rfl; rw [isSubtreePoint_coord_zero hysub] at he_pos; simp only [Icc.coe_zero,
            lt_self_iff_false] at he_pos
      have hanc : stemEdge n ∈ ancestors e := isSubtreePoint_stemEdge_mem_ancestors hysub he_pos
      have hy_eq : y.val.2 =
          subEdgePt n e (y.val.2 e : ℝ) (y.val.2 e).property.1 (coord_le_len y e) := by
        funext a
        apply Subtype.ext
        by_cases ha0 : a = 0
        · subst ha0; rw [isSubtreePoint_coord_zero hysub, subEdgePt_zero]
        · by_cases hae : a = e
          · subst hae; rw [subEdgePt_self n a he0]
          · by_cases ha : a ∈ ancestors e
            · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨hae, ha⟩
              have hde := isSubtreePoint_isDendritePoint_unshift
                (isSubtreePoint_subEdgePt hanc he_pos (coord_le_len y e))
              have heq_u := dendrite_eq_of_strictAncestor hdy hde hstrict
                (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
                (by simpa [unshift, Function.update_of_ne he0, subEdgePt_self n e he0] using he_pos)
              simpa only [unshift, Function.update_of_ne ha0] using heq_u
            · rw [subEdgePt_of_notMem n e _ _ _ ha]
              by_contra hne_a
              have ha_pos : 0 < (y.val.2 a : ℝ) :=
                lt_of_le_of_ne (y.val.2 a).property.1 (Ne.symm hne_a)
              rcases dendrite_support_comparable hdy (a := a) (b := e)
                  (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
                  (by simpa [unshift, Function.update_of_ne he0] using he_pos) with h1 | h2
              · exact ha h1
              · have := he_max a ha_pos
                have := le_of_mem_ancestors h2
                exact hae (by omega)
      by_cases hlt_len : (y.val.2 e : ℝ) < edgeLen e
      · -- Interior non-branch point of edge `e`: complement splits into `< y.2 e` and `> y.2 e`.
        let V0 : Set (RigidAttachment K d) := {x | (x.val.2 e : ℝ) < (y.val.2 e : ℝ)}
        let V1 : Set (RigidAttachment K d) := {x | (y.val.2 e : ℝ) < (x.val.2 e : ℝ)}
        refine ⟨![V0, V1], fun j ↦ by
          fin_cases j
          · exact isPreconnected_lower_attach e he_pos
          · exact isPreconnected_upper_attach hanc (y.val.2 e).property.1 hlt_len, ?_⟩
        ext x
        simp only [mem_iUnion, Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one,
          mem_compl_iff, mem_singleton_iff, V0, V1, mem_ofPred_eq]
        constructor
        · rintro (h | h) rfl <;> exact lt_irrefl _ h
        · intro hxy
          by_contra hnot
          push Not at hnot
          have heq_e : (x.val.2 e : ℝ) = (y.val.2 e : ℝ) := le_antisymm hnot.2 hnot.1
          have hx_pos : 0 < (x.val.2 e : ℝ) := heq_e.symm ▸ he_pos
          have hxne0 : x.val.2 ≠ 0 := fun h ↦ by rw [h] at hx_pos; simp only [Pi.zero_apply,
              Icc.coe_zero, lt_self_iff_false] at hx_pos
          obtain ⟨m, hx1, hxsub⟩ := x.property.resolve_left hxne0
          have hmn : m = n := stemEdge_eq_of_ancestors
            (isSubtreePoint_stemEdge_mem_ancestors hxsub hx_pos) hanc
          subst hmn
          have hdx := isSubtreePoint_isDendritePoint_unshift hxsub
          by_cases hex : ∃ a, a ∉ ancestors e ∧ 0 < (x.val.2 a : ℝ)
          · obtain ⟨a, ha_not, hxa⟩ := hex
            have ha0 : a ≠ 0 := by rintro rfl; exact ha_not (zero_mem_ancestors e)
            rcases dendrite_support_comparable hdx (a := a) (b := e)
                (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using hxa)
                (by simpa [unshift, Function.update_of_ne he0] using hx_pos) with h1 | h2
            · exact ha_not h1
            · have he_strict : e ∈ strictAncestors a :=
                Finset.mem_erase.2 ⟨fun h ↦ ha_not (h ▸ mem_ancestors_self _), h2⟩
              obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors he_strict
              have hxc : 0 < (x.val.2 c : ℝ) := by
                have := dendrite_pos_of_ancestor hdx hc
                  (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using hxa)
                simpa only [coe_pos, gt_iff_lt, unshift, Function.update_of_ne hc0] using this
              have hc_ne_s : c ≠ stemEdge m := by
                intro hEq; subst hEq; rw [parent_stemEdge] at hpc; exact he0 hpc.symm
              have hpar := isSubtreePoint_parent_of_pos hxsub hc_ne_s hxc
              rw [hpc, heq_e] at hpar
              let k := branchOf c
              have hbp : branchParent k = e := by simpa only [parent, hc0, ↓reduceIte] using hpc
              have hba : branchAttach k = (y.val.2 e : ℝ) := hpar.symm
              have hk : IsTreeBranch m k := by rw [IsTreeBranch, hbp]; exact hanc
              refine hy m k hk (Subtype.ext (Prod.ext hy1 ?_))
              rw [hy_eq]
              funext u; apply Subtype.ext
              simp only [treeBranchPt, subEdgePt]
              by_cases hu0 : u = 0
              · simp only [hu0, ↓reduceIte, Icc.coe_zero]
              · simp only [hu0, ↓reduceIte, hbp, hba]
          · push Not at hex
            refine hxy (Subtype.ext (Prod.ext (hx1.trans hy1.symm) (funext fun a ↦ Subtype.ext ?_)))
            by_cases ha0 : a = 0
            · subst ha0; rw [isSubtreePoint_coord_zero hxsub, isSubtreePoint_coord_zero hysub]
            · by_cases hae : a = e
              · subst hae; exact heq_e
              · by_cases ha : a ∈ ancestors e
                · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨hae, ha⟩
                  have heq_u := dendrite_eq_of_strictAncestor hdx hdy hstrict
                    (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hx_pos)
                    (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
                  simpa only [unshift, Function.update_of_ne ha0] using heq_u
                · rw [hy_eq, subEdgePt_of_notMem m e _ _ _ ha]
                  exact le_antisymm (hex a ha) (x.val.2 a).property.1
      · -- Tip of edge `e` (`y.2 e = edgeLen e`): no geodesic from `x ≠ y` passes through `y`.
        have he_full : (y.val.2 e : ℝ) = edgeLen e :=
          le_antisymm (coord_le_len y e) (not_lt.1 hlt_len)
        have hconn : IsPreconnected ({y}ᶜ : Set (RigidAttachment K d)) := by
          let B : Set (RigidAttachment K d) := range (baseIncl (d := d))
          have hB : IsPreconnected B :=
            isPreconnected_range ((continuous_id.prodMk continuous_const).subtype_mk _)
          have hBsub : B ⊆ ({y}ᶜ : Set (RigidAttachment K d)) := by
            rintro _ ⟨k, rfl⟩ heq
            exact hy0 (congrArg (fun z : RigidAttachment K d ↦ z.val.2) heq.symm)
          refine isPreconnected_of_paths_to_set hB hBsub fun x hx ↦ ?_
          let γ : Path x (baseIncl x.val.1) :=
            { toFun := fun t ↦ attachGeodesic ((1 - (t : ℝ)) * subTotalLen x.val.2) x
              continuous_toFun := continuous_attachGeodesic.comp
                (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
                  continuous_const)
              source' := by simp only [Icc.coe_zero, sub_zero, one_mul, attachGeodesic_totalLen]
              target' := by simp only [Icc.coe_one, sub_self, zero_mul, attachGeodesic_zero] }
          refine ⟨baseIncl x.val.1, ⟨x.val.1, rfl⟩, γ, ?_⟩
          rintro _ ⟨t, rfl⟩ heq
          have hx1 : x.val.1 = d n :=
            (congrArg (fun z : RigidAttachment K d ↦ z.val.1) heq).trans hy1
          have hxe_ge : (y.val.2 e : ℝ) ≤ (x.val.2 e : ℝ) := by
            have := congrArg (fun z : RigidAttachment K d ↦ (z.val.2 e : ℝ)) heq
            exact this ▸ subGeodesic_le _ x.val.2 e
          have hxe_eq : (x.val.2 e : ℝ) = edgeLen e :=
            le_antisymm (coord_le_len x e) (he_full ▸ hxe_ge)
          have hx_pos : 0 < (x.val.2 e : ℝ) := hxe_eq.symm ▸ edgeLen_pos e
          have hxne0 : x.val.2 ≠ 0 := fun h ↦ by rw [h] at hx_pos; simp only [Pi.zero_apply,
              Icc.coe_zero, lt_self_iff_false] at hx_pos
          obtain ⟨m, _, hxsub⟩ := x.property.resolve_left hxne0
          have hmn : m = n := stemEdge_eq_of_ancestors
            (isSubtreePoint_stemEdge_mem_ancestors hxsub hx_pos) hanc
          subst hmn
          have hdx := isSubtreePoint_isDendritePoint_unshift hxsub
          refine hx (Subtype.ext (Prod.ext (hx1.trans hy1.symm) (funext fun a ↦ Subtype.ext ?_)))
          by_cases ha0 : a = 0
          · subst ha0; rw [isSubtreePoint_coord_zero hxsub, isSubtreePoint_coord_zero hysub]
          · by_cases hae : a = e
            · subst hae; exact hxe_eq.trans he_full.symm
            · by_cases ha : a ∈ ancestors e
              · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨hae, ha⟩
                have heq_u := dendrite_eq_of_strictAncestor hdx hdy hstrict
                  (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hx_pos)
                  (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
                simpa only [unshift, Function.update_of_ne ha0] using heq_u
              · rw [hy_eq, subEdgePt_of_notMem m e _ _ _ ha]
                by_contra hne_a
                have ha_pos : 0 < (x.val.2 a : ℝ) :=
                  lt_of_le_of_ne (x.val.2 a).property.1 (Ne.symm hne_a)
                rcases dendrite_support_comparable hdx (a := a) (b := e)
                    (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
                    (by simpa [unshift, Function.update_of_ne he0] using hx_pos) with h1 | h2
                · exact ha h1
                · have he_strict : e ∈ strictAncestors a :=
                    Finset.mem_erase.2 ⟨fun h ↦ ha (h ▸ mem_ancestors_self _), h2⟩
                  obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors he_strict
                  have hxc : 0 < (x.val.2 c : ℝ) := by
                    have := dendrite_pos_of_ancestor hdx hc
                      (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
                    simpa only [coe_pos, gt_iff_lt, unshift, Function.update_of_ne hc0] using this
                  have hc_ne_s : c ≠ stemEdge m := by
                    intro hEq; subst hEq; rw [parent_stemEdge] at hpc; exact he0 hpc.symm
                  have hpar := isSubtreePoint_parent_of_pos hxsub hc_ne_s hxc
                  rw [hpc, hxe_eq] at hpar
                  have hlt_a : attach c < edgeLen e := hpc ▸ attach_lt_parent hc0
                  linarith
        refine ⟨![{y}ᶜ, ∅], fun j ↦ by
          fin_cases j
          · exact hconn
          · exact isPreconnected_empty,
          by ext x; simp [Fin.exists_fin_two]⟩
    · push Not at hbdd
      have hconn := nonTreeBranchPt_complement_inf hy0 hy1 hysub hbdd
      refine ⟨![{y}ᶜ, ∅], fun j ↦ by
        fin_cases j
        · exact hconn
        · exact isPreconnected_empty,
        by ext x; simp [Fin.exists_fin_two]⟩

/-- The set of all subtree branch points `treeBranchPt d n k hk` is dense in `RigidAttachment K d`
whenever `range d` is dense in `K`. -/
private theorem dense_treeBranchPts (hd_dense : Dense (range d)) :
    Dense {x : RigidAttachment K d |
      ∃ (n k : ℕ) (hk : IsTreeBranch n k), x = treeBranchPt d n k hk} := by
  classical
  rw [dense_iff_inter_open]
  intro W hWo ⟨x, hxW⟩
  obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 hWo
  have hxO : x.val ∈ O := by
    have : x ∈ Subtype.val ⁻¹' O := hOpre.symm ▸ hxW
    exact this
  obtain ⟨U, V, hUo, hVo, hxU, hxV, hUVO⟩ := isOpen_prod_iff.1 hOo x.val.1 x.val.2 hxO
  obtain ⟨F, u, hu, hFsub⟩ := (isOpen_pi_iff.1 hVo) x.val.2 hxV
  have hball : ∀ m : F, ∃ r : ℝ, 0 < r ∧ Metric.ball (x.val.2 m.val) r ⊆ u m.val := fun m ↦
    Metric.mem_nhds_iff.1 ((hu m.val m.property).1.mem_nhds (hu m.val m.property).2)
  choose r hrpos hrsub using hball
  let radii : Finset ℝ := insert 1 (Finset.univ.image r)
  have hrne : radii.Nonempty := ⟨1, Finset.mem_insert_self _ _⟩
  let ε : ℝ := radii.min' hrne
  have hεpos : 0 < ε := by
    rw [Finset.lt_min'_iff]
    intro y hy
    rcases Finset.mem_insert.1 hy with rfl | hy'
    · exact zero_lt_one
    · obtain ⟨m, _, rfl⟩ := Finset.mem_image.1 hy'
      exact hrpos m
  have hclose : ∀ z : ℕ → I, (∀ m ∈ F, |(z m : ℝ) - (x.val.2 m : ℝ)| < ε) → z ∈ V := fun z hz ↦
    hFsub fun m hm ↦ by
      apply hrsub ⟨m, hm⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      exact lt_of_lt_of_le (hz m hm) (Finset.min'_le radii _
        (Finset.mem_insert_of_mem (Finset.mem_image_of_mem r (Finset.mem_univ _))))
  rcases eq_or_ne x.val.2 0 with hx0 | hxne
  · obtain ⟨k, hkU, n, rfl⟩ := hd_dense.inter_open_nonempty U hUo ⟨x.val.1, hxU⟩
    let lim : ℝ := min 1 (ε / edgeLen (stemEdge n))
    have hlim_pos : 0 < lim := lt_min zero_lt_one (div_pos hεpos (edgeLen_pos _))
    obtain ⟨s, hs0, hslt⟩ := exists_dyadic_btwn le_rfl hlim_pos (min_le_left _ _)
    let k_br : ℕ := Nat.pair (stemEdge n) s
    have hk_bp : branchParent k_br = stemEdge n := by simp only [branchParent, Nat.unpair_pair,
        k_br]
    have hk_bs : branchSlot k_br = s := by simp only [branchSlot, Nat.unpair_pair, k_br]
    have hk_tr : IsTreeBranch n k_br := by rw [IsTreeBranch, hk_bp]; exact mem_ancestors_self _
    let pt := treeBranchPt d n k_br hk_tr
    refine ⟨pt, ?_, n, k_br, hk_tr, rfl⟩
    rw [← hOpre]
    refine hUVO ⟨hkU, hclose pt.val.2 fun m _ ↦ ?_⟩
    rw [hx0]
    simp only [Pi.zero_apply, Set.Icc.coe_zero, sub_zero,
      abs_of_nonneg (pt.val.2 m).property.1]
    by_cases hm : m = stemEdge n
    · subst hm
      have hval : (pt.val.2 (stemEdge n) : ℝ) = branchAttach k_br := by
        rw [← hk_bp]
        change (subEdgePt n (branchParent k_br) (branchAttach k_br)
          (branchAttach_pos k_br).le (branchAttach_lt k_br).le (branchParent k_br) : ℝ) = _
        exact subEdgePt_self n _ (hk_bp ▸ stemEdge_ne_zero n) _ _ _
      rw [hval, branchAttach, hk_bp, hk_bs]
      have h1 : dyadic s < ε / edgeLen (stemEdge n) := lt_of_lt_of_le hslt (min_le_right _ _)
      exact (lt_div_iff₀ (edgeLen_pos _)).1 h1
    · have hnot : m ∉ ancestors (branchParent k_br) ∨ m = 0 := by
        rw [hk_bp, ancestors_stemEdge, Finset.mem_insert, Finset.mem_singleton]
        by_cases h0 : m = 0
        · exact Or.inr h0
        · exact Or.inl (by tauto)
      rcases hnot with hnot | rfl
      · change (subEdgePt n (branchParent k_br) (branchAttach k_br)
          (branchAttach_pos k_br).le (branchAttach_lt k_br).le m : ℝ) < ε
        rw [subEdgePt_of_notMem _ _ _ _ _ hnot]; exact hεpos
      · change (subEdgePt n (branchParent k_br) (branchAttach k_br)
          (branchAttach_pos k_br).le (branchAttach_lt k_br).le 0 : ℝ) < ε
        rw [subEdgePt_zero]; simpa only [Icc.coe_zero] using hεpos
  · obtain ⟨n, hx1, hsub⟩ := x.property.resolve_left hxne
    have hdx := isSubtreePoint_isDendritePoint_unshift hsub
    let Fpos : Finset ℕ := F.filter (fun m ↦ 0 < (x.val.2 m : ℝ))
    by_cases hFpos : Fpos.Nonempty
    · let e := Fpos.max' hFpos
      have he_mem : e ∈ Fpos := Fpos.max'_mem hFpos
      have he_pos : 0 < (x.val.2 e : ℝ) := (Finset.mem_filter.1 he_mem).2
      have he0 : e ≠ 0 := fun h ↦ by
        rw [h, isSubtreePoint_coord_zero hsub] at he_pos; simp only [Icc.coe_zero,
            lt_self_iff_false] at he_pos
      have hanc : stemEdge n ∈ ancestors e := isSubtreePoint_stemEdge_mem_ancestors hsub he_pos
      let lo : ℝ := max 0 (((x.val.2 e : ℝ) - ε) / edgeLen e)
      let hi : ℝ := min 1 (((x.val.2 e : ℝ) + ε) / edgeLen e)
      have hlohi : lo < hi := by
        have hle1 : (x.val.2 e : ℝ) / edgeLen e ≤ 1 :=
          (div_le_one (edgeLen_pos e)).2 (coord_le_len x e)
        have hpos_div : 0 < (x.val.2 e : ℝ) / edgeLen e := div_pos he_pos (edgeLen_pos e)
        have hstep : 0 < ε / edgeLen e := div_pos hεpos (edgeLen_pos e)
        simp only [lo, hi, max_lt_iff, lt_min_iff]
        refine ⟨⟨zero_lt_one, ?_⟩, ⟨?_, ?_⟩⟩
        · rw [sub_div]; linarith
        · rw [add_div]; linarith
        · rw [sub_div, add_div]; linarith
      obtain ⟨s, hs1, hs2⟩ := exists_dyadic_btwn (le_max_left _ _) hlohi (min_le_left _ _)
      let k_br : ℕ := Nat.pair e s
      have hk_bp : branchParent k_br = e := by simp only [branchParent, Nat.unpair_pair, k_br]
      have hk_bs : branchSlot k_br = s := by simp only [branchSlot, Nat.unpair_pair, k_br]
      have hk_tr : IsTreeBranch n k_br := by rw [IsTreeBranch, hk_bp]; exact hanc
      let pt := treeBranchPt d n k_br hk_tr
      refine ⟨pt, ?_, n, k_br, hk_tr, rfl⟩
      rw [← hOpre]
      have hdnU : d n ∈ U := hx1 ▸ hxU
      refine hUVO ⟨hdnU, hclose pt.val.2 fun m hmF ↦ ?_⟩
      by_cases hm0 : m = 0
      · subst hm0
        change |(subEdgePt n (branchParent k_br) (branchAttach k_br)
          (branchAttach_pos k_br).le (branchAttach_lt k_br).le 0 : ℝ) - (x.val.2 0 : ℝ)| < ε
        rw [subEdgePt_zero, isSubtreePoint_coord_zero hsub]
        simpa only [Icc.coe_zero, sub_self, abs_zero] using hεpos
      · by_cases hme : m = e
        · subst hme
          have hval : (pt.val.2 e : ℝ) = branchAttach k_br := by
            rw [← hk_bp]
            change (subEdgePt n (branchParent k_br) (branchAttach k_br)
              (branchAttach_pos k_br).le (branchAttach_lt k_br).le (branchParent k_br) : ℝ) = _
            exact subEdgePt_self n _ (hk_bp ▸ he0) _ _ _
          rw [hval, branchAttach, hk_bp, hk_bs, abs_lt]
          have h1 : ((x.val.2 e : ℝ) - ε) / edgeLen e < dyadic s :=
            lt_of_le_of_lt (le_max_right _ _) hs1
          have h2 : dyadic s < ((x.val.2 e : ℝ) + ε) / edgeLen e :=
            lt_of_lt_of_le hs2 (min_le_right _ _)
          have h1' : (x.val.2 e : ℝ) - ε < dyadic s * edgeLen e :=
            (div_lt_iff₀ (edgeLen_pos e)).1 h1
          have h2' : dyadic s * edgeLen e < (x.val.2 e : ℝ) + ε :=
            (lt_div_iff₀ (edgeLen_pos e)).1 h2
          constructor <;> linarith
        · by_cases hm_anc : m ∈ ancestors e
          · have hstrict : m ∈ strictAncestors e := Finset.mem_erase.2 ⟨hme, hm_anc⟩
            have hdb := isSubtreePoint_isDendritePoint_unshift
              (isSubtreePoint_subEdgePt hk_tr (branchAttach_pos k_br) (branchAttach_lt k_br).le)
            have hpt_e : (subEdgePt n (branchParent k_br) (branchAttach k_br)
                (branchAttach_pos k_br).le (branchAttach_lt k_br).le e : ℝ) =
                branchAttach k_br := by
              rw [← hk_bp]
              exact subEdgePt_self n _ (hk_bp ▸ he0) _ _ _
            have heq_u := dendrite_eq_of_strictAncestor hdb hdx hstrict
              (by simpa [unshift, Function.update_of_ne he0, hpt_e] using branchAttach_pos k_br)
              (by simpa [unshift, Function.update_of_ne he0] using he_pos)
            have heq_m : (pt.val.2 m : ℝ) = (x.val.2 m : ℝ) := by
              simpa [pt, treeBranchPt, unshift, Function.update_of_ne hm0] using heq_u
            rw [heq_m, sub_self, abs_zero]
            exact hεpos
          · have hpt_zero : (pt.val.2 m : ℝ) = 0 := by
              change (subEdgePt n (branchParent k_br) (branchAttach k_br)
                (branchAttach_pos k_br).le (branchAttach_lt k_br).le m : ℝ) = 0
              exact subEdgePt_of_notMem _ _ _ _ _ (hk_bp ▸ hm_anc)
            have hx_zero : (x.val.2 m : ℝ) = 0 := by
              by_contra hne_m
              have hm_pos : 0 < (x.val.2 m : ℝ) :=
                lt_of_le_of_ne (x.val.2 m).property.1 (Ne.symm hne_m)
              have hm_le : m ≤ e := Fpos.le_max' m (Finset.mem_filter.2 ⟨hmF, hm_pos⟩)
              rcases dendrite_support_comparable hdx (a := m) (b := e)
                  (by simpa only [unshift, Function.update_of_ne hm0, coe_pos] using hm_pos)
                  (by simpa [unshift, Function.update_of_ne he0] using he_pos) with h1 | h2
              · exact hm_anc h1
              · have := le_of_mem_ancestors h2
                exact hme (by omega)
            rw [hpt_zero, hx_zero, sub_self, abs_zero]
            exact hεpos
    · -- All coordinates of `x.val.2` on `F` are `0`.
      let lim : ℝ := min 1 (ε / edgeLen (stemEdge n))
      have hlim_pos : 0 < lim := lt_min zero_lt_one (div_pos hεpos (edgeLen_pos _))
      obtain ⟨s, _, hslt⟩ := exists_dyadic_btwn le_rfl hlim_pos (min_le_left _ _)
      let k_br : ℕ := Nat.pair (stemEdge n) s
      have hk_bp : branchParent k_br = stemEdge n := by simp only [branchParent, Nat.unpair_pair,
          k_br]
      have hk_bs : branchSlot k_br = s := by simp only [branchSlot, Nat.unpair_pair, k_br]
      have hk_tr : IsTreeBranch n k_br := by rw [IsTreeBranch, hk_bp]; exact mem_ancestors_self _
      let pt := treeBranchPt d n k_br hk_tr
      refine ⟨pt, ?_, n, k_br, hk_tr, rfl⟩
      rw [← hOpre]
      have hdnU : d n ∈ U := hx1 ▸ hxU
      refine hUVO ⟨hdnU, hclose pt.val.2 fun m hmF ↦ ?_⟩
      have hxm0 : (x.val.2 m : ℝ) = 0 := by
        by_contra hne_m
        have hm_pos : 0 < (x.val.2 m : ℝ) := lt_of_le_of_ne (x.val.2 m).property.1 (Ne.symm hne_m)
        exact hFpos ⟨m, Finset.mem_filter.2 ⟨hmF, hm_pos⟩⟩
      rw [hxm0, sub_zero, abs_of_nonneg (pt.val.2 m).property.1]
      by_cases hm : m = stemEdge n
      · subst hm
        have hval : (pt.val.2 (stemEdge n) : ℝ) = branchAttach k_br := by
          rw [← hk_bp]
          change (subEdgePt n (branchParent k_br) (branchAttach k_br)
            (branchAttach_pos k_br).le (branchAttach_lt k_br).le (branchParent k_br) : ℝ) = _
          exact subEdgePt_self n _ (hk_bp ▸ stemEdge_ne_zero n) _ _ _
        rw [hval, branchAttach, hk_bp, hk_bs]
        have h1 : dyadic s < ε / edgeLen (stemEdge n) := lt_of_lt_of_le hslt (min_le_right _ _)
        exact (lt_div_iff₀ (edgeLen_pos _)).1 h1
      · by_cases hm0 : m = 0
        · subst hm0
          change (subEdgePt n (branchParent k_br) (branchAttach k_br)
            (branchAttach_pos k_br).le (branchAttach_lt k_br).le 0 : ℝ) < ε
          rw [subEdgePt_zero]; simpa only [Icc.coe_zero] using hεpos
        · have hnot : m ∉ ancestors (branchParent k_br) := by
            rw [hk_bp, ancestors_stemEdge, Finset.mem_insert, Finset.mem_singleton]
            tauto
          change (subEdgePt n (branchParent k_br) (branchAttach k_br)
            (branchAttach_pos k_br).le (branchAttach_lt k_br).le m : ℝ) < ε
          rw [subEdgePt_of_notMem _ _ _ _ _ hnot]; exact hεpos

/-- **General Rigidity Theorem**: `RigidAttachment K d` is rigid whenever `K` is connected
Hausdorff with connected point-complements and `d : ℕ → K` is injective with dense range. -/
theorem rigidSpace [T2Space K] [PreconnectedSpace K]
    (hKpunct : ∀ k : K, IsPreconnected ({k}ᶜ : Set K))
    (hd_inj : Injective d) (hd_dense : Dense (range d)) :
    RigidSpace (RigidAttachment K d) := by
  refine ⟨fun h ↦ ?_⟩
  have hfix : ∀ (n k : ℕ) (hk : IsTreeBranch n k),
      h (treeBranchPt d n k hk) = treeBranchPt d n k hk := fun n k hk ↦ by
    obtain ⟨Uk, hUko, hUkne, hUkdisj, hUkconn, hUkcov⟩ :=
      treeBranchPt_complement_partition (d := d) hk
    let U' : Fin (k + 3) → Set ({h (treeBranchPt d n k hk)}ᶜ : Set (RigidAttachment K d)) :=
      fun i ↦ Subtype.val ⁻¹' (h '' Uk i)
    have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
      (h.isOpenMap _ (hUko i)).preimage continuous_subtypeVal
    have hU'ne : ∀ i, (U' i).Nonempty := fun i ↦ by
      obtain ⟨x, hxU⟩ := hUkne i
      have hxne : x ≠ treeBranchPt d n k hk := by
        have hxmem : x ∈ ({treeBranchPt d n k hk}ᶜ : Set (RigidAttachment K d)) :=
          hUkcov ▸ mem_iUnion.2 ⟨i, hxU⟩
        exact hxmem
      exact ⟨⟨h x, fun heq ↦ hxne (h.injective heq)⟩, x, hxU, rfl⟩
    have hU'disj : Pairwise (Disjoint on U') := fun i₁ i₂ hne ↦ by
      refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
      obtain ⟨x₁, hx₁, heq₁⟩ := hy₁
      obtain ⟨x₂, hx₂, heq₂⟩ := hy₂
      have hx : x₁ = x₂ := h.injective (heq₁.trans heq₂.symm)
      exact Set.disjoint_left.1 (hUkdisj hne) hx₁ (hx ▸ hx₂)
    have hU'cov : (⋃ i, U' i) = univ := by
      ext ⟨y, hy⟩
      simp only [U', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
      have hpre : h.symm y ∈ ({treeBranchPt d n k hk}ᶜ : Set (RigidAttachment K d)) := fun heq ↦
        hy (by simpa only [mem_singleton_iff, Homeomorph.apply_symm_apply] using congrArg h heq)
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hUkcov.symm ▸ hpre)
      exact ⟨i, h.symm y, hi, h.apply_symm_apply y⟩
    have hmem : ∃ (n' k' : ℕ) (hk' : IsTreeBranch n' k'),
        h (treeBranchPt d n k hk) = treeBranchPt d n' k' hk' := by
      by_contra hnot
      push Not at hnot
      obtain ⟨V, hVconn, hVcov⟩ := nonTreeBranchPt_complement_le_two hKpunct hd_inj hnot
      let V' : Fin 2 → Set ({h (treeBranchPt d n k hk)}ᶜ : Set (RigidAttachment K d)) :=
        fun j ↦ Subtype.val ⁻¹' V j
      have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
        rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
        have himg : Subtype.val '' V' j = V j := by
          rw [image_preimage_eq_inter_range, Subtype.range_coe]
          exact inter_eq_left.2 (hVcov ▸ subset_iUnion V j)
        rw [himg]; exact hVconn j
      have hV'cov : (⋃ j, V' j) = univ := by
        ext ⟨y, hy⟩
        simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
        exact mem_iUnion.1 (hVcov.symm ▸ hy)
      have hle := card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
        V' hV'c hV'cov
      omega
    obtain ⟨n', k', hk', hEq⟩ := hmem
    have hle1 : k + 3 ≤ k' + 3 := by
      obtain ⟨Vk', -, -, -, hVk'conn, hVk'cov⟩ :=
        treeBranchPt_complement_partition (d := d) hk'
      let V' : Fin (k' + 3) → Set ({h (treeBranchPt d n k hk)}ᶜ : Set (RigidAttachment K d)) :=
        fun j ↦ Subtype.val ⁻¹' Vk' j
      have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
        rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
        have himg : Subtype.val '' V' j = Vk' j := by
          rw [image_preimage_eq_inter_range, Subtype.range_coe, hEq]
          exact inter_eq_left.2 (hVk'cov ▸ subset_iUnion Vk' j)
        rw [himg]; exact hVk'conn j
      have hV'cov : (⋃ j, V' j) = univ := by
        ext ⟨y, hy⟩
        simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
        rw [hEq] at hy
        exact mem_iUnion.1 (hVk'cov.symm ▸ hy)
      exact card_le_of_open_disjoint_and_preconnected_cover U' hU'o hU'ne hU'disj hU'cov
        V' hV'c hV'cov
    have hle2 : k' + 3 ≤ k + 3 := by
      obtain ⟨Uk', hUk'o, hUk'ne, hUk'disj, -, hUk'cov⟩ :=
        treeBranchPt_complement_partition (d := d) hk'
      let U'' : Fin (k' + 3) → Set ({treeBranchPt d n k hk}ᶜ : Set (RigidAttachment K d)) :=
        fun i ↦ Subtype.val ⁻¹' (h.symm '' Uk' i)
      have hU''o : ∀ i, IsOpen (U'' i) := fun i ↦
        (h.symm.isOpenMap _ (hUk'o i)).preimage continuous_subtypeVal
      have hU''ne : ∀ i, (U'' i).Nonempty := fun i ↦ by
        obtain ⟨x, hxU⟩ := hUk'ne i
        have hxne : x ≠ treeBranchPt d n' k' hk' := by
          have hxmem : x ∈ ({treeBranchPt d n' k' hk'}ᶜ : Set (RigidAttachment K d)) :=
            hUk'cov ▸ mem_iUnion.2 ⟨i, hxU⟩
          exact hxmem
        refine ⟨⟨h.symm x, fun heq ↦ hxne ?_⟩, x, hxU, rfl⟩
        have := congrArg h heq
        simpa only [Homeomorph.apply_symm_apply, hEq] using this
      have hU''disj : Pairwise (Disjoint on U'') := fun i₁ i₂ hne ↦ by
        refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
        obtain ⟨x₁, hx₁, heq₁⟩ := hy₁
        obtain ⟨x₂, hx₂, heq₂⟩ := hy₂
        have hx : x₁ = x₂ := h.symm.injective (heq₁.trans heq₂.symm)
        exact Set.disjoint_left.1 (hUk'disj hne) hx₁ (hx ▸ hx₂)
      have hU''cov : (⋃ i, U'' i) = univ := by
        ext ⟨y, hy⟩
        simp only [U'', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
        have hpre : h y ∈ ({treeBranchPt d n' k' hk'}ᶜ : Set (RigidAttachment K d)) := fun heq ↦
          hy (h.injective (heq.trans hEq.symm))
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hUk'cov.symm ▸ hpre)
        exact ⟨i, h y, hi, h.symm_apply_apply y⟩
      let V'' : Fin (k + 3) → Set ({treeBranchPt d n k hk}ᶜ : Set (RigidAttachment K d)) :=
        fun j ↦ Subtype.val ⁻¹' Uk j
      have hV''c : ∀ j, IsPreconnected (V'' j) := fun j ↦ by
        rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
        have himg : Subtype.val '' V'' j = Uk j := by
          rw [image_preimage_eq_inter_range, Subtype.range_coe]
          exact inter_eq_left.2 (hUkcov ▸ subset_iUnion Uk j)
        rw [himg]; exact hUkconn j
      have hV''cov : (⋃ j, V'' j) = univ := by
        ext ⟨y, hy⟩
        simp only [V'', mem_iUnion, mem_preimage, mem_univ, iff_true]
        exact mem_iUnion.1 (hUkcov.symm ▸ hy)
      exact card_le_of_open_disjoint_and_preconnected_cover U'' hU''o hU''ne hU''disj hU''cov
        V'' hV''c hV''cov
    have hkeq : k = k' := by omega
    subst hkeq
    have hneq : n = n' := stemEdge_eq_of_ancestors hk hk'
    subst hneq
    exact hEq
  apply Homeomorph.ext
  intro x
  exact congrFun (Continuous.ext_on (dense_treeBranchPts hd_dense) h.continuous continuous_id
    (fun _ ⟨n, k, hk, heq⟩ ↦ heq ▸ hfix n k hk)) x

/-! ### Shared negative-property transfers for `RigidAttachment K d` -/

/-- `RigidAttachment K d` has no isolated points whenever `K` is contractible and `T₂`. -/
theorem not_hasIsolatedPoint [T2Space K] [ContractibleSpace K] :
    ¬HasIsolatedPoint (RigidAttachment K d) := by
  have _ : PreconnectedSpace (RigidAttachment K d) := preconnectedSpace
  have _ : Nontrivial (RigidAttachment K d) := nontrivial
  rintro ⟨x, hxo⟩
  have hcl : IsClopen ({x} : Set (RigidAttachment K d)) := ⟨isClosed_singleton, hxo⟩
  have huniv : ({x} : Set (RigidAttachment K d)) = univ := hcl.eq_univ (singleton_nonempty x)
  obtain ⟨a, b, hab⟩ := exists_pair_ne (RigidAttachment K d)
  exact hab ((mem_singleton_iff.1 (huniv ▸ mem_univ a)).trans
    (mem_singleton_iff.1 (huniv ▸ mem_univ b)).symm)

/-- `RigidAttachment K d` is not punctiform whenever `K` is contractible. -/
theorem not_punctiformSpace [ContractibleSpace K] : ¬PunctiformSpace (RigidAttachment K d) := by
  rintro ⟨h⟩
  have _ : PathPreconnectedSpace (RigidAttachment K d) := pathPreconnectedSpace
  have _ : Nontrivial (RigidAttachment K d) := nontrivial
  obtain ⟨a, b, hab⟩ := exists_pair_ne (RigidAttachment K d)
  obtain ⟨γ⟩ := PathPreconnectedSpace.joined a b
  exact hab (h _ (isCompact_range γ.continuous) (isPreconnected_range γ.continuous)
    ⟨0, γ.source⟩ ⟨1, γ.target⟩)

/-- `RigidAttachment K d` is not totally path-disconnected whenever `K` is contractible. -/
theorem not_totallyPathDisconnectedSpace [ContractibleSpace K] :
    ¬TotallyPathDisconnectedSpace (RigidAttachment K d) := by
  intro _
  have _ : PathPreconnectedSpace (RigidAttachment K d) := pathPreconnectedSpace
  have _ : Nontrivial (RigidAttachment K d) := nontrivial
  obtain ⟨a, b, hab⟩ := exists_pair_ne (RigidAttachment K d)
  exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))

/-- `RigidAttachment K d` is not totally disconnected whenever `K` is contractible. -/
theorem not_totallyDisconnectedSpace [ContractibleSpace K] :
    ¬TotallyDisconnectedSpace (RigidAttachment K d) := fun _ ↦
  not_punctiformSpace (d := d) PolishSpaces.totallyDisconnected_punctiform

/-- `RigidAttachment K d` is not totally separated whenever `K` is contractible. -/
theorem not_totallySeparatedSpace [ContractibleSpace K] :
    ¬TotallySeparatedSpace (RigidAttachment K d) := fun _ ↦
  not_totallyDisconnectedSpace (d := d) inferInstance

/-- `RigidAttachment K d` is not zero-dimensional whenever `K` is `T₂` and contractible. -/
theorem not_zeroDimensionalSpace [T2Space K] [ContractibleSpace K] :
    ¬ZeroDimensionalSpace (RigidAttachment K d) := fun _ ↦
  not_totallyDisconnectedSpace (d := d) inferInstance

/-- `RigidAttachment K d` is not biconnected whenever `K` is `T₂` and contractible. -/
theorem not_biconnectedSpace [T2Space K] [ContractibleSpace K] :
    ¬BiconnectedSpace (RigidAttachment K d) := fun _ ↦
  not_punctiformSpace (d := d) PolishSpaces.biconnected_t2_punctiform

/-- `RigidAttachment K d` is not discrete whenever `K` is `T₂` and contractible. -/
theorem not_discreteTopology [T2Space K] [ContractibleSpace K] :
    ¬DiscreteTopology (RigidAttachment K d) := fun _ ↦
  not_totallyDisconnectedSpace (d := d) inferInstance

/-- `RigidAttachment K d` is not scattered whenever `K` is `T₂` and `RigidSpace` holds. -/
theorem not_scatteredSpace [T2Space K] [RigidSpace (RigidAttachment K d)] :
    ¬ScatteredSpace (RigidAttachment K d) := by
  have _ : Nontrivial (RigidAttachment K d) := nontrivial
  intro _
  exact not_subsingleton (RigidAttachment K d) PolishSpaces.scattered_t1_rigid_subsingleton

/-- `RigidAttachment K d` has no countable dispersion set whenever `K` has none. -/
theorem not_hasCountableDispersionSet (hK : ¬HasCountableDispersionSet K) :
    ¬HasCountableDispersionSet (RigidAttachment K d) := by
  intro h
  apply hK
  obtain ⟨D, hDc, hDtd⟩ := h.exists_set
  have hinj : Injective (baseIncl (d := d)) := isClosedEmbedding_baseIncl.injective
  refine ⟨baseIncl ⁻¹' D, hDc.preimage hinj, fun s hs hsc a ha b hb ↦ ?_⟩
  have himg : baseIncl (d := d) '' s ⊆ Dᶜ := by rintro _ ⟨x, hx, rfl⟩; exact hs hx
  exact hinj (hDtd _ himg (hsc.image _ isClosedEmbedding_baseIncl.continuous.continuousOn)
    ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- `RigidAttachment K d` has no dispersion point whenever `K` has no countable dispersion set. -/
theorem not_hasDispersionPoint (hK : ¬HasCountableDispersionSet K) :
    ¬HasDispersionPoint (RigidAttachment K d) := fun _ ↦
  not_hasCountableDispersionSet (d := d) hK
    PolishSpaces.hasDispersionPoint_hasCountableDispersionSet

/-- `RigidAttachment K d` does not embed into `ℝ` whenever `K` has no countable dispersion set. -/
theorem not_embeddableInRealLine (hK : ¬HasCountableDispersionSet K) :
    ¬EmbeddableInRealLine (RigidAttachment K d) := fun _ ↦
  not_hasCountableDispersionSet (d := d) hK
    PolishSpaces.embeddableInRealLine_hasCountableDispersionSet

/-- `RigidAttachment K d` is not linearly orderable whenever `K` is second-countable and has no
countable dispersion set. -/
theorem not_linearlyOrderable [SecondCountableTopology K] (hK : ¬HasCountableDispersionSet K) :
    ¬∃ o : LinearOrder (RigidAttachment K d),
      @OrderTopology (RigidAttachment K d) _ o.toPreorder := fun hord ↦ by
  have _ : SecondCountableTopology (RigidAttachment K d) := secondCountableTopology
  exact not_embeddableInRealLine (d := d) hK
    (PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine hord)

/-- `RigidAttachment K d` is not homogeneous whenever it is rigid. -/
theorem not_homogeneousSpace [RigidSpace (RigidAttachment K d)] :
    ¬HomogeneousSpace (RigidAttachment K d) := by
  have _ : Nontrivial (RigidAttachment K d) := nontrivial
  intro _
  exact not_subsingleton (RigidAttachment K d) PolishSpaces.homogeneous_rigid_subsingleton

/-- `RigidAttachment K d` is not bihomogeneous whenever it is rigid. -/
theorem not_bihomogeneousSpace [RigidSpace (RigidAttachment K d)] :
    ¬BihomogeneousSpace (RigidAttachment K d) := fun _ ↦
  not_homogeneousSpace (K := K) (d := d) PolishSpaces.bihomogeneous_homogeneous

/-- `RigidAttachment K d` is not countable dense homogeneous whenever `K` is `T₂` second-countable
and `RigidAttachment K d` is rigid. -/
theorem not_countableDenseHomogeneousSpace [T2Space K] [SecondCountableTopology K]
    [RigidSpace (RigidAttachment K d)] : ¬CountableDenseHomogeneousSpace (RigidAttachment K d) := by
  have _ : SeparableSpace (RigidAttachment K d) := separableSpace
  have _ : Nontrivial (RigidAttachment K d) := nontrivial
  intro _
  exact not_subsingleton (RigidAttachment K d)
    PolishSpaces.countableDenseHomogeneous_rigid_t1_separable_subsingleton

/-- `RigidAttachment K d` does not admit a topological group structure whenever it is rigid. -/
theorem not_admitsTopologicalGroupStructure [RigidSpace (RigidAttachment K d)] :
    ¬AdmitsTopologicalGroupStructure (RigidAttachment K d) := fun _ ↦
  not_bihomogeneousSpace (K := K) (d := d)
    PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

end RigidAttachment

/-! ### Pairwise non-homeomorphic compact connected rigid dendrite subtrees `RigidSubtree n` -/

/-- The `n`-th zero-shifted rigid dendrite subtree as a standalone compact metrizable connected
rigid space. Distinct indices `m ≠ n` yield non-homeomorphic spaces. -/
abbrev RigidSubtree (n : ℕ) : Type := {z : ℕ → I // IsSubtreePoint n z}

namespace RigidSubtree

open RigidAttachmentsConstruction RigidAttachment

/-- The root point `0` of `RigidSubtree n`. -/
def root (n : ℕ) : RigidSubtree n := ⟨0, Or.inl rfl⟩

/-- The tip of the stem edge of `RigidSubtree n`. -/
private def stemTip (n : ℕ) : RigidSubtree n :=
  ⟨subEdgePt n (stemEdge n) (edgeLen (stemEdge n)) (edgeLen_pos _).le le_rfl,
    isSubtreePoint_subEdgePt (mem_ancestors_self _) (edgeLen_pos _) le_rfl⟩

/-- `RigidSubtree n` is compact. -/
instance compactSpace (n : ℕ) : CompactSpace (RigidSubtree n) :=
  isCompact_iff_compactSpace.mp (isClosed_isSubtreePoint n).isCompact

/-- `RigidSubtree n` is nonempty. -/
instance nonempty (n : ℕ) : Nonempty (RigidSubtree n) := ⟨root n⟩

/-- `RigidSubtree n` is nontrivial. -/
instance nontrivial (n : ℕ) : Nontrivial (RigidSubtree n) := by
  refine ⟨⟨root n, stemTip n, fun h ↦ ?_⟩⟩
  have hval := congrArg (fun x : RigidSubtree n ↦ (x.val (stemEdge n) : ℝ)) h
  change (0 : ℝ) = (subEdgePt n (stemEdge n) (edgeLen (stemEdge n))
    (edgeLen_pos _).le le_rfl (stemEdge n) : ℝ) at hval
  rw [subEdgePt_self n _ (stemEdge_ne_zero n)] at hval
  exact (edgeLen_pos (stemEdge n)).ne hval

private def subtreeGeodesic {n : ℕ} (s : ℝ) (x : RigidSubtree n) : RigidSubtree n :=
  ⟨subGeodesic s x.val, subGeodesic_isSubtreePoint x.property s⟩

private theorem continuous_subtreeGeodesic {n : ℕ} :
    Continuous (fun p : ℝ × RigidSubtree n ↦ subtreeGeodesic p.1 p.2) :=
  Continuous.subtype_mk
    (continuous_subGeodesic.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))) _

private theorem subtreeGeodesic_zero {n : ℕ} (x : RigidSubtree n) :
    subtreeGeodesic 0 x = root n :=
  Subtype.ext (subGeodesic_zero_param x.val)

private theorem subtreeGeodesic_totalLen {n : ℕ} (x : RigidSubtree n) :
    subtreeGeodesic (subTotalLen x.val) x = x :=
  Subtype.ext (subGeodesic_totalLen x.property)

/-- `RigidSubtree n` is connected. -/
instance connectedSpace (n : ℕ) : ConnectedSpace (RigidSubtree n) := by
  refine { isPreconnected_univ := ?_, toNonempty := inferInstance }
  refine isPreconnected_of_paths_to_set isPreconnected_singleton
    (singleton_subset_iff.2 (mem_univ (root n))) fun x _ ↦ ?_
  let γ : Path x (root n) :=
    { toFun := fun t ↦ subtreeGeodesic ((1 - (t : ℝ)) * subTotalLen x.val) x
      continuous_toFun := continuous_subtreeGeodesic.comp
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
          continuous_const)
      source' := by simp only [Icc.coe_zero, sub_zero, one_mul, subtreeGeodesic_totalLen]
      target' := by simp only [Icc.coe_one, sub_self, zero_mul, subtreeGeodesic_zero] }
  exact ⟨root n, rfl, γ, fun _ _ ↦ mem_univ _⟩

private def subBranchPt (n k : ℕ) (hk : IsTreeBranch n k) : RigidSubtree n :=
  ⟨subEdgePt n (branchParent k) (branchAttach k) (branchAttach_pos k).le (branchAttach_lt k).le,
    isSubtreePoint_subEdgePt hk (branchAttach_pos k) (branchAttach_lt k).le⟩

private theorem isPreconnected_upper {n e : ℕ} (hanc : stemEdge n ∈ ancestors e)
    {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c < edgeLen e) :
    IsPreconnected {x : RigidSubtree n | c < (x.val e : ℝ)} := by
  have he0 : e ≠ 0 := by
    rintro rfl
    simp only [ancestors, ↓reduceDIte, Finset.mem_singleton] at hanc
    exact stemEdge_ne_zero n hanc
  let tip : RigidSubtree n :=
    ⟨subEdgePt n e (edgeLen e) (edgeLen_pos e).le le_rfl,
      isSubtreePoint_subEdgePt hanc (edgeLen_pos e) le_rfl⟩
  have htip : tip ∈ {x : RigidSubtree n | c < (x.val e : ℝ)} := by
    change c < (subEdgePt n e (edgeLen e) (edgeLen_pos e).le le_rfl e : ℝ)
    rw [subEdgePt_self n e he0]
    exact hc1
  refine isPreconnected_of_paths_to_set isPreconnected_singleton (singleton_subset_iff.2 htip) ?_
  intro x hx
  have hpos : 0 < (x.val e : ℝ) := lt_of_le_of_lt hc0 hx
  have hle_e : (x.val e : ℝ) ≤ edgeLen e := isSubtreePoint_le_len x.property e
  let xe : RigidSubtree n :=
    ⟨subEdgePt n e (x.val e : ℝ) (x.val e).property.1 hle_e,
      isSubtreePoint_subEdgePt hanc hpos hle_e⟩
  have hle_tot : subPrefixLen e x.val + (x.val e : ℝ) ≤ subTotalLen x.val := by
    have hsum : Summable (fun a : ℕ ↦ (x.val a : ℝ)) :=
      Summable.of_nonneg_of_le (fun a ↦ (x.val a).property.1) (isSubtreePoint_le_len x.property)
        summable_edgeLen
    have heq : subPrefixLen e x.val + (x.val e : ℝ) = ∑ a ∈ ancestors e, (x.val a : ℝ) := by
      unfold subPrefixLen strictAncestors
      rw [add_comm, Finset.add_sum_erase (ancestors e) (fun a ↦ (x.val a : ℝ))
        (mem_ancestors_self e)]
    rw [heq]
    exact hsum.sum_le_tsum (ancestors e) (fun a _ ↦ (x.val a).property.1)
  let γ1 : Path x xe :=
    { toFun := fun t ↦ subtreeGeodesic ((1 - (t : ℝ)) * subTotalLen x.val +
        (t : ℝ) * (subPrefixLen e x.val + (x.val e : ℝ))) x
      continuous_toFun := continuous_subtreeGeodesic.comp
        ((by fun_prop : Continuous fun t : I ↦ (1 - (t : ℝ)) * subTotalLen x.val +
          (t : ℝ) * (subPrefixLen e x.val + (x.val e : ℝ))).prodMk continuous_const)
      source' := by simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero,
          subtreeGeodesic_totalLen]
      target' := Subtype.ext
        (by simpa [subtreeGeodesic, xe] using subGeodesic_at_edge x.property hpos) }
  let γ2 : Path xe tip :=
    { toFun := fun t ↦
        ⟨subEdgePt n e ((1 - (t : ℝ)) * (x.val e : ℝ) + (t : ℝ) * edgeLen e)
          (by nlinarith [t.property.1, t.property.2, (x.val e).property.1, (edgeLen_pos e).le])
          (by nlinarith [t.property.1, t.property.2, hle_e]),
          isSubtreePoint_subEdgePt hanc
            (lt_convex_comb t.property.1 t.property.2 hpos (edgeLen_pos e))
            (by nlinarith [t.property.1, t.property.2, hle_e])⟩
      continuous_toFun :=
        (continuous_subEdgeSegment n e (x.val e).property.1 hle_e
          (edgeLen_pos e).le le_rfl).subtype_mk _
      source' := by
        apply Subtype.ext; funext a; apply Subtype.ext
        simp only [xe, subEdgePt]; by_cases ha0 : a = 0 <;> simp [ha0]
      target' := by
        apply Subtype.ext; funext a; apply Subtype.ext
        simp only [tip, subEdgePt]; by_cases ha0 : a = 0 <;> simp [ha0] }
  have hγ2 : ∀ s : I, c < ((γ2 s).val e : ℝ) := fun s ↦ by
    have hval : ((γ2 s).val e : ℝ) = (1 - (s : ℝ)) * (x.val e : ℝ) + (s : ℝ) * edgeLen e :=
      subEdgePt_self n e he0 _
        (by nlinarith [s.property.1, s.property.2, (x.val e).property.1, (edgeLen_pos e).le])
        (by nlinarith [s.property.1, s.property.2, hle_e])
    rw [hval]
    exact lt_convex_comb s.property.1 s.property.2 hx hc1
  refine ⟨tip, rfl, γ1.trans γ2, ?_⟩
  rintro _ ⟨t, rfl⟩
  simp only [Path.trans_apply]
  split_ifs with ht
  · change c < (subGeodesic _ x.val e : ℝ)
    rw [subGeodesic_eq_of_ge (by nlinarith [t.property.1, t.property.2, hle_tot])]
    exact hx
  · exact hγ2 _

private theorem isPreconnected_lower {n : ℕ} (e : ℕ) {c : ℝ} (hc : 0 < c) :
    IsPreconnected {x : RigidSubtree n | (x.val e : ℝ) < c} := by
  have hroot : root n ∈ {x : RigidSubtree n | (x.val e : ℝ) < c} := by
    simpa only [root, mem_ofPred_eq, Pi.zero_apply, Icc.coe_zero] using hc
  refine isPreconnected_of_paths_to_set isPreconnected_singleton (singleton_subset_iff.2 hroot) ?_
  intro x hx
  let γ : Path x (root n) :=
    { toFun := fun t ↦ subtreeGeodesic ((1 - (t : ℝ)) * subTotalLen x.val) x
      continuous_toFun := continuous_subtreeGeodesic.comp
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
          continuous_const)
      source' := by simp only [Icc.coe_zero, sub_zero, one_mul, subtreeGeodesic_totalLen]
      target' := by simp only [Icc.coe_one, sub_self, zero_mul, subtreeGeodesic_zero] }
  refine ⟨root n, rfl, γ, ?_⟩
  rintro _ ⟨t, rfl⟩
  exact lt_of_le_of_lt (subGeodesic_le _ x.val e) hx

private theorem branchPt_complement_partition {n k : ℕ} (hk : IsTreeBranch n k) :
    ∃ U : Fin (k + 3) → Set (RigidSubtree n),
      (∀ i, IsOpen (U i)) ∧
      (∀ i, (U i).Nonempty) ∧
      Pairwise (Disjoint on U) ∧
      (∀ i, IsPreconnected (U i)) ∧
      (⋃ i, U i) = {subBranchPt n k hk}ᶜ := by
  let p := branchParent k
  let a := branchAttach k
  have hp0 : p ≠ 0 := branchParent_ne_zero_of_isTreeBranch hk
  let U : Fin (k + 3) → Set (RigidSubtree n) := fun i ↦
    if h0 : i.val = 0 then {x | (x.val p : ℝ) < a}
    else if h1 : i.val = 1 then {x | a < (x.val p : ℝ)}
    else {x | 0 < (x.val (childEdge k ⟨i.val - 2, by omega⟩) : ℝ)}
  refine ⟨U, ?_, ?_, ?_, ?_, ?_⟩
  · intro i
    have hcoord : ∀ j : ℕ, Continuous (fun x : RigidSubtree n ↦ (x.val j : ℝ)) := fun j ↦
      continuous_subtypeVal.comp ((continuous_apply j).comp continuous_subtypeVal)
    dsimp only [U]; split_ifs
    · exact isOpen_Iio.preimage (hcoord p)
    · exact isOpen_Ioi.preimage (hcoord p)
    · exact isOpen_Ioi.preimage (hcoord _)
  · intro i
    dsimp only [U]; split_ifs with h0 h1
    · exact ⟨root n, by simpa [root] using branchAttach_pos k⟩
    · refine ⟨⟨subEdgePt n p (edgeLen p) (edgeLen_pos p).le le_rfl,
        isSubtreePoint_subEdgePt hk (edgeLen_pos p) le_rfl⟩, ?_⟩
      change a < (subEdgePt n p (edgeLen p) (edgeLen_pos p).le le_rfl p : ℝ)
      rw [subEdgePt_self n p hp0]; exact branchAttach_lt k
    · let c := childEdge k ⟨i.val - 2, by omega⟩
      have hc0 : c ≠ 0 := childEdge_ne_zero _ _
      have hanc_c : stemEdge n ∈ ancestors c := by
        rw [ancestors, dite_eq_right hc0, parent_childEdge]
        exact Finset.mem_insert_of_mem hk
      refine ⟨⟨subEdgePt n c (edgeLen c) (edgeLen_pos c).le le_rfl,
        isSubtreePoint_subEdgePt hanc_c (edgeLen_pos c) le_rfl⟩, ?_⟩
      change 0 < (subEdgePt n c (edgeLen c) (edgeLen_pos c).le le_rfl c : ℝ)
      rw [subEdgePt_self n c hc0]; exact edgeLen_pos c
  · intro i₁ i₂ hne
    refine Set.disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
    dsimp only [U] at hx₁ hx₂
    have hpar_c : ∀ (j : Fin (k + 1)), 0 < (x.val (childEdge k j) : ℝ) → (x.val p : ℝ) = a := by
      intro j hxj
      have hc_ne_s : childEdge k j ≠ stemEdge n := by
        intro hEq
        have := parent_childEdge k j
        rw [hEq, parent_stemEdge] at this
        exact hp0 this.symm
      have hpar := isSubtreePoint_parent_of_pos x.property hc_ne_s hxj
      simpa only [parent_childEdge, attach_childEdge] using hpar
    by_cases h10 : i₁.val = 0
    · simp only [h10, ↓reduceDIte] at hx₁
      by_cases h20 : i₂.val = 0
      · exact hne (Fin.ext (by omega))
      · by_cases h21 : i₂.val = 1
        · simp only [h21, one_ne_zero, ↓reduceDIte] at hx₂
          exact lt_asymm (mem_ofPred_eq.mp hx₁) (mem_ofPred_eq.mp hx₂)
        · simp only [h20, h21, ↓reduceDIte] at hx₂; exact ne_of_lt hx₁ (hpar_c _ hx₂)
    · by_cases h11 : i₁.val = 1
      · simp only [h11, one_ne_zero, ↓reduceDIte] at hx₁
        by_cases h20 : i₂.val = 0
        · simp only [h20, ↓reduceDIte] at hx₂
          exact lt_asymm (mem_ofPred_eq.mp hx₂) (mem_ofPred_eq.mp hx₁)
        · by_cases h21 : i₂.val = 1
          · exact hne (Fin.ext (by omega))
          · simp only [h20, h21, ↓reduceDIte] at hx₂; exact ne_of_gt hx₁ (hpar_c _ hx₂)
      · simp only [h10, h11, ↓reduceDIte] at hx₁
        by_cases h20 : i₂.val = 0
        · simp only [h20, ↓reduceDIte] at hx₂; exact ne_of_lt hx₂ (hpar_c _ hx₁)
        · by_cases h21 : i₂.val = 1
          · simp only [h21, one_ne_zero, ↓reduceDIte] at hx₂; exact ne_of_gt hx₂ (hpar_c _ hx₁)
          · simp only [h20, h21, ↓reduceDIte] at hx₂
            have hjne : (⟨i₁.val - 2, by omega⟩ : Fin (k + 1)) ≠ ⟨i₂.val - 2, by omega⟩ := fun h ↦
              hne (Fin.ext (by have := congrArg Fin.val h; dsimp only at this; omega))
            have hce_ne : childEdge k ⟨i₁.val - 2, by omega⟩ ≠
                childEdge k ⟨i₂.val - 2, by omega⟩ := fun h ↦ hjne (childEdge_injective k h)
            rcases isSubtreePoint_disjoint_siblings x.property
              (childEdge_ne_zero _ _) (childEdge_ne_zero _ _) hce_ne
              (by rw [parent_childEdge, parent_childEdge]) with h0 | h0
            · exact (ne_of_gt hx₁) h0
            · exact (ne_of_gt hx₂) h0
  · intro i
    dsimp only [U]; split_ifs with h0 h1
    · exact isPreconnected_lower p (branchAttach_pos k)
    · exact isPreconnected_upper hk (branchAttach_pos k).le (branchAttach_lt k)
    · let c := childEdge k ⟨i.val - 2, by omega⟩
      have hc0 : c ≠ 0 := childEdge_ne_zero _ _
      have hanc_c : stemEdge n ∈ ancestors c := by
        rw [ancestors, dite_eq_right hc0, parent_childEdge]
        exact Finset.mem_insert_of_mem hk
      exact isPreconnected_upper hanc_c le_rfl (edgeLen_pos c)
  · ext x
    simp only [mem_iUnion, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨i, hxi⟩ rfl
      dsimp only [U] at hxi
      have hbp : (subBranchPt n k hk).val p = ⟨a, (branchAttach_pos k).le,
          (branchAttach_lt k).le.trans (edgeLen_le_one p)⟩ := by
        apply Subtype.ext
        exact subEdgePt_self n p hp0 a (branchAttach_pos k).le (branchAttach_lt k).le
      split_ifs at hxi with h0 h1
      · simp only [mem_ofPred_eq, hbp, lt_self_iff_false] at hxi
      · simp only [mem_ofPred_eq, hbp, lt_self_iff_false] at hxi
      · have hnot : childEdge k ⟨i.val - 2, by omega⟩ ∉ ancestors p := fun hm ↦ by
          have := le_of_mem_ancestors hm
          have := parent_lt (childEdge_ne_zero k ⟨i.val - 2, by omega⟩)
          rw [parent_childEdge] at this; omega
        have hz : ((subBranchPt n k hk).val (childEdge k ⟨i.val - 2, by omega⟩) : ℝ) = 0 :=
          subEdgePt_of_notMem n p a (branchAttach_pos k).le (branchAttach_lt k).le hnot
        exact (ne_of_gt (mem_ofPred_eq.mp hxi)) hz
    · intro hne
      rcases lt_trichotomy (x.val p : ℝ) a with hlt | heq | hgt
      · exact ⟨⟨0, by omega⟩, by simp [U, hlt]⟩
      · have hxpos : 0 < (x.val p : ℝ) := heq ▸ branchAttach_pos k
        have hdx := isSubtreePoint_isDendritePoint_unshift x.property
        by_cases hex : ∃ e, e ∉ ancestors p ∧ 0 < (x.val e : ℝ)
        · obtain ⟨e, he_not, hxe⟩ := hex
          have he0 : e ≠ 0 := by rintro rfl; exact he_not (zero_mem_ancestors p)
          rcases dendrite_support_comparable hdx (a := e) (b := p)
              (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hxe)
              (by simpa only [unshift, Function.update_of_ne hp0, coe_pos] using hxpos) with h1 | h2
          · exact (he_not h1).elim
          · have hp_strict : p ∈ strictAncestors e :=
              Finset.mem_erase.2 ⟨fun h ↦ he_not (h ▸ mem_ancestors_self _), h2⟩
            obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors hp_strict
            have hxc : 0 < (x.val c : ℝ) := by
              have := dendrite_pos_of_ancestor hdx hc
                (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hxe)
              simpa only [coe_pos, gt_iff_lt, unshift, Function.update_of_ne hc0] using this
            have hc_ne_s : c ≠ stemEdge n := by
              intro hEq; subst hEq; rw [parent_stemEdge] at hpc; exact hp0 hpc.symm
            have hpar := isSubtreePoint_parent_of_pos x.property hc_ne_s hxc
            rw [hpc, heq] at hpar
            have hbk : branchOf c = k := branchOf_eq_of_parent_attach hc0 hpc hpar.symm
            let j : Fin (k + 1) := ⟨childIdx c, hbk ▸ childIdx_lt c⟩
            have hcj : childEdge k j = c := by
              have hdec := childEdge_decode hc0
              have hj' : childEdge (branchOf c) ⟨childIdx c, childIdx_lt c⟩ = c := hdec
              cases hbk
              exact hj'
            refine ⟨⟨j.val + 2, by omega⟩, ?_⟩
            dsimp only [U]
            have h0 : ¬(j.val + 2 = 0) := by omega
            have h1 : ¬(j.val + 2 = 1) := by omega
            rw [dite_eq_right h0, dite_eq_right h1]
            change 0 < (x.val (childEdge k ⟨j.val + 2 - 2, by omega⟩) : ℝ)
            have hfin : (⟨j.val + 2 - 2, by omega⟩ : Fin (k + 1)) = j := by
              apply Fin.ext; dsimp only; omega
            rw [hfin, hcj]; exact hxc
        · push Not at hex
          exfalso
          refine hne (Subtype.ext (funext fun e ↦ Subtype.ext ?_))
          simp only [subBranchPt]
          by_cases he0 : e = 0
          · subst he0; rw [isSubtreePoint_coord_zero x.property, subEdgePt_zero]
          · by_cases hep : e = p
            · subst hep
              exact heq.trans
                (subEdgePt_self n p hp0 a (branchAttach_pos k).le (branchAttach_lt k).le).symm
            · by_cases he : e ∈ ancestors p
              · have hstrict : e ∈ strictAncestors p := Finset.mem_erase.2 ⟨hep, he⟩
                have hdb := isSubtreePoint_isDendritePoint_unshift (subBranchPt n k hk).property
                have hbp_p : ((subBranchPt n k hk).val p : ℝ) = a :=
                  subEdgePt_self n p hp0 a (branchAttach_pos k).le (branchAttach_lt k).le
                have heq_u := dendrite_eq_of_strictAncestor hdx hdb hstrict
                  (by simpa only [unshift, Function.update_of_ne hp0, coe_pos] using hxpos)
                  (by simpa [unshift, Function.update_of_ne hp0, hbp_p] using branchAttach_pos k)
                simpa only [unshift, Function.update_of_ne he0, subBranchPt] using heq_u
              · rw [subEdgePt_of_notMem n p a (branchAttach_pos k).le (branchAttach_lt k).le he]
                exact le_antisymm (hex e he) (x.val e).property.1
      · exact ⟨⟨1, by omega⟩, by simp [U, hgt]⟩

private theorem nonBranchPt_complement_inf {n : ℕ} {y : RigidSubtree n} (hy0 : y.val ≠ 0)
    (hbdd : ∀ e : ℕ, 0 < (y.val e : ℝ) → ∃ e' : ℕ, 0 < (y.val e' : ℝ) ∧ e < e') :
    IsPreconnected ({y}ᶜ : Set (RigidSubtree n)) := by
  have hdy := isSubtreePoint_isDendritePoint_unshift y.property
  have hstem_y : 0 < (y.val (stemEdge n) : ℝ) := (isSubtreePoint_ne_zero_iff y.property).1 hy0
  have hinf : ∀ N : ℕ, ∃ e : ℕ, N < e ∧ 0 < (y.val e : ℝ) := by
    intro N
    induction N with
    | zero =>
      obtain ⟨e', he'pos, he'gt⟩ := hbdd (stemEdge n) hstem_y
      exact ⟨e', by omega, he'pos⟩
    | succ N ih =>
      obtain ⟨e, heN, hepos⟩ := ih
      obtain ⟨e', he'pos, he'gt⟩ := hbdd e hepos
      exact ⟨e', by omega, he'pos⟩
  have hroot_ne : root n ≠ y := fun h ↦ hy0 (congrArg Subtype.val h.symm)
  refine isPreconnected_of_paths_to_set isPreconnected_singleton
    (singleton_subset_iff.2 hroot_ne) fun x hx ↦ ?_
  let γ : Path x (root n) :=
    { toFun := fun t ↦ subtreeGeodesic ((1 - (t : ℝ)) * subTotalLen x.val) x
      continuous_toFun := continuous_subtreeGeodesic.comp
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
          continuous_const)
      source' := by simp only [Icc.coe_zero, sub_zero, one_mul, subtreeGeodesic_totalLen]
      target' := by simp only [Icc.coe_one, sub_self, zero_mul, subtreeGeodesic_zero] }
  refine ⟨root n, rfl, γ, ?_⟩
  rintro _ ⟨t, rfl⟩ heq
  have hle_all : ∀ a, (y.val a : ℝ) ≤ (x.val a : ℝ) := fun a ↦ by
    have := congrArg (fun z : RigidSubtree n ↦ (z.val a : ℝ)) heq
    exact this ▸ subGeodesic_le _ x.val a
  have hdx := isSubtreePoint_isDendritePoint_unshift x.property
  refine hx (Subtype.ext (funext fun a ↦ Subtype.ext ?_))
  by_cases ha0 : a = 0
  · subst ha0
    rw [isSubtreePoint_coord_zero x.property, isSubtreePoint_coord_zero y.property]
  · obtain ⟨b, hba, hby⟩ := hinf a
    have hb0 : b ≠ 0 := by rintro rfl; omega
    have hbx : 0 < (x.val b : ℝ) := lt_of_lt_of_le hby (hle_all b)
    by_cases ha_anc : a ∈ ancestors b
    · have hstrict : a ∈ strictAncestors b := Finset.mem_erase.2 ⟨by omega, ha_anc⟩
      have heq_u := dendrite_eq_of_strictAncestor hdx hdy hstrict
        (by simpa only [unshift, Function.update_of_ne hb0, coe_pos] using hbx)
        (by simpa only [unshift, Function.update_of_ne hb0, coe_pos] using hby)
      simpa only [unshift, Function.update_of_ne ha0] using heq_u
    · have hya0 : (y.val a : ℝ) = 0 := by
        by_contra hne_a
        have ha_pos : 0 < (y.val a : ℝ) :=
          lt_of_le_of_ne (y.val a).property.1 (Ne.symm hne_a)
        rcases dendrite_support_comparable hdy (a := a) (b := b)
            (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
            (by simpa only [unshift, Function.update_of_ne hb0, coe_pos] using hby) with h1 | h2
        · exact ha_anc h1
        · have := le_of_mem_ancestors h2; omega
      have hxa0 : (x.val a : ℝ) = 0 := by
        by_contra hne_a
        have ha_pos : 0 < (x.val a : ℝ) :=
          lt_of_le_of_ne (x.val a).property.1 (Ne.symm hne_a)
        rcases dendrite_support_comparable hdx (a := a) (b := b)
            (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
            (by simpa only [unshift, Function.update_of_ne hb0, coe_pos] using hbx) with h1 | h2
        · exact ha_anc h1
        · have := le_of_mem_ancestors h2; omega
      exact hxa0.trans hya0.symm

private theorem nonBranchPt_complement_le_two {n : ℕ} {y : RigidSubtree n}
    (hy : ∀ (k : ℕ) (hk : IsTreeBranch n k), y ≠ subBranchPt n k hk) :
    ∃ V : Fin 2 → Set (RigidSubtree n), (∀ j, IsPreconnected (V j)) ∧ (⋃ j, V j) = {y}ᶜ := by
  by_cases hy0 : y.val = 0
  · have hconn : IsPreconnected ({y}ᶜ : Set (RigidSubtree n)) := by
      have heq : ({y}ᶜ : Set (RigidSubtree n)) = {x | 0 < (x.val (stemEdge n) : ℝ)} := by
        ext x
        simp only [mem_compl_iff, mem_singleton_iff, mem_ofPred_eq]
        constructor
        · intro hne
          exact (isSubtreePoint_ne_zero_iff x.property).1
            (fun h ↦ hne (Subtype.ext (h.trans hy0.symm)))
        · intro hpos hxy
          rw [hxy, hy0] at hpos; simp only [Pi.zero_apply, Icc.coe_zero, lt_self_iff_false] at hpos
      rw [heq]
      exact isPreconnected_upper (mem_ancestors_self _) le_rfl (edgeLen_pos _)
    exact ⟨![{y}ᶜ, ∅], fun j ↦ by fin_cases j <;> [exact hconn; exact isPreconnected_empty],
      by ext x; simp [Fin.exists_fin_two]⟩
  · have hdy := isSubtreePoint_isDendritePoint_unshift y.property
    by_cases hbdd : ∃ e : ℕ, 0 < (y.val e : ℝ) ∧ ∀ e' : ℕ, 0 < (y.val e' : ℝ) → e' ≤ e
    · obtain ⟨e, he_pos, he_max⟩ := hbdd
      have he0 : e ≠ 0 := by
        rintro rfl; rw [isSubtreePoint_coord_zero y.property] at he_pos; simp only [Icc.coe_zero,
            lt_self_iff_false] at he_pos
      have hanc : stemEdge n ∈ ancestors e :=
        isSubtreePoint_stemEdge_mem_ancestors y.property he_pos
      have hy_le : (y.val e : ℝ) ≤ edgeLen e := isSubtreePoint_le_len y.property e
      have hy_eq : y.val = subEdgePt n e (y.val e : ℝ) (y.val e).property.1 hy_le := by
        funext a; apply Subtype.ext
        by_cases ha0 : a = 0
        · subst ha0; rw [isSubtreePoint_coord_zero y.property, subEdgePt_zero]
        · by_cases hae : a = e
          · subst hae; rw [subEdgePt_self n a he0]
          · by_cases ha : a ∈ ancestors e
            · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨hae, ha⟩
              have hde := isSubtreePoint_isDendritePoint_unshift
                (isSubtreePoint_subEdgePt hanc he_pos hy_le)
              have heq_u := dendrite_eq_of_strictAncestor hdy hde hstrict
                (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
                (by simpa [unshift, Function.update_of_ne he0, subEdgePt_self n e he0] using he_pos)
              simpa only [unshift, Function.update_of_ne ha0] using heq_u
            · rw [subEdgePt_of_notMem n e _ _ _ ha]
              by_contra hne_a
              have ha_pos : 0 < (y.val a : ℝ) :=
                lt_of_le_of_ne (y.val a).property.1 (Ne.symm hne_a)
              rcases dendrite_support_comparable hdy (a := a) (b := e)
                  (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
                  (by simpa [unshift, Function.update_of_ne he0] using he_pos) with h1 | h2
              · exact ha h1
              · have := he_max a ha_pos; have := le_of_mem_ancestors h2; exact hae (by omega)
      by_cases hlt_len : (y.val e : ℝ) < edgeLen e
      · let V0 : Set (RigidSubtree n) := {x | (x.val e : ℝ) < (y.val e : ℝ)}
        let V1 : Set (RigidSubtree n) := {x | (y.val e : ℝ) < (x.val e : ℝ)}
        refine ⟨![V0, V1], fun j ↦ by
          fin_cases j
          · exact isPreconnected_lower e he_pos
          · exact isPreconnected_upper hanc (y.val e).property.1 hlt_len, ?_⟩
        ext x
        simp only [mem_iUnion, Fin.exists_fin_two, Matrix.cons_val_zero, Matrix.cons_val_one,
          mem_compl_iff, mem_singleton_iff, V0, V1, mem_ofPred_eq]
        constructor
        · rintro (h | h) rfl <;> exact lt_irrefl _ h
        · intro hxy
          by_contra hnot; push Not at hnot
          have heq_e : (x.val e : ℝ) = (y.val e : ℝ) := le_antisymm hnot.2 hnot.1
          have hx_pos : 0 < (x.val e : ℝ) := heq_e.symm ▸ he_pos
          have hdx := isSubtreePoint_isDendritePoint_unshift x.property
          by_cases hex : ∃ a, a ∉ ancestors e ∧ 0 < (x.val a : ℝ)
          · obtain ⟨a, ha_not, hxa⟩ := hex
            have ha0 : a ≠ 0 := by rintro rfl; exact ha_not (zero_mem_ancestors e)
            rcases dendrite_support_comparable hdx (a := a) (b := e)
                (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using hxa)
                (by simpa [unshift, Function.update_of_ne he0] using hx_pos) with h1 | h2
            · exact ha_not h1
            · have he_strict : e ∈ strictAncestors a :=
                Finset.mem_erase.2 ⟨fun h ↦ ha_not (h ▸ mem_ancestors_self _), h2⟩
              obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors he_strict
              have hxc : 0 < (x.val c : ℝ) := by
                have := dendrite_pos_of_ancestor hdx hc
                  (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using hxa)
                simpa only [coe_pos, gt_iff_lt, unshift, Function.update_of_ne hc0] using this
              have hc_ne_s : c ≠ stemEdge n := by
                intro hEq; subst hEq; rw [parent_stemEdge] at hpc; exact he0 hpc.symm
              have hpar := isSubtreePoint_parent_of_pos x.property hc_ne_s hxc
              rw [hpc, heq_e] at hpar
              let k := branchOf c
              have hbp : branchParent k = e := by simpa only [parent, hc0, ↓reduceIte] using hpc
              have hba : branchAttach k = (y.val e : ℝ) := hpar.symm
              have hk : IsTreeBranch n k := by rw [IsTreeBranch, hbp]; exact hanc
              refine hy k hk (Subtype.ext ?_)
              rw [hy_eq]; funext u; apply Subtype.ext
              simp only [subBranchPt, subEdgePt]
              by_cases hu0 : u = 0
              · simp only [hu0, ↓reduceIte, Icc.coe_zero]
              · simp only [hu0, ↓reduceIte, hbp, hba]
          · push Not at hex
            refine hxy (Subtype.ext (funext fun a ↦ Subtype.ext ?_))
            by_cases ha0 : a = 0
            · subst ha0
              rw [isSubtreePoint_coord_zero x.property, isSubtreePoint_coord_zero y.property]
            · by_cases hae : a = e
              · subst hae; exact heq_e
              · by_cases ha : a ∈ ancestors e
                · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨hae, ha⟩
                  have heq_u := dendrite_eq_of_strictAncestor hdx hdy hstrict
                    (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hx_pos)
                    (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
                  simpa only [unshift, Function.update_of_ne ha0] using heq_u
                · rw [hy_eq, subEdgePt_of_notMem n e _ _ _ ha]
                  exact le_antisymm (hex a ha) (x.val a).property.1
      · have he_full : (y.val e : ℝ) = edgeLen e := le_antisymm hy_le (not_lt.1 hlt_len)
        have hroot_ne : root n ≠ y := fun h ↦ hy0 (congrArg Subtype.val h.symm)
        have hconn : IsPreconnected ({y}ᶜ : Set (RigidSubtree n)) := by
          refine isPreconnected_of_paths_to_set isPreconnected_singleton
            (singleton_subset_iff.2 hroot_ne) fun x hx ↦ ?_
          let γ : Path x (root n) :=
            { toFun := fun t ↦ subtreeGeodesic ((1 - (t : ℝ)) * subTotalLen x.val) x
              continuous_toFun := continuous_subtreeGeodesic.comp
                (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
                  continuous_const)
              source' := by simp only [Icc.coe_zero, sub_zero, one_mul, subtreeGeodesic_totalLen]
              target' := by simp only [Icc.coe_one, sub_self, zero_mul, subtreeGeodesic_zero] }
          refine ⟨root n, rfl, γ, ?_⟩
          rintro _ ⟨t, rfl⟩ heq
          have hxe_ge : (y.val e : ℝ) ≤ (x.val e : ℝ) := by
            have := congrArg (fun z : RigidSubtree n ↦ (z.val e : ℝ)) heq
            exact this ▸ subGeodesic_le _ x.val e
          have hxe_eq : (x.val e : ℝ) = edgeLen e :=
            le_antisymm (isSubtreePoint_le_len x.property e) (he_full ▸ hxe_ge)
          have hx_pos : 0 < (x.val e : ℝ) := hxe_eq.symm ▸ edgeLen_pos e
          have hdx := isSubtreePoint_isDendritePoint_unshift x.property
          refine hx (Subtype.ext (funext fun a ↦ Subtype.ext ?_))
          by_cases ha0 : a = 0
          · subst ha0
            rw [isSubtreePoint_coord_zero x.property, isSubtreePoint_coord_zero y.property]
          · by_cases hae : a = e
            · subst hae; exact hxe_eq.trans he_full.symm
            · by_cases ha : a ∈ ancestors e
              · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨hae, ha⟩
                have heq_u := dendrite_eq_of_strictAncestor hdx hdy hstrict
                  (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using hx_pos)
                  (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
                simpa only [unshift, Function.update_of_ne ha0] using heq_u
              · rw [hy_eq, subEdgePt_of_notMem n e _ _ _ ha]
                by_contra hne_a
                have ha_pos : 0 < (x.val a : ℝ) :=
                  lt_of_le_of_ne (x.val a).property.1 (Ne.symm hne_a)
                rcases dendrite_support_comparable hdx (a := a) (b := e)
                    (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
                    (by simpa [unshift, Function.update_of_ne he0] using hx_pos) with h1 | h2
                · exact ha h1
                · have he_strict : e ∈ strictAncestors a :=
                    Finset.mem_erase.2 ⟨fun h ↦ ha (h ▸ mem_ancestors_self _), h2⟩
                  obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors he_strict
                  have hxc : 0 < (x.val c : ℝ) := by
                    have := dendrite_pos_of_ancestor hdx hc
                      (by simpa only [unshift, Function.update_of_ne ha0, coe_pos] using ha_pos)
                    simpa only [coe_pos, gt_iff_lt, unshift, Function.update_of_ne hc0] using this
                  have hc_ne_s : c ≠ stemEdge n := by
                    intro hEq; subst hEq; rw [parent_stemEdge] at hpc; exact he0 hpc.symm
                  have hpar := isSubtreePoint_parent_of_pos x.property hc_ne_s hxc
                  rw [hpc, hxe_eq] at hpar
                  have hlt_a : attach c < edgeLen e := hpc ▸ attach_lt_parent hc0
                  linarith
        exact ⟨![{y}ᶜ, ∅], fun j ↦ by fin_cases j <;> [exact hconn; exact isPreconnected_empty],
          by ext x; simp [Fin.exists_fin_two]⟩
    · push Not at hbdd
      exact ⟨![{y}ᶜ, ∅], fun j ↦ by
        fin_cases j
        · exact nonBranchPt_complement_inf hy0 hbdd
        · exact isPreconnected_empty,
        by ext x; simp [Fin.exists_fin_two]⟩

private theorem dense_branchPts (n : ℕ) :
    Dense {x : RigidSubtree n | ∃ (k : ℕ) (hk : IsTreeBranch n k), x = subBranchPt n k hk} := by
  classical
  rw [dense_iff_inter_open]
  intro W hWo ⟨x, hxW⟩
  obtain ⟨V, hVo, hVpre⟩ := isOpen_induced_iff.1 hWo
  have hxV : x.val ∈ V := by
    have : x ∈ Subtype.val ⁻¹' V := hVpre.symm ▸ hxW
    exact this
  obtain ⟨F, u, hu, hFsub⟩ := (isOpen_pi_iff.1 hVo) x.val hxV
  have hball : ∀ m : F, ∃ r : ℝ, 0 < r ∧ Metric.ball (x.val m.val) r ⊆ u m.val := fun m ↦
    Metric.mem_nhds_iff.1 ((hu m.val m.property).1.mem_nhds (hu m.val m.property).2)
  choose r hrpos hrsub using hball
  let radii : Finset ℝ := insert 1 (Finset.univ.image r)
  have hrne : radii.Nonempty := ⟨1, Finset.mem_insert_self _ _⟩
  let ε : ℝ := radii.min' hrne
  have hεpos : 0 < ε := by
    rw [Finset.lt_min'_iff]
    intro y hy
    rcases Finset.mem_insert.1 hy with rfl | hy'
    · exact zero_lt_one
    · obtain ⟨m, _, rfl⟩ := Finset.mem_image.1 hy'; exact hrpos m
  have hclose : ∀ z : ℕ → I, (∀ m ∈ F, |(z m : ℝ) - (x.val m : ℝ)| < ε) → z ∈ V := fun z hz ↦
    hFsub fun m hm ↦ by
      apply hrsub ⟨m, hm⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      exact lt_of_lt_of_le (hz m hm) (Finset.min'_le radii _
        (Finset.mem_insert_of_mem (Finset.mem_image_of_mem r (Finset.mem_univ _))))
  let Fpos : Finset ℕ := F.filter (fun m ↦ 0 < (x.val m : ℝ))
  by_cases hFpos : Fpos.Nonempty
  · let e := Fpos.max' hFpos
    have he_mem : e ∈ Fpos := Fpos.max'_mem hFpos
    have he_pos : 0 < (x.val e : ℝ) := (Finset.mem_filter.1 he_mem).2
    have he0 : e ≠ 0 := fun h ↦ by
      rw [h, isSubtreePoint_coord_zero x.property] at he_pos; simp only [Icc.coe_zero,
          lt_self_iff_false] at he_pos
    have hanc : stemEdge n ∈ ancestors e := isSubtreePoint_stemEdge_mem_ancestors x.property he_pos
    have hdx := isSubtreePoint_isDendritePoint_unshift x.property
    let lo : ℝ := max 0 (((x.val e : ℝ) - ε) / edgeLen e)
    let hi : ℝ := min 1 (((x.val e : ℝ) + ε) / edgeLen e)
    have hlohi : lo < hi := by
      have hle1 : (x.val e : ℝ) / edgeLen e ≤ 1 :=
        (div_le_one (edgeLen_pos e)).2 (isSubtreePoint_le_len x.property e)
      have hpos_div : 0 < (x.val e : ℝ) / edgeLen e := div_pos he_pos (edgeLen_pos e)
      have hstep : 0 < ε / edgeLen e := div_pos hεpos (edgeLen_pos e)
      simp only [lo, hi, max_lt_iff, lt_min_iff]
      refine ⟨⟨zero_lt_one, ?_⟩, ⟨?_, ?_⟩⟩
      · rw [sub_div]; linarith
      · rw [add_div]; linarith
      · rw [sub_div, add_div]; linarith
    obtain ⟨s, hs1, hs2⟩ := exists_dyadic_btwn (le_max_left _ _) hlohi (min_le_left _ _)
    let k_br : ℕ := Nat.pair e s
    have hk_bp : branchParent k_br = e := by simp only [branchParent, Nat.unpair_pair, k_br]
    have hk_bs : branchSlot k_br = s := by simp only [branchSlot, Nat.unpair_pair, k_br]
    have hk_tr : IsTreeBranch n k_br := by rw [IsTreeBranch, hk_bp]; exact hanc
    let pt := subBranchPt n k_br hk_tr
    refine ⟨pt, ?_, k_br, hk_tr, rfl⟩
    rw [← hVpre]
    refine hclose pt.val fun m hmF ↦ ?_
    by_cases hm0 : m = 0
    · subst hm0
      change |(subEdgePt n (branchParent k_br) (branchAttach k_br)
        (branchAttach_pos k_br).le (branchAttach_lt k_br).le 0 : ℝ) - (x.val 0 : ℝ)| < ε
      rw [subEdgePt_zero, isSubtreePoint_coord_zero x.property]; simpa only [Icc.coe_zero,
          sub_self, abs_zero] using hεpos
    · by_cases hme : m = e
      · subst hme
        have hval : (pt.val e : ℝ) = branchAttach k_br := by
          rw [← hk_bp]
          exact subEdgePt_self n _ (hk_bp ▸ he0) (branchAttach k_br)
            (branchAttach_pos k_br).le (branchAttach_lt k_br).le
        rw [hval, branchAttach, hk_bp, hk_bs, abs_lt]
        have h1 : (x.val e : ℝ) - ε < dyadic s * edgeLen e :=
          (div_lt_iff₀ (edgeLen_pos e)).1 (lt_of_le_of_lt (le_max_right _ _) hs1)
        have h2 : dyadic s * edgeLen e < (x.val e : ℝ) + ε :=
          (lt_div_iff₀ (edgeLen_pos e)).1 (lt_of_lt_of_le hs2 (min_le_right _ _))
        constructor <;> linarith
      · by_cases hm_anc : m ∈ ancestors e
        · have hstrict : m ∈ strictAncestors e := Finset.mem_erase.2 ⟨hme, hm_anc⟩
          have hdb := isSubtreePoint_isDendritePoint_unshift pt.property
          have hpt_e : (pt.val e : ℝ) = branchAttach k_br := by
            rw [← hk_bp]
            exact subEdgePt_self n _ (hk_bp ▸ he0) (branchAttach k_br)
              (branchAttach_pos k_br).le (branchAttach_lt k_br).le
          have heq_u := dendrite_eq_of_strictAncestor hdb hdx hstrict
            (by simpa only [unshift, Function.update_of_ne he0, hpt_e] using branchAttach_pos k_br)
            (by simpa only [unshift, Function.update_of_ne he0, coe_pos] using he_pos)
          have heq_m : (pt.val m : ℝ) = (x.val m : ℝ) := by
            simpa only [unshift, Function.update_of_ne hm0] using heq_u
          rw [heq_m, sub_self, abs_zero]; exact hεpos
        · have hpt_zero : (pt.val m : ℝ) = 0 :=
            subEdgePt_of_notMem n (branchParent k_br) (branchAttach k_br)
              (branchAttach_pos k_br).le (branchAttach_lt k_br).le (hk_bp ▸ hm_anc)
          have hx_zero : (x.val m : ℝ) = 0 := by
            by_contra hne_m
            have hm_pos : 0 < (x.val m : ℝ) :=
              lt_of_le_of_ne (x.val m).property.1 (Ne.symm hne_m)
            have hm_le : m ≤ e := Fpos.le_max' m (Finset.mem_filter.2 ⟨hmF, hm_pos⟩)
            rcases dendrite_support_comparable hdx (a := m) (b := e)
                (by simpa only [unshift, Function.update_of_ne hm0, coe_pos] using hm_pos)
                (by simpa [unshift, Function.update_of_ne he0] using he_pos) with h1 | h2
            · exact hm_anc h1
            · have := le_of_mem_ancestors h2; exact hme (by omega)
          rw [hpt_zero, hx_zero, sub_self, abs_zero]; exact hεpos
  · let lim : ℝ := min 1 (ε / edgeLen (stemEdge n))
    have hlim_pos : 0 < lim := lt_min zero_lt_one (div_pos hεpos (edgeLen_pos _))
    obtain ⟨s, _, hslt⟩ := exists_dyadic_btwn le_rfl hlim_pos (min_le_left _ _)
    let k_br : ℕ := Nat.pair (stemEdge n) s
    have hk_bp : branchParent k_br = stemEdge n := by simp only [branchParent, Nat.unpair_pair,
        k_br]
    have hk_bs : branchSlot k_br = s := by simp only [branchSlot, Nat.unpair_pair, k_br]
    have hk_tr : IsTreeBranch n k_br := by rw [IsTreeBranch, hk_bp]; exact mem_ancestors_self _
    let pt := subBranchPt n k_br hk_tr
    refine ⟨pt, ?_, k_br, hk_tr, rfl⟩
    rw [← hVpre]
    refine hclose pt.val fun m hmF ↦ ?_
    have hxm : (x.val m : ℝ) = 0 := by
      by_contra hne_m
      have hm_pos : 0 < (x.val m : ℝ) := lt_of_le_of_ne (x.val m).property.1 (Ne.symm hne_m)
      exact hFpos ⟨m, Finset.mem_filter.2 ⟨hmF, hm_pos⟩⟩
    rw [hxm, sub_zero, abs_of_nonneg (pt.val m).property.1]
    by_cases hm : m = stemEdge n
    · subst hm
      have hval : (pt.val (stemEdge n) : ℝ) = branchAttach k_br := by
        rw [← hk_bp]
        exact subEdgePt_self n _ (hk_bp ▸ stemEdge_ne_zero n) (branchAttach k_br)
          (branchAttach_pos k_br).le (branchAttach_lt k_br).le
      rw [hval, branchAttach, hk_bp, hk_bs]
      exact (lt_div_iff₀ (edgeLen_pos _)).1 (lt_of_lt_of_le hslt (min_le_right _ _))
    · have hnot : m ∉ ancestors (branchParent k_br) ∨ m = 0 := by
        rw [hk_bp, ancestors_stemEdge, Finset.mem_insert, Finset.mem_singleton]
        by_cases h0 : m = 0 <;> [exact Or.inr h0; exact Or.inl (by tauto)]
      rcases hnot with hnot | rfl
      · change (subEdgePt n (branchParent k_br) (branchAttach k_br)
          (branchAttach_pos k_br).le (branchAttach_lt k_br).le m : ℝ) < ε
        rw [subEdgePt_of_notMem _ _ _ _ _ hnot]; exact hεpos
      · change (subEdgePt n (branchParent k_br) (branchAttach k_br)
          (branchAttach_pos k_br).le (branchAttach_lt k_br).le 0 : ℝ) < ε
        rw [subEdgePt_zero]; simpa only [Icc.coe_zero] using hεpos

private theorem homeomorph_branchPt {m n : ℕ} (h : RigidSubtree m ≃ₜ RigidSubtree n)
    {k : ℕ} (hk : IsTreeBranch m k) :
    ∃ hk' : IsTreeBranch n k, h (subBranchPt m k hk) = subBranchPt n k hk' := by
  obtain ⟨Uk, hUko, hUkne, hUkdisj, hUkconn, hUkcov⟩ := branchPt_complement_partition hk
  let U' : Fin (k + 3) → Set ({h (subBranchPt m k hk)}ᶜ : Set (RigidSubtree n)) :=
    fun i ↦ Subtype.val ⁻¹' (h '' Uk i)
  have hU'o : ∀ i, IsOpen (U' i) := fun i ↦
    (h.isOpenMap _ (hUko i)).preimage continuous_subtypeVal
  have hU'ne : ∀ i, (U' i).Nonempty := fun i ↦ by
    obtain ⟨x, hxU⟩ := hUkne i
    have hxne : x ≠ subBranchPt m k hk := by
      have hxmem : x ∈ ({subBranchPt m k hk}ᶜ : Set (RigidSubtree m)) :=
        hUkcov ▸ mem_iUnion.2 ⟨i, hxU⟩
      exact hxmem
    exact ⟨⟨h x, fun heq ↦ hxne (h.injective heq)⟩, x, hxU, rfl⟩
  have hU'disj : Pairwise (Disjoint on U') := fun i₁ i₂ hne ↦ by
    refine Set.disjoint_left.2 fun y hy₁ hy₂ ↦ ?_
    obtain ⟨x₁, hx₁, heq₁⟩ := hy₁; obtain ⟨x₂, hx₂, heq₂⟩ := hy₂
    exact Set.disjoint_left.1 (hUkdisj hne) hx₁ (h.injective (heq₁.trans heq₂.symm) ▸ hx₂)
  have hU'cov : (⋃ i, U' i) = univ := by
    ext ⟨y, hy⟩
    simp only [U', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
    have hpre : h.symm y ∈ ({subBranchPt m k hk}ᶜ : Set (RigidSubtree m)) := fun heq ↦
      hy (by simpa only [mem_singleton_iff, Homeomorph.apply_symm_apply] using congrArg h heq)
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUkcov.symm ▸ hpre)
    exact ⟨i, h.symm y, hi, h.apply_symm_apply y⟩
  have hmem : ∃ (k' : ℕ) (hk' : IsTreeBranch n k'),
      h (subBranchPt m k hk) = subBranchPt n k' hk' := by
    by_contra hnot; push Not at hnot
    obtain ⟨V, hVconn, hVcov⟩ := nonBranchPt_complement_le_two hnot
    let V' : Fin 2 → Set ({h (subBranchPt m k hk)}ᶜ : Set (RigidSubtree n)) :=
      fun j ↦ Subtype.val ⁻¹' V j
    have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
      rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
      have himg : Subtype.val '' V' j = V j := by
        rw [image_preimage_eq_inter_range, Subtype.range_coe]
        exact inter_eq_left.2 (hVcov ▸ subset_iUnion V j)
      rw [himg]; exact hVconn j
    have hV'cov : (⋃ j, V' j) = univ := by
      ext ⟨y, hy⟩; simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (hVcov.symm ▸ hy)
    have := card_le_of_open_disjoint_and_preconnected_cover
      U' hU'o hU'ne hU'disj hU'cov V' hV'c hV'cov
    omega
  obtain ⟨k', hk', hEq⟩ := hmem
  have hle1 : k + 3 ≤ k' + 3 := by
    obtain ⟨Vk', -, -, -, hVk'conn, hVk'cov⟩ := branchPt_complement_partition hk'
    let V' : Fin (k' + 3) → Set ({h (subBranchPt m k hk)}ᶜ : Set (RigidSubtree n)) :=
      fun j ↦ Subtype.val ⁻¹' Vk' j
    have hV'c : ∀ j, IsPreconnected (V' j) := fun j ↦ by
      rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
      have himg : Subtype.val '' V' j = Vk' j := by
        rw [image_preimage_eq_inter_range, Subtype.range_coe]
        exact inter_eq_left.2 (hEq ▸ hVk'cov ▸ subset_iUnion Vk' j)
      rw [himg]; exact hVk'conn j
    have hV'cov : (⋃ j, V' j) = univ := by
      ext ⟨y, hy⟩; simp only [V', mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 ((hEq ▸ hVk'cov).symm ▸ hy)
    exact card_le_of_open_disjoint_and_preconnected_cover
      U' hU'o hU'ne hU'disj hU'cov V' hV'c hV'cov
  have hle2 : k' + 3 ≤ k + 3 := by
    obtain ⟨Vk', hVk'o, hVk'ne, hVk'disj, -, hVk'cov⟩ := branchPt_complement_partition hk'
    let W' : Fin (k' + 3) → Set ({subBranchPt m k hk}ᶜ : Set (RigidSubtree m)) :=
      fun j ↦ Subtype.val ⁻¹' (h.symm '' Vk' j)
    have hW'o : ∀ j, IsOpen (W' j) := fun j ↦
      (h.symm.isOpenMap _ (hVk'o j)).preimage continuous_subtypeVal
    have hW'ne : ∀ j, (W' j).Nonempty := fun j ↦ by
      obtain ⟨y, hyV⟩ := hVk'ne j
      have hyne : y ≠ subBranchPt n k' hk' := by
        have hymem : y ∈ ({subBranchPt n k' hk'}ᶜ : Set (RigidSubtree n)) :=
          hVk'cov ▸ mem_iUnion.2 ⟨j, hyV⟩
        exact hymem
      refine ⟨⟨h.symm y, fun heq ↦ hyne ?_⟩, y, hyV, rfl⟩
      simpa only [Homeomorph.apply_symm_apply, hEq] using congrArg h heq
    have hW'disj : Pairwise (Disjoint on W') := fun j₁ j₂ hne ↦ by
      refine Set.disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
      obtain ⟨y₁, hy₁, heq₁⟩ := hx₁; obtain ⟨y₂, hy₂, heq₂⟩ := hx₂
      exact Set.disjoint_left.1 (hVk'disj hne) hy₁ (h.symm.injective (heq₁.trans heq₂.symm) ▸ hy₂)
    have hW'cov : (⋃ j, W' j) = univ := by
      ext ⟨x, hx⟩; simp only [W', mem_iUnion, mem_preimage, mem_image, mem_univ, iff_true]
      have hpre : h x ∈ ({subBranchPt n k' hk'}ᶜ : Set (RigidSubtree n)) := fun heq ↦
        hx (h.injective (heq.trans hEq.symm))
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hVk'cov.symm ▸ hpre)
      exact ⟨j, h x, hj, h.symm_apply_apply x⟩
    let Z' : Fin (k + 3) → Set ({subBranchPt m k hk}ᶜ : Set (RigidSubtree m)) :=
      fun i ↦ Subtype.val ⁻¹' Uk i
    have hZ'c : ∀ i, IsPreconnected (Z' i) := fun i ↦ by
      rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
      have himg : Subtype.val '' Z' i = Uk i := by
        rw [image_preimage_eq_inter_range, Subtype.range_coe]
        exact inter_eq_left.2 (hUkcov ▸ subset_iUnion Uk i)
      rw [himg]; exact hUkconn i
    have hZ'cov : (⋃ i, Z' i) = univ := by
      ext ⟨x, hx⟩; simp only [Z', mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (hUkcov.symm ▸ hx)
    exact card_le_of_open_disjoint_and_preconnected_cover
      W' hW'o hW'ne hW'disj hW'cov Z' hZ'c hZ'cov
  have hk_eq : k' = k := by omega
  subst hk_eq
  exact ⟨hk', hEq⟩

/-- Distinct subtrees `RigidSubtree m` and `RigidSubtree n` (`m ≠ n`) are not homeomorphic. -/
theorem homeomorph_eq {m n : ℕ} (h : RigidSubtree m ≃ₜ RigidSubtree n) : m = n := by
  let k : ℕ := Nat.pair (stemEdge m) 0
  have hk_bp : branchParent k = stemEdge m := by simp only [branchParent, Nat.unpair_pair, k]
  have hk : IsTreeBranch m k := by rw [IsTreeBranch, hk_bp]; exact mem_ancestors_self _
  obtain ⟨hk', _⟩ := homeomorph_branchPt h hk
  rw [IsTreeBranch, hk_bp] at hk'
  exact (stemEdge_eq_of_ancestors hk' (mem_ancestors_self _)).symm

/-- Every `RigidSubtree n` is rigid. -/
theorem rigidSpace (n : ℕ) : RigidSpace (RigidSubtree n) := by
  refine ⟨fun h ↦ ?_⟩
  apply Homeomorph.ext
  intro x
  exact congrFun (h.continuous.ext_on (dense_branchPts n) continuous_id fun y hy ↦ by
    obtain ⟨k, hk, rfl⟩ := hy
    obtain ⟨_, hEq⟩ := homeomorph_branchPt h hk
    exact hEq) x

/-- Normalized coordinate along the stem edge of `RigidSubtree n`, taking values in `[0, 1]`
with value `0` at `root n` and `1` at `stemTip n`. -/
noncomputable def stemRatio (n : ℕ) (x : RigidSubtree n) : ℝ :=
  (x.val (stemEdge n) : ℝ) / edgeLen (stemEdge n)

/-- `stemRatio n` is continuous. -/
theorem continuous_stemRatio (n : ℕ) : Continuous (stemRatio n) :=
  (continuous_subtypeVal.comp
    ((continuous_apply (stemEdge n)).comp continuous_subtypeVal)).div_const
      (edgeLen (stemEdge n))

/-- `stemRatio n` vanishes at `root n`. -/
theorem stemRatio_root (n : ℕ) : stemRatio n (root n) = 0 := by
  simp only [stemRatio, root, Pi.zero_apply, Icc.coe_zero, zero_div]

/-- `stemRatio n` is positive on `RigidSubtree n` precisely away from `root n`. -/
theorem stemRatio_pos_iff (n : ℕ) (x : RigidSubtree n) :
    0 < stemRatio n x ↔ x ≠ root n := by
  rw [stemRatio, div_pos_iff_of_pos_right (edgeLen_pos (stemEdge n))]
  constructor
  · intro hpos heq
    rw [heq] at hpos
    simp only [root, Pi.zero_apply, Icc.coe_zero, lt_self_iff_false] at hpos
  · intro hne
    exact (isSubtreePoint_ne_zero_iff x.property).1 (fun h ↦ hne (Subtype.ext h))

/-- Every normalized height `t ∈ [0, 1]` is attained by `stemRatio n` on `RigidSubtree n`. -/
theorem exists_stemPt (n : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    ∃ x : RigidSubtree n, stemRatio n x = t := by
  by_cases h0 : t = 0
  · subst h0; exact ⟨root n, stemRatio_root n⟩
  · refine ⟨⟨subEdgePt n (stemEdge n) (t * edgeLen (stemEdge n))
      (mul_nonneg ht0 (edgeLen_pos _).le) (mul_le_of_le_one_left (edgeLen_pos _).le ht1),
      isSubtreePoint_subEdgePt (mem_ancestors_self _)
        (mul_pos (lt_of_le_of_ne ht0 (Ne.symm h0)) (edgeLen_pos _))
        (mul_le_of_le_one_left (edgeLen_pos _).le ht1)⟩, ?_⟩
    simp only [stemRatio]
    rw [subEdgePt_self n _ (stemEdge_ne_zero n)]
    exact mul_div_cancel_right₀ t (edgeLen_pos (stemEdge n)).ne'

/-- A point at normalized height `t ∈ [0, 1]` along the stem edge of `RigidSubtree n`. -/
noncomputable def stemPt (n : ℕ) (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : RigidSubtree n :=
  (exists_stemPt n ht0 ht1).choose

/-- `stemRatio n` evaluates to `t` at `stemPt n t`. -/
theorem stemRatio_stemPt (n : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    stemRatio n (stemPt n t ht0 ht1) = t :=
  (exists_stemPt n ht0 ht1).choose_spec

/-- Removing the root from `RigidSubtree n` leaves a preconnected set. -/
theorem isPreconnected_compl_root (n : ℕ) :
    IsPreconnected ({root n}ᶜ : Set (RigidSubtree n)) := by
  have heq : ({root n}ᶜ : Set (RigidSubtree n)) =
      {x : RigidSubtree n | (0 : ℝ) < (x.val (stemEdge n) : ℝ)} := by
    ext x
    simp only [mem_compl_iff, mem_singleton_iff, mem_ofPred_eq]
    exact ⟨fun hne ↦ (isSubtreePoint_ne_zero_iff x.property).1 (fun h ↦ hne (Subtype.ext h)),
      fun hpos heq ↦ by rw [heq] at hpos; simp [root] at hpos⟩
  rw [heq]
  exact isPreconnected_upper (mem_ancestors_self _) le_rfl (edgeLen_pos _)

/-- Open neighbourhoods of `root n` in `RigidSubtree n` contain a sublevel set `{stemRatio < δ}`. -/
theorem exists_stemRatio_lt_subset (n : ℕ) {U : Set (RigidSubtree n)} (hUo : IsOpen U)
    (h0 : root n ∈ U) : ∃ δ > 0, ∀ x : RigidSubtree n, stemRatio n x < δ → x ∈ U := by
  by_cases hne : Uᶜ.Nonempty
  · obtain ⟨x₀, hx₀, hmin⟩ := hUo.isClosed_compl.isCompact.exists_isMinOn hne
      (continuous_stemRatio n).continuousOn
    have hpos : 0 < stemRatio n x₀ := (stemRatio_pos_iff n x₀).2 (fun h ↦ hx₀ (h ▸ h0))
    refine ⟨stemRatio n x₀, hpos, fun x hx ↦ ?_⟩
    by_contra hxU
    exact not_lt_of_ge (hmin hxU) hx
  · refine ⟨1, zero_lt_one, fun x _ ↦ ?_⟩
    by_contra hxU
    exact hne ⟨x, hxU⟩

end RigidSubtree

/-! ### Base-space dense sequences and punctured connectedness -/

namespace RigidAttachmentsConstruction

/-- Injective countable dense sequence in the unit square `I × I`. -/
def squareDenseSeq (n : ℕ) : I × I :=
  (dyadicI (Nat.unpair n).1, dyadicI (Nat.unpair n).2)

private theorem squareDenseSeq_injective : Injective squareDenseSeq := fun n₁ n₂ h ↦ by
  have h1 : dyadic (Nat.unpair n₁).1 = dyadic (Nat.unpair n₂).1 :=
    congrArg (fun p : I × I ↦ (p.1 : ℝ)) h
  have h2 : dyadic (Nat.unpair n₁).2 = dyadic (Nat.unpair n₂).2 :=
    congrArg (fun p : I × I ↦ (p.2 : ℝ)) h
  have hu : Nat.unpair n₁ = Nat.unpair n₂ :=
    Prod.ext (dyadic_injective h1) (dyadic_injective h2)
  have hp := congrArg (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) hu
  simpa only [Nat.pair_unpair] using hp

private theorem exists_dyadicI_in_open {U : Set I} (hUo : IsOpen U) {x : I} (hxU : x ∈ U) :
    ∃ m : ℕ, dyadicI m ∈ U := by
  obtain ⟨r, hrpos, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
  let lo : ℝ := max 0 ((x : ℝ) - r)
  let hi : ℝ := min 1 ((x : ℝ) + r)
  have hlohi : lo < hi := by
    simp only [lo, hi, max_lt_iff, lt_min_iff]
    exact ⟨⟨zero_lt_one, by linarith [x.property.1, x.property.2]⟩,
      ⟨by linarith [x.property.1, x.property.2], by linarith⟩⟩
  obtain ⟨m, hm1, hm2⟩ := exists_dyadic_btwn (le_max_left _ _) hlohi (min_le_left _ _)
  refine ⟨m, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
  have h1 : (x : ℝ) - r < dyadic m := lt_of_le_of_lt (le_max_right _ _) hm1
  have h2 : dyadic m < (x : ℝ) + r := lt_of_lt_of_le hm2 (min_le_right _ _)
  change -r < dyadic m - (x : ℝ) ∧ dyadic m - (x : ℝ) < r
  exact ⟨by linarith, by linarith⟩

private theorem squareDenseSeq_dense : Dense (range squareDenseSeq) := by
  rw [dense_iff_inter_open]
  intro W hWo ⟨p, hpW⟩
  obtain ⟨U, V, hUo, hVo, hp1, hp2, hUV⟩ := isOpen_prod_iff.1 hWo p.1 p.2 hpW
  obtain ⟨m₁, hm₁⟩ := exists_dyadicI_in_open hUo hp1
  obtain ⟨m₂, hm₂⟩ := exists_dyadicI_in_open hVo hp2
  exact ⟨squareDenseSeq (Nat.pair m₁ m₂), hUV ⟨by simpa [squareDenseSeq] using hm₁,
    by simpa only [squareDenseSeq, Nat.unpair_pair] using hm₂⟩, Nat.pair m₁ m₂, rfl⟩

/-- Every point-complement of the unit square `I × I` is connected. -/
private theorem isPreconnected_compl_square (p : I × I) : IsPreconnected ({p}ᶜ : Set (I × I)) := by
  let c1 : I := if p.1 = 0 then 1 else 0
  let c2 : I := if p.2 = 0 then 1 else 0
  have hc1 : c1 ≠ p.1 := by
    dsimp [c1]; split_ifs with h <;> [exact h ▸ one_ne_zero; exact Ne.symm h]
  have hc2 : c2 ≠ p.2 := by
    dsimp [c2]; split_ifs with h <;> [exact h ▸ one_ne_zero; exact Ne.symm h]
  let base : I × I := (c1, c2)
  have hbase : base ∈ ({p}ᶜ : Set (I × I)) := fun h ↦ hc1 (congrArg Prod.fst h)
  have hseg : ∀ (a b : I), Continuous (fun t : I ↦
      (⟨(1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ),
        by nlinarith [t.property.1, t.property.2, a.property.1, b.property.1],
        by nlinarith [t.property.1, t.property.2, a.property.2, b.property.2]⟩ : I)) :=
    fun _ _ ↦ Continuous.subtype_mk (by fun_prop) _
  refine RigidAttachment.isPreconnected_of_paths_to_set isPreconnected_singleton
    (singleton_subset_iff.2 hbase) ?_
  intro q hq
  by_cases h1 : q.1 ≠ p.1
  · let mid : I × I := (q.1, c2)
    let γ1 : Path q mid :=
      { toFun := fun t ↦ (q.1, ⟨(1 - (t : ℝ)) * (q.2 : ℝ) + (t : ℝ) * (c2 : ℝ),
          by nlinarith [t.property.1, t.property.2, q.2.property.1, c2.property.1],
          by nlinarith [t.property.1, t.property.2, q.2.property.2, c2.property.2]⟩)
        continuous_toFun := continuous_const.prodMk (hseg q.2 c2)
        source' := by refine Prod.ext rfl (Subtype.ext ?_); simp only [Icc.coe_zero, sub_zero,
            one_mul, zero_mul, add_zero]
        target' := by refine Prod.ext rfl (Subtype.ext ?_); simp [mid] }
    let γ2 : Path mid base :=
      { toFun := fun t ↦ (⟨(1 - (t : ℝ)) * (q.1 : ℝ) + (t : ℝ) * (c1 : ℝ),
          by nlinarith [t.property.1, t.property.2, q.1.property.1, c1.property.1],
          by nlinarith [t.property.1, t.property.2, q.1.property.2, c1.property.2]⟩, c2)
        continuous_toFun := (hseg q.1 c1).prodMk continuous_const
        source' := by refine Prod.ext (Subtype.ext ?_) rfl; simp only [Icc.coe_zero, sub_zero,
            one_mul, zero_mul, add_zero, mid]
        target' := by refine Prod.ext (Subtype.ext ?_) rfl; simp [base] }
    have hγ1_fst : ∀ s : I, (γ1 s).1 = q.1 := fun _ ↦ rfl
    have hγ2_snd : ∀ s : I, (γ2 s).2 = c2 := fun _ ↦ rfl
    refine ⟨base, rfl, γ1.trans γ2, ?_⟩
    rintro _ ⟨t, rfl⟩ heq
    rw [mem_singleton_iff] at heq
    simp only [Path.trans_apply] at heq
    split_ifs at heq
    · exact h1 ((hγ1_fst _).symm.trans (congrArg Prod.fst heq))
    · exact hc2 ((hγ2_snd _).symm.trans (congrArg Prod.snd heq))
  · push Not at h1
    have h2 : q.2 ≠ p.2 := fun h2 ↦ hq (Prod.ext h1 h2)
    let mid : I × I := (c1, q.2)
    let γ1 : Path q mid :=
      { toFun := fun t ↦ (⟨(1 - (t : ℝ)) * (q.1 : ℝ) + (t : ℝ) * (c1 : ℝ),
          by nlinarith [t.property.1, t.property.2, q.1.property.1, c1.property.1],
          by nlinarith [t.property.1, t.property.2, q.1.property.2, c1.property.2]⟩, q.2)
        continuous_toFun := (hseg q.1 c1).prodMk continuous_const
        source' := by refine Prod.ext (Subtype.ext ?_) rfl; simp only [Icc.coe_zero, sub_zero,
            one_mul, zero_mul, add_zero]
        target' := by refine Prod.ext (Subtype.ext ?_) rfl; simp [mid] }
    let γ2 : Path mid base :=
      { toFun := fun t ↦ (c1, ⟨(1 - (t : ℝ)) * (q.2 : ℝ) + (t : ℝ) * (c2 : ℝ),
          by nlinarith [t.property.1, t.property.2, q.2.property.1, c2.property.1],
          by nlinarith [t.property.1, t.property.2, q.2.property.2, c2.property.2]⟩)
        continuous_toFun := continuous_const.prodMk (hseg q.2 c2)
        source' := by refine Prod.ext rfl (Subtype.ext ?_); simp only [Icc.coe_zero, sub_zero,
            one_mul, zero_mul, add_zero, mid]
        target' := by refine Prod.ext rfl (Subtype.ext ?_); simp [base] }
    have hγ1_snd : ∀ s : I, (γ1 s).2 = q.2 := fun _ ↦ rfl
    have hγ2_fst : ∀ s : I, (γ2 s).1 = c1 := fun _ ↦ rfl
    refine ⟨base, rfl, γ1.trans γ2, ?_⟩
    rintro _ ⟨t, rfl⟩ heq
    rw [mem_singleton_iff] at heq
    simp only [Path.trans_apply] at heq
    split_ifs at heq
    · exact h2 ((hγ1_snd _).symm.trans (congrArg Prod.snd heq))
    · exact hc1 ((hγ2_fst _).symm.trans (congrArg Prod.fst heq))

/-- Encode a finite list `L : List ℕ` as a sequence in `ℕ → I` with positive dyadic prefix and
trailing zeros. -/
def listToHilbert (L : List ℕ) : ℕ → I :=
  fun i ↦ if h : i < L.length then dyadicI L[i] else 0

private theorem listToHilbert_injective : Injective listToHilbert := by
  intro L₁ L₂ h
  have hlen : L₁.length = L₂.length := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := congrArg (fun f : ℕ → I ↦ (f L₁.length : ℝ)) h
      simp only [listToHilbert, lt_self_iff_false, ↓reduceDIte, hlt, Set.Icc.coe_zero,
        dyadicI] at this
      linarith [dyadic_pos L₂[L₁.length]]
    · have := congrArg (fun f : ℕ → I ↦ (f L₂.length : ℝ)) h
      simp only [listToHilbert, lt_self_iff_false, ↓reduceDIte, hgt, Set.Icc.coe_zero,
        dyadicI] at this
      linarith [dyadic_pos L₁[L₂.length]]
  refine List.ext_get hlen fun i h1 h2 ↦ ?_
  have := congrArg (fun f : ℕ → I ↦ (f i : ℝ)) h
  simp only [listToHilbert, h1, h2, ↓reduceDIte, dyadicI] at this
  exact dyadic_injective this

/-- Injective countable dense sequence in the Hilbert cube `ℕ → I`. -/
def hilbertCubeDenseSeq (n : ℕ) : ℕ → I :=
  listToHilbert (Denumerable.ofNat (List ℕ) n)

private theorem hilbertCubeDenseSeq_injective : Injective hilbertCubeDenseSeq :=
  listToHilbert_injective.comp (Denumerable.eqv (List ℕ)).symm.injective

private theorem hilbertCubeDenseSeq_dense : Dense (range hilbertCubeDenseSeq) := by
  classical
  rw [dense_iff_inter_open]
  intro W hWo ⟨x, hxW⟩
  obtain ⟨F, u, hu, hFsub⟩ := (isOpen_pi_iff.1 hWo) x hxW
  let N : ℕ := F.sup id + 1
  have hpick : ∀ i : Fin N, ∃ m : ℕ, dyadicI m ∈ if h : i.val ∈ F then u i.val else univ :=
    fun i ↦ by
      by_cases hi : i.val ∈ F
      · rw [dite_eq_left hi]
        exact exists_dyadicI_in_open (hu i.val hi).1 (hu i.val hi).2
      · rw [dite_eq_right hi]; exact ⟨0, trivial⟩
  choose f hf using hpick
  let L : List ℕ := List.ofFn f
  let n : ℕ := Encodable.encode L
  have hof : Denumerable.ofNat (List ℕ) n = L := by simp only [Denumerable.ofNat_encode, n]
  refine ⟨hilbertCubeDenseSeq n, hFsub fun i hiF ↦ ?_, n, rfl⟩
  have hiF' : i ∈ F := hiF
  have hiN : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hiF')
  have hval : hilbertCubeDenseSeq n i = dyadicI (f ⟨i, hiN⟩) := by
    have hltL : i < L.length := by rw [List.length_ofFn]; exact hiN
    rw [hilbertCubeDenseSeq, hof, listToHilbert, dite_eq_left hltL]
    exact congrArg dyadicI (List.getElem_ofFn (f := f) (i := i) hltL)
  rw [hval]
  simpa only [hiF', ↓reduceDIte] using hf ⟨i, hiN⟩

/-- Every point-complement of the Hilbert cube `ℕ → I` is connected. -/
private theorem isPreconnected_compl_hilbertCube (p : ℕ → I) :
    IsPreconnected ({p}ᶜ : Set (ℕ → I)) := by
  let c : ℕ → I := fun i ↦ if p i = 0 then 1 else 0
  have hc : ∀ i, c i ≠ p i := fun i ↦ by
    dsimp [c]; split_ifs with h <;> [exact h ▸ one_ne_zero; exact Ne.symm h]
  have hc_mem : c ∈ ({p}ᶜ : Set (ℕ → I)) := fun h ↦ hc 0 (congrFun h 0)
  have hseg : ∀ (a b : I), Continuous (fun t : I ↦
      (⟨(1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ),
        by nlinarith [t.property.1, t.property.2, a.property.1, b.property.1],
        by nlinarith [t.property.1, t.property.2, a.property.2, b.property.2]⟩ : I)) :=
    fun _ _ ↦ Continuous.subtype_mk (by fun_prop) _
  refine RigidAttachment.isPreconnected_of_paths_to_set isPreconnected_singleton
    (singleton_subset_iff.2 hc_mem) ?_
  intro q hq
  have hex : ∃ j : ℕ, q j ≠ p j := by
    by_contra hall; push Not at hall; exact hq (funext hall)
  obtain ⟨j, hj⟩ := hex
  let mid : ℕ → I := Function.update c j (q j)
  let γ1 : Path q mid :=
    { toFun := fun t i ↦ if i = j then q j else
        ⟨(1 - (t : ℝ)) * (q i : ℝ) + (t : ℝ) * (c i : ℝ),
          by nlinarith [t.property.1, t.property.2, (q i).property.1, (c i).property.1],
          by nlinarith [t.property.1, t.property.2, (q i).property.2, (c i).property.2]⟩
      continuous_toFun := continuous_pi fun i ↦ by
        by_cases hi : i = j
        · simp only [hi, ↓reduceIte]; exact continuous_const
        · simp only [hi, ↓reduceIte]; exact hseg (q i) (c i)
      source' := funext fun i ↦ by
        by_cases hi : i = j
        · subst hi; simp only [↓reduceIte]
        · simp only [hi, ↓reduceIte]; apply Subtype.ext; simp only [Icc.coe_zero, sub_zero,
            one_mul, zero_mul, add_zero]
      target' := funext fun i ↦ by
        by_cases hi : i = j
        · subst hi; simp only [↓reduceIte, update_self, mid]
        · simp only [hi, ↓reduceIte, mid, Function.update_of_ne hi]; apply Subtype.ext; simp }
  let γ2 : Path mid c :=
    { toFun := fun t i ↦ if i = j then
        ⟨(1 - (t : ℝ)) * (q j : ℝ) + (t : ℝ) * (c j : ℝ),
          by nlinarith [t.property.1, t.property.2, (q j).property.1, (c j).property.1],
          by nlinarith [t.property.1, t.property.2, (q j).property.2, (c j).property.2]⟩
        else c i
      continuous_toFun := continuous_pi fun i ↦ by
        by_cases hi : i = j
        · simp only [hi, ↓reduceIte]; exact hseg (q j) (c j)
        · simp only [hi, ↓reduceIte]; exact continuous_const
      source' := funext fun i ↦ by
        by_cases hi : i = j
        · subst hi; simp only [↓reduceIte, mid, Function.update_self]; apply Subtype.ext; simp
        · simp only [hi, ↓reduceIte, ne_eq, not_false_eq_true, update_of_ne, mid]
      target' := funext fun i ↦ by
        by_cases hi : i = j
        · subst hi; simp only [↓reduceIte]; apply Subtype.ext; simp only [Icc.coe_one, sub_self,
            zero_mul, one_mul, zero_add]
        · simp only [hi, ↓reduceIte] }
  have hγ1_j : ∀ s : I, γ1 s j = q j := fun s ↦ by
    change (if j = j then q j else _) = q j; simp only [↓reduceIte]
  have hγ2_j1 : ∀ s : I, γ2 s (j + 1) = c (j + 1) := fun s ↦ by
    change (if j + 1 = j then _ else c (j + 1)) = c (j + 1); simp only [Nat.add_eq_left,
        one_ne_zero, ↓reduceIte]
  refine ⟨c, rfl, γ1.trans γ2, ?_⟩
  rintro _ ⟨t, rfl⟩ heq
  rw [mem_singleton_iff] at heq
  simp only [Path.trans_apply] at heq
  split_ifs at heq
  · exact hj ((hγ1_j _).symm.trans (congrFun heq j))
  · exact hc (j + 1) ((hγ2_j1 _).symm.trans (congrFun heq (j + 1)))

/-- An injective enumeration of a dense set of nonzero real numbers `± (q + dyadic s)`. -/
def realNonzero (m : ℕ) : ℝ :=
  let p := Nat.unpair m
  (if p.1 % 2 = 0 then (1 : ℝ) else -1) * (((p.1 / 2 : ℕ) : ℝ) + dyadic p.2)

private theorem realNonzero_ne_zero (m : ℕ) : realNonzero m ≠ 0 := by
  unfold realNonzero
  dsimp only
  have hpos : (0 : ℝ) < (((Nat.unpair m).1 / 2 : ℕ) : ℝ) + dyadic (Nat.unpair m).2 := by
    have := dyadic_pos (Nat.unpair m).2; positivity
  split_ifs <;> linarith

private theorem realNonzero_injective : Injective realNonzero := by
  intro m₁ m₂ h
  unfold realNonzero at h
  dsimp only at h
  set p₁ := Nat.unpair m₁
  set p₂ := Nat.unpair m₂
  have hd1 := dyadic_pos p₁.2
  have hd1' := dyadic_lt_one p₁.2
  have hd2 := dyadic_pos p₂.2
  have hd2' := dyadic_lt_one p₂.2
  have hpos1 : (0 : ℝ) < ((p₁.1 / 2 : ℕ) : ℝ) + dyadic p₁.2 := by positivity
  have hpos2 : (0 : ℝ) < ((p₂.1 / 2 : ℕ) : ℝ) + dyadic p₂.2 := by positivity
  have hpar : p₁.1 % 2 = p₂.1 % 2 := by
    by_cases h1 : p₁.1 % 2 = 0 <;> by_cases h2 : p₂.1 % 2 = 0
    · omega
    · simp only [h1, h2, ↓reduceIte] at h; linarith
    · simp only [h1, h2, ↓reduceIte] at h; linarith
    · omega
  have hmag : ((p₁.1 / 2 : ℕ) : ℝ) + dyadic p₁.2 = ((p₂.1 / 2 : ℕ) : ℝ) + dyadic p₂.2 := by
    by_cases h1 : p₁.1 % 2 = 0
    · have h2 : p₂.1 % 2 = 0 := by omega
      simpa only [h1, ↓reduceIte, one_mul, h2] using h
    · have h2 : ¬p₂.1 % 2 = 0 := by omega
      simp only [h1, h2, ↓reduceIte] at h; linarith
  have hdiv : p₁.1 / 2 = p₂.1 / 2 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle : ((p₁.1 / 2 : ℕ) : ℝ) + 1 ≤ ((p₂.1 / 2 : ℕ) : ℝ) := by exact_mod_cast hlt
      linarith
    · have hle : ((p₂.1 / 2 : ℕ) : ℝ) + 1 ≤ ((p₁.1 / 2 : ℕ) : ℝ) := by exact_mod_cast hgt
      linarith
  have hp1 : p₁.1 = p₂.1 := by omega
  have hp2 : p₁.2 = p₂.2 := dyadic_injective (by rw [hdiv] at hmag; linarith)
  have hu : p₁ = p₂ := Prod.ext hp1 hp2
  have hpair := congrArg (fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2) hu
  simpa [p₁, p₂] using hpair

private theorem exists_realNonzero_in_open {U : Set ℝ} (hUo : IsOpen U) {x : ℝ} (hxU : x ∈ U) :
    ∃ m : ℕ, realNonzero m ∈ U := by
  obtain ⟨r, hrpos, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
  -- Pick a point `y ∈ (x - r, x + r)` with `y ≠ 0`, and a radius `δ > 0` keeping `(y - δ, y + δ)`
  -- on one side of `0` inside `Ioo (x - r) (x + r)`.
  let y : ℝ := if x = 0 then r / 2 else x
  have hy_ne : y ≠ 0 := by
    dsimp only [y]
    split_ifs with h
    · positivity
    · exact h
  have hy_dist : |y - x| < r := by
    dsimp only [y]; split_ifs with h
    · rw [h, sub_zero, abs_of_pos (half_pos hrpos)]; linarith
    · rw [sub_self, abs_zero]; exact hrpos
  let δ : ℝ := min (r - |y - x|) |y| / 2
  have hδpos : 0 < δ := half_pos (lt_min (by linarith) (abs_pos.2 hy_ne))
  have hδ_le_r : δ ≤ r - |y - x| := by
    have : min (r - |y - x|) |y| ≤ r - |y - x| := min_le_left _ _
    dsimp only [δ]; linarith
  have hδ_lt_y : δ < |y| := by
    have : min (r - |y - x|) |y| ≤ |y| := min_le_right _ _
    have : 0 < |y| := abs_pos.2 hy_ne
    dsimp only [δ]; linarith
  let z : ℝ := |y|
  have hzpos : 0 < z := abs_pos.2 hy_ne
  let k : ℕ := Nat.floor z
  have hk1 : (k : ℝ) ≤ z := Nat.floor_le hzpos.le
  have hk2 : z < (k : ℝ) + 1 := Nat.lt_floor_add_one z
  let lo : ℝ := max 0 (z - δ - (k : ℝ))
  let hi : ℝ := min 1 (z + δ - (k : ℝ))
  have hlohi : lo < hi := by
    simp only [lo, hi, max_lt_iff, lt_min_iff]
    exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨s, hs1, hs2⟩ := exists_dyadic_btwn (le_max_left _ _) hlohi (min_le_left _ _)
  have hclose : |((k : ℝ) + dyadic s) - z| < δ := by
    rw [abs_lt]
    have h1 : z - δ - (k : ℝ) < dyadic s := lt_of_le_of_lt (le_max_right _ _) hs1
    have h2 : dyadic s < z + δ - (k : ℝ) := lt_of_lt_of_le hs2 (min_le_right _ _)
    exact ⟨by linarith, by linarith⟩
  by_cases hypos : 0 < y
  · let m : ℕ := Nat.pair (2 * k) s
    refine ⟨m, hball ?_⟩
    have hval : realNonzero m = (k : ℝ) + dyadic s := by
      unfold realNonzero
      simp only [Nat.unpair_pair, Nat.mul_mod_right, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero,
          not_false_eq_true, mul_div_cancel_left₀, one_mul, m]
    rw [hval, Metric.mem_ball, Real.dist_eq]
    have hz_eq : z = y := abs_of_pos hypos
    rw [hz_eq] at hclose
    have htri : |(k : ℝ) + dyadic s - x| ≤ |(k : ℝ) + dyadic s - y| + |y - x| := by
      have : (k : ℝ) + dyadic s - x = ((k : ℝ) + dyadic s - y) + (y - x) := by ring
      rw [this]; exact abs_add_le _ _
    linarith
  · have hyneg : y < 0 := lt_of_le_of_ne (not_lt.1 hypos) hy_ne
    let m : ℕ := Nat.pair (2 * k + 1) s
    refine ⟨m, hball ?_⟩
    have hval : realNonzero m = -((k : ℝ) + dyadic s) := by
      unfold realNonzero
      have hmod : (2 * k + 1) % 2 = 1 := by omega
      have hdiv : (2 * k + 1) / 2 = k := by omega
      simp only [Nat.unpair_pair, hmod, one_ne_zero, ↓reduceIte, hdiv, neg_mul, one_mul,
          neg_add_rev, m]
    rw [hval, Metric.mem_ball, Real.dist_eq]
    have hz_eq : z = -y := abs_of_neg hyneg
    rw [hz_eq] at hclose
    have hclose' : |-((k : ℝ) + dyadic s) - y| < δ := by
      have : -((k : ℝ) + dyadic s) - y = -(((k : ℝ) + dyadic s) - -y) := by ring
      rw [this, abs_neg]; exact hclose
    have htri : |-((k : ℝ) + dyadic s) - x| ≤ |-((k : ℝ) + dyadic s) - y| + |y - x| := by
      have : -((k : ℝ) + dyadic s) - x = (-((k : ℝ) + dyadic s) - y) + (y - x) := by ring
      rw [this]; exact abs_add_le _ _
    linarith

/-- Encode a finite list `L : List ℕ` as a sequence in `ℕ → ℝ` with nonzero prefix and trailing
zeros. -/
def listToRealPower (L : List ℕ) : ℕ → ℝ :=
  fun i ↦ if h : i < L.length then realNonzero L[i] else 0

private theorem listToRealPower_injective : Injective listToRealPower := by
  intro L₁ L₂ h
  have hlen : L₁.length = L₂.length := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have := congrFun h L₁.length
      simp only [listToRealPower, lt_self_iff_false, ↓reduceDIte, hlt] at this
      exact realNonzero_ne_zero _ this.symm
    · have := congrFun h L₂.length
      simp only [listToRealPower, lt_self_iff_false, ↓reduceDIte, hgt] at this
      exact realNonzero_ne_zero _ this
  refine List.ext_get hlen fun i h1 h2 ↦ ?_
  have := congrFun h i
  simp only [listToRealPower, h1, h2, ↓reduceDIte] at this
  exact realNonzero_injective this

/-- Injective countable dense sequence in the countable real power `ℕ → ℝ`. -/
def realPowerDenseSeq (n : ℕ) : ℕ → ℝ :=
  listToRealPower (Denumerable.ofNat (List ℕ) n)

private theorem realPowerDenseSeq_injective : Injective realPowerDenseSeq :=
  listToRealPower_injective.comp (Denumerable.eqv (List ℕ)).symm.injective

private theorem realPowerDenseSeq_dense : Dense (range realPowerDenseSeq) := by
  classical
  rw [dense_iff_inter_open]
  intro W hWo ⟨x, hxW⟩
  obtain ⟨F, u, hu, hFsub⟩ := (isOpen_pi_iff.1 hWo) x hxW
  let N : ℕ := F.sup id + 1
  have hpick : ∀ i : Fin N, ∃ m : ℕ, realNonzero m ∈ if h : i.val ∈ F then u i.val else univ :=
    fun i ↦ by
      by_cases hi : i.val ∈ F
      · rw [dite_eq_left hi]
        exact exists_realNonzero_in_open (hu i.val hi).1 (hu i.val hi).2
      · rw [dite_eq_right hi]; exact ⟨0, trivial⟩
  choose f hf using hpick
  let L : List ℕ := List.ofFn f
  let n : ℕ := Encodable.encode L
  have hof : Denumerable.ofNat (List ℕ) n = L := by simp only [Denumerable.ofNat_encode, n]
  refine ⟨realPowerDenseSeq n, hFsub fun i hiF ↦ ?_, n, rfl⟩
  have hiF' : i ∈ F := hiF
  have hiN : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hiF')
  have hval : realPowerDenseSeq n i = realNonzero (f ⟨i, hiN⟩) := by
    have hltL : i < L.length := by rw [List.length_ofFn]; exact hiN
    rw [realPowerDenseSeq, hof, listToRealPower, dite_eq_left hltL]
    exact congrArg realNonzero (List.getElem_ofFn (f := f) (i := i) hltL)
  rw [hval]
  simpa only [hiF', ↓reduceDIte] using hf ⟨i, hiN⟩

/-- Every point-complement of `ℕ → ℝ` is connected. -/
private theorem isPreconnected_compl_realPower (p : ℕ → ℝ) :
    IsPreconnected ({p}ᶜ : Set (ℕ → ℝ)) := by
  let c : ℕ → ℝ := fun i ↦ p i + 1
  have hc : ∀ i, c i ≠ p i := fun i h ↦ by dsimp only [c] at h; linarith
  have hc_mem : c ∈ ({p}ᶜ : Set (ℕ → ℝ)) := fun h ↦ hc 0 (congrFun h 0)
  refine RigidAttachment.isPreconnected_of_paths_to_set isPreconnected_singleton
    (singleton_subset_iff.2 hc_mem) ?_
  intro q hq
  have hex : ∃ j : ℕ, q j ≠ p j := by
    by_contra hall; push Not at hall; exact hq (funext hall)
  obtain ⟨j, hj⟩ := hex
  let mid : ℕ → ℝ := Function.update c j (q j)
  let γ1 : Path q mid :=
    { toFun := fun t i ↦ if i = j then q j else (1 - (t : ℝ)) * q i + (t : ℝ) * c i
      continuous_toFun := continuous_pi fun i ↦ by
        by_cases hi : i = j
        · simp only [hi, ↓reduceIte]; exact continuous_const
        · simp only [hi, ↓reduceIte]; fun_prop
      source' := funext fun i ↦ by by_cases hi : i = j <;> simp [hi]
      target' := funext fun i ↦ by
        by_cases hi : i = j
        · subst hi; simp only [↓reduceIte, update_self, mid]
        · simp [hi, mid] }
  let γ2 : Path mid c :=
    { toFun := fun t i ↦ if i = j then (1 - (t : ℝ)) * q j + (t : ℝ) * c j else c i
      continuous_toFun := continuous_pi fun i ↦ by
        by_cases hi : i = j
        · simp only [hi, ↓reduceIte]; fun_prop
        · simp only [hi, ↓reduceIte]; exact continuous_const
      source' := funext fun i ↦ by
        by_cases hi : i = j
        · subst hi; simp only [↓reduceIte, Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero,
            update_self, mid]
        · simp only [hi, ↓reduceIte, ne_eq, not_false_eq_true, update_of_ne, mid]
      target' := funext fun i ↦ by by_cases hi : i = j <;> simp [hi] }
  have hγ1_j : ∀ s : I, γ1 s j = q j := fun s ↦ by
    change (if j = j then q j else _) = q j; simp only [↓reduceIte]
  have hγ2_j1 : ∀ s : I, γ2 s (j + 1) = c (j + 1) := fun s ↦ by
    change (if j + 1 = j then _ else c (j + 1)) = c (j + 1); simp only [Nat.add_eq_left,
        one_ne_zero, ↓reduceIte]
  refine ⟨c, rfl, γ1.trans γ2, ?_⟩
  rintro _ ⟨t, rfl⟩ heq
  rw [mem_singleton_iff] at heq
  simp only [Path.trans_apply] at heq
  split_ifs at heq
  · exact hj ((hγ1_j _).symm.trans (congrFun heq j))
  · exact hc (j + 1) ((hγ2_j1 _).symm.trans (congrFun heq (j + 1)))

/-- Compact product bound for covering dimension: `CoveringDimLe (I × I) 3`. -/
private theorem coveringDimLe_unitInterval_sq : CoveringDimLe (I × I) 3 := by
  classical
  intro m U hUo hUcov
  -- Use Lebesgue number on `I × I` with uniform grid `(N + 1) × (N + 1)` of open squares of
  -- overlap order `≤ 2 × 2 = 4`.
  obtain ⟨δ, hδpos, hLeb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hUo
    (hUcov ▸ Subset.rfl)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show (0 : ℝ) < δ / 3 by linarith)
  have hNpos : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  let step : ℝ := 1 / ((N : ℝ) + 1)
  have hstep_pos : 0 < step := by positivity
  have hmul : ((N : ℝ) + 1) * step = 1 := mul_one_div_cancel hNpos.ne'
  let J : Fin (N + 1) → Set I := fun k ↦
    Subtype.val ⁻¹' Ioo ((k.val : ℝ) * step - step / 4) (((k.val : ℝ) + 1) * step + step / 4)
  have hJo : ∀ k, IsOpen (J k) := fun k ↦ isOpen_Ioo.preimage continuous_subtypeVal
  have hJcov : ∀ x : I, ∃ k : Fin (N + 1), x ∈ J k := fun x ↦ by
    let k0 : ℕ := min N (Nat.floor ((x : ℝ) * ((N : ℝ) + 1)))
    refine ⟨⟨k0, Nat.lt_succ_of_le (min_le_left _ _)⟩, ?_⟩
    simp only [J, mem_preimage, mem_Ioo]
    by_cases hle : Nat.floor ((x : ℝ) * ((N : ℝ) + 1)) ≤ N
    · have hk0eq : k0 = Nat.floor ((x : ℝ) * ((N : ℝ) + 1)) := min_eq_right hle
      have hfl1 : (k0 : ℝ) ≤ (x : ℝ) * ((N : ℝ) + 1) := by
        rw [hk0eq]; exact Nat.floor_le (mul_nonneg x.property.1 hNpos.le)
      have hfl2 : (x : ℝ) * ((N : ℝ) + 1) < (k0 : ℝ) + 1 := by
        rw [hk0eq]; exact Nat.lt_floor_add_one _
      have h1 : (k0 : ℝ) * step ≤ (x : ℝ) := by
        calc (k0 : ℝ) * step ≤ ((x : ℝ) * ((N : ℝ) + 1)) * step :=
              mul_le_mul_of_nonneg_right hfl1 hstep_pos.le
          _ = (x : ℝ) * (((N : ℝ) + 1) * step) := by ring
          _ = (x : ℝ) := by rw [hmul, mul_one]
      have h2 : (x : ℝ) < ((k0 : ℝ) + 1) * step := by
        calc (x : ℝ) = (x : ℝ) * (((N : ℝ) + 1) * step) := by rw [hmul, mul_one]
          _ = ((x : ℝ) * ((N : ℝ) + 1)) * step := by ring
          _ < ((k0 : ℝ) + 1) * step := mul_lt_mul_of_pos_right hfl2 hstep_pos
      exact ⟨by linarith, by linarith⟩
    · have hgt : N < Nat.floor ((x : ℝ) * ((N : ℝ) + 1)) := not_le.1 hle
      have hk0eq : k0 = N := min_eq_left hgt.le
      have hfl1 : (N : ℝ) ≤ (x : ℝ) * ((N : ℝ) + 1) :=
        le_trans (by exact_mod_cast hgt.le) (Nat.floor_le (mul_nonneg x.property.1 hNpos.le))
      have h1 : (N : ℝ) * step ≤ (x : ℝ) := by
        calc (N : ℝ) * step ≤ ((x : ℝ) * ((N : ℝ) + 1)) * step :=
              mul_le_mul_of_nonneg_right hfl1 hstep_pos.le
          _ = (x : ℝ) * (((N : ℝ) + 1) * step) := by ring
          _ = (x : ℝ) := by rw [hmul, mul_one]
      rw [hk0eq]
      exact ⟨by linarith, by linarith [x.property.2]⟩
  have hcardJ : ∀ x : I, {k : Fin (N + 1) | x ∈ J k}.ncard ≤ 2 := fun x ↦ by
    have hpair : ∀ k₁ k₂ : Fin (N + 1), x ∈ J k₁ → x ∈ J k₂ → (k₁.val : ℝ) < (k₂.val : ℝ) + 2 := by
      intro k₁ k₂ h1 h2
      simp only [J, mem_preimage, mem_Ioo] at h1 h2
      have hdiff : ((k₁.val : ℝ) - (k₂.val : ℝ) - 3 / 2) * step < 0 := by linarith
      nlinarith
    by_cases hne : ({k : Fin (N + 1) | x ∈ J k}).Nonempty
    · have hfin : ({k : Fin (N + 1) | x ∈ J k}).Finite := toFinite _
      let S : Finset (Fin (N + 1)) := hfin.toFinset
      have hSne : S.Nonempty := hfin.toFinset_nonempty.2 hne
      let kmin := S.min' hSne
      have hkmin : x ∈ J kmin := hfin.mem_toFinset.1 (S.min'_mem hSne)
      have hsub : {k : Fin (N + 1) | x ∈ J k} ⊆
          {kmin, ⟨min N (kmin.val + 1), Nat.lt_succ_of_le (min_le_left _ _)⟩} := by
        intro k hk
        have hge : kmin.val ≤ k.val := S.min'_le k (hfin.mem_toFinset.2 hk)
        have hltN : k.val < kmin.val + 2 := by exact_mod_cast hpair k kmin hk hkmin
        rcases (show k.val = kmin.val ∨ k.val = kmin.val + 1 by omega) with heq | heq
        · exact Or.inl (Fin.ext heq)
        · refine Or.inr (Fin.ext ?_)
          change k.val = min N (kmin.val + 1)
          have hkN : k.val ≤ N := Nat.lt_succ_iff.1 k.isLt
          omega
      exact (ncard_le_ncard hsub (toFinite _)).trans ((ncard_insert_le _ _).trans (by simp))
    · rw [not_nonempty_iff_eq_empty.1 hne, ncard_empty]; exact Nat.zero_le 2
  let Q : Fin (N + 1) × Fin (N + 1) → Set (I × I) := fun ab ↦ J ab.1 ×ˢ J ab.2
  have hQsub : ∀ ab, ∃ i : Fin m, Q ab ⊆ U i := fun ab ↦ by
    let c : Fin (N + 1) → I := fun k ↦
      ⟨min 1 (((k.val : ℝ) + 1 / 2) * step), le_min zero_le_one (by positivity), min_le_left _ _⟩
    have hc_eq : ∀ k : Fin (N + 1), (c k : ℝ) = ((k.val : ℝ) + 1 / 2) * step := fun k ↦ by
      apply min_eq_right
      have hk_le : (k.val : ℝ) ≤ (N : ℝ) := by exact_mod_cast Nat.lt_succ_iff.1 k.isLt
      calc ((k.val : ℝ) + 1 / 2) * step ≤ ((N : ℝ) + 1) * step :=
            mul_le_mul_of_nonneg_right (by linarith) hstep_pos.le
        _ = 1 := hmul
    obtain ⟨i, hi⟩ := hLeb (c ab.1, c ab.2) trivial
    refine ⟨i, fun y hy ↦ hi ?_⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    simp only [Q, mem_prod, J, mem_preimage, mem_Ioo] at hy
    constructor <;>
    · rw [Subtype.dist_eq, Real.dist_eq, hc_eq, abs_lt]
      constructor <;> linarith [hy.1.1, hy.1.2, hy.2.1, hy.2.2, hN]
  choose idx hidx using hQsub
  let V : Fin m → Set (I × I) := fun i ↦ ⋃ (ab : Fin (N + 1) × Fin (N + 1)) (_ : idx ab = i), Q ab
  refine ⟨V, fun i ↦ isOpen_iUnion fun ab ↦ isOpen_iUnion fun _ ↦ (hJo ab.1).prod (hJo ab.2),
    fun i x hx ↦ by obtain ⟨ab, rfl, hab⟩ := mem_iUnion₂.1 hx; exact hidx ab hab, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨k₁, hk₁⟩ := hJcov x.1
    obtain ⟨k₂, hk₂⟩ := hJcov x.2
    exact mem_iUnion.2 ⟨idx (k₁, k₂), mem_iUnion₂.2 ⟨(k₁, k₂), rfl, hk₁, hk₂⟩⟩
  · intro x
    have hsubV : {i : Fin m | x ∈ V i} ⊆ idx '' ({k : Fin (N + 1) | x.1 ∈ J k} ×ˢ
        {k : Fin (N + 1) | x.2 ∈ J k}) := by
      intro i hi
      obtain ⟨ab, hab, hxab⟩ := mem_iUnion₂.1 hi
      exact ⟨ab, hxab, hab⟩
    calc {i : Fin m | x ∈ V i}.ncard
        ≤ (idx '' ({k : Fin (N + 1) | x.1 ∈ J k} ×ˢ {k : Fin (N + 1) | x.2 ∈ J k})).ncard :=
          ncard_le_ncard hsubV (toFinite _)
      _ ≤ ({k : Fin (N + 1) | x.1 ∈ J k} ×ˢ {k : Fin (N + 1) | x.2 ∈ J k}).ncard :=
          ncard_image_le (toFinite _)
      _ = {k : Fin (N + 1) | x.1 ∈ J k}.ncard * {k : Fin (N + 1) | x.2 ∈ J k}.ncard :=
          ncard_prod
      _ ≤ 2 * 2 := Nat.mul_le_mul (hcardJ x.1) (hcardJ x.2)

private theorem unitInterval_sq_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet (I × I) := by
  rintro ⟨D, hDc, hDtd⟩
  have hunc : ¬(univ : Set I).Countable := by
    intro hc
    have hsub : Subtype.val '' (univ : Set I) = Icc (0 : ℝ) 1 := by
      ext t; simp only [image_univ, Subtype.range_coe_subtype, mem_Icc, mem_ofPred_eq]
    have hIcc : (Icc (0 : ℝ) 1).Countable := hsub ▸ hc.image Subtype.val
    have hIoo : (Ioo (0 : ℝ) 1).Countable := hIcc.mono Ioo_subset_Icc_self
    have h1 : Cardinal.mk (Ioo (0 : ℝ) 1) ≤ Cardinal.aleph0 :=
      Cardinal.le_aleph0_iff_set_countable.2 hIoo
    rw [Cardinal.mk_Ioo_real zero_lt_one] at h1
    exact not_lt_of_ge h1 Cardinal.aleph0_lt_continuum
  obtain ⟨x, hx⟩ : ∃ x : I, x ∉ Prod.fst '' D := by
    by_contra h; push Not at h
    exact hunc ((hDc.image Prod.fst).mono fun a _ ↦ h a)
  let S : Set (I × I) := {x} ×ˢ (univ : Set I)
  have hSsub : S ⊆ Dᶜ := by
    rintro ⟨a, b⟩ ⟨ha, _⟩ hmem
    have : a = x := ha
    exact hx ⟨(a, b), hmem, this⟩
  have hSconn : IsPreconnected S := isPreconnected_singleton.prod isPreconnected_univ
  have heq := hDtd S hSsub hSconn (show (x, (0 : I)) ∈ S from ⟨rfl, trivial⟩)
    (show (x, (1 : I)) ∈ S from ⟨rfl, trivial⟩)
  exact zero_ne_one (congrArg Prod.snd heq)

private theorem isPreconnected_ball_unitInterval (x : I) (r : ℝ) :
    IsPreconnected (Metric.ball x r) := by
  refine Set.OrdConnected.isPreconnected ⟨fun a ha b hb c hc ↦ ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt] at ha hb ⊢
  have h1 : (a : ℝ) ≤ (c : ℝ) := hc.1
  have h2 : (c : ℝ) ≤ (b : ℝ) := hc.2
  exact ⟨by linarith, by linarith⟩

private theorem locallyConnectedSpace_unitInterval_sq : LocallyConnectedSpace (I × I) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x W hW
  obtain ⟨r, hrpos, hball⟩ := Metric.mem_nhds_iff.1 hW
  refine ⟨Metric.ball x.1 r ×ˢ Metric.ball x.2 r,
    (Metric.isOpen_ball.prod Metric.isOpen_ball).mem_nhds
      ⟨Metric.mem_ball_self hrpos, Metric.mem_ball_self hrpos⟩,
    (isPreconnected_ball_unitInterval x.1 r).prod (isPreconnected_ball_unitInterval x.2 r),
    fun y hy ↦ hball (by rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]; exact hy)⟩

private theorem locallyConnectedSpace_hilbertCube : LocallyConnectedSpace (ℕ → I) := by
  classical
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x W hW
  obtain ⟨W', hW'sub, hW'o, hxW'⟩ := mem_nhds_iff.1 hW
  obtain ⟨F, u, hu, hFsub⟩ := (isOpen_pi_iff.1 hW'o) x hxW'
  have hball : ∀ m : F, ∃ r : ℝ, 0 < r ∧ Metric.ball (x m.val) r ⊆ u m.val := fun m ↦
    Metric.mem_nhds_iff.1 ((hu m.val m.property).1.mem_nhds (hu m.val m.property).2)
  choose r hrpos hrsub using hball
  let V : ℕ → Set I := fun i ↦ if h : i ∈ F then Metric.ball (x i) (r ⟨i, h⟩) else univ
  let B : Set (ℕ → I) := Set.univ.pi V
  have hBo : IsOpen B := by
    have heq : B = (F : Set ℕ).pi V := by
      ext y
      simp only [B, Set.mem_pi, mem_univ, true_implies, Finset.mem_coe]
      constructor
      · intro h i _; exact h i
      · intro h i
        by_cases hi : i ∈ F
        · exact h i hi
        · simp only [hi, ↓reduceDIte, mem_univ, V]
    rw [heq]
    exact isOpen_set_pi F.finite_toSet fun i hi ↦ by
      have hi' : i ∈ F := hi
      simp only [V, dite_eq_left hi']
      exact Metric.isOpen_ball
  have hxB : x ∈ B := fun i _ ↦ by
    dsimp only [V]
    by_cases hi : i ∈ F
    · rw [dite_eq_left hi]; exact Metric.mem_ball_self (hrpos ⟨i, hi⟩)
    · rw [dite_eq_right hi]; trivial
  have hBconn : IsPreconnected B := isPreconnected_univ_pi fun i ↦ by
    dsimp only [V]
    by_cases hi : i ∈ F
    · rw [dite_eq_left hi]; exact isPreconnected_ball_unitInterval (x i) (r ⟨i, hi⟩)
    · rw [dite_eq_right hi]; exact isPreconnected_univ
  refine ⟨B, hBo.mem_nhds hxB, hBconn, fun y hy ↦ hW'sub (hFsub fun i hi ↦ ?_)⟩
  have hi' : i ∈ F := hi
  have hyi := hy i trivial
  simp only [V, dite_eq_left hi'] at hyi
  exact hrsub ⟨i, hi'⟩ hyi

end RigidAttachmentsConstruction

/-! ### Landmark Space 1: `RigidSquare` -/

/-- The rigid square: the compact unit square `I × I` with shrinking pairwise-disjoint rigid
dendrite subtrees attached along a countable dense sequence. -/
abbrev RigidSquare : Type := RigidAttachment (I × I) squareDenseSeq

namespace RigidSquare

/-- `RigidSquare` is Hausdorff. -/
theorem t2Space : T2Space RigidSquare := RigidAttachment.t2Space

/-- `RigidSquare` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology RigidSquare :=
  RigidAttachment.secondCountableTopology

/-- `RigidSquare` is separable. -/
theorem separableSpace : SeparableSpace RigidSquare := RigidAttachment.separableSpace

/-- `RigidSquare` is metrizable. -/
theorem metrizableSpace : MetrizableSpace RigidSquare := RigidAttachment.metrizableSpace

/-- `RigidSquare` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace RigidSquare :=
  RigidAttachment.isCompletelyMetrizableSpace

/-- `RigidSquare` is a Polish space. -/
theorem polishSpace : PolishSpace RigidSquare := RigidAttachment.polishSpace

/-- `RigidSquare` is nontrivial. -/
theorem nontrivial : Nontrivial RigidSquare := RigidAttachment.nontrivial

/-- `RigidSquare` is compact. -/
theorem compactSpace : CompactSpace RigidSquare := RigidAttachment.compactSpace

/-- `RigidSquare` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace RigidSquare := by
  have _ : CompactSpace RigidSquare := compactSpace; infer_instance

/-- `RigidSquare` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace RigidSquare := by
  have _ : CompactSpace RigidSquare := compactSpace; infer_instance

/-- `RigidSquare` is not nowhere locally compact. -/
theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace RigidSquare :=
  RigidAttachment.not_nowhereLocallyCompactSpace

/-- `RigidSquare` is contractible. -/
theorem contractibleSpace : ContractibleSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.contractibleSpace

/-- `RigidSquare` is path-preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.pathPreconnectedSpace

/-- `RigidSquare` is connected. -/
theorem preconnectedSpace : PreconnectedSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.preconnectedSpace

/-- `RigidSquare` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RigidSquare := by
  have _ : LocallyConnectedSpace (I × I) := locallyConnectedSpace_unitInterval_sq
  exact RigidAttachment.locallyConnectedSpace

/-- `RigidSquare` has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty RigidSquare := by
  let e : (Fin 2 → I) ≃ₜ (I × I) :=
    { toFun := fun f ↦ (f 0, f 1)
      invFun := fun p i ↦ Fin.cases p.1 (fun _ ↦ p.2) i
      left_inv := fun f ↦ funext fun i ↦ by fin_cases i <;> rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl
      continuous_toFun := (continuous_apply 0).prodMk (continuous_apply 1)
      continuous_invFun := continuous_pi fun i ↦ by
        fin_cases i
        · exact continuous_fst
        · exact continuous_snd }
  have _ : FixedPointProperty (I × I) :=
    (Homeomorph.fixedPointProperty_iff e).1 (PolishSpaces.fixedPointProperty_fin_unitInterval 2)
  exact RigidAttachment.fixedPointProperty

/-- `RigidSquare` is rigid. -/
theorem rigidSpace : RigidSpace RigidSquare :=
  RigidAttachment.rigidSpace isPreconnected_compl_square squareDenseSeq_injective
    squareDenseSeq_dense

/-- `RigidSquare` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_biconnectedSpace

/-- `RigidSquare` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint RigidSquare :=
  RigidAttachment.not_hasDispersionPoint unitInterval_sq_not_hasCountableDispersionSet

/-- `RigidSquare` is not totally path-disconnected. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_totallyPathDisconnectedSpace

/-- `RigidSquare` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_totallyDisconnectedSpace

/-- `RigidSquare` is not totally separated. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_totallySeparatedSpace

/-- `RigidSquare` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_zeroDimensionalSpace

/-- `RigidSquare` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace RigidSquare := by
  have _ : RigidSpace RigidSquare := rigidSpace
  exact RigidAttachment.not_scatteredSpace

/-- `RigidSquare` is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_discreteTopology

/-- `RigidSquare` is not punctiform. -/
theorem not_punctiformSpace : ¬PunctiformSpace RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_punctiformSpace

/-- `RigidSquare` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RigidSquare :=
  RigidAttachment.not_hasCountableDispersionSet unitInterval_sq_not_hasCountableDispersionSet

/-- `RigidSquare` has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint RigidSquare := by
  have _ : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.not_hasIsolatedPoint

/-- `RigidSquare` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace RigidSquare := by
  have _ : RigidSpace RigidSquare := rigidSpace
  exact RigidAttachment.not_homogeneousSpace

/-- `RigidSquare` is not bihomogeneous. -/
theorem not_bihomogeneousSpace : ¬BihomogeneousSpace RigidSquare := by
  have _ : RigidSpace RigidSquare := rigidSpace
  exact RigidAttachment.not_bihomogeneousSpace

/-- `RigidSquare` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace RigidSquare := by
  have _ : RigidSpace RigidSquare := rigidSpace
  exact RigidAttachment.not_countableDenseHomogeneousSpace

/-- `RigidSquare` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure RigidSquare := by
  have _ : RigidSpace RigidSquare := rigidSpace
  exact RigidAttachment.not_admitsTopologicalGroupStructure

/-- `RigidSquare` is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder RigidSquare, @OrderTopology RigidSquare _ o.toPreorder :=
  RigidAttachment.not_linearlyOrderable unitInterval_sq_not_hasCountableDispersionSet

/-- `RigidSquare` does not embed into `ℝ`. -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine RigidSquare :=
  RigidAttachment.not_embeddableInRealLine unitInterval_sq_not_hasCountableDispersionSet

/-- `RigidSquare` does not have covering dimension at most `1`. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace RigidSquare := fun _ ↦
  PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := squareDenseSeq)))

/-- `RigidSquare` is finite-dimensional. -/
theorem finiteDimensionalSpace : FiniteDimensionalSpace RigidSquare := by
  have _ : FiniteDimensionalSpace (I × I) := ⟨3, coveringDimLe_unitInterval_sq⟩
  exact RigidAttachment.finiteDimensionalSpace

/-- `RigidSquare` is countable-dimensional. -/
theorem countableDimensionalSpace : CountableDimensionalSpace RigidSquare := by
  have _ : FiniteDimensionalSpace RigidSquare := finiteDimensionalSpace
  have _ : SecondCountableTopology RigidSquare := secondCountableTopology
  exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- `RigidSquare` is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace RigidSquare := by
  have _ : CountableDimensionalSpace RigidSquare := countableDimensionalSpace
  have _ : SecondCountableTopology RigidSquare := secondCountableTopology
  have _ : MetrizableSpace RigidSquare := metrizableSpace
  let _ := metrizableSpaceMetric RigidSquare
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end RigidSquare

/-! ### Landmark Space 2: `RigidHilbertCube` -/

/-- The rigid Hilbert cube: the Hilbert cube `ℕ → I` with shrinking pairwise-disjoint rigid
dendrite subtrees attached along a countable dense sequence. -/
abbrev RigidHilbertCube : Type := RigidAttachment (ℕ → I) hilbertCubeDenseSeq

namespace RigidHilbertCube

/-- `RigidHilbertCube` is Hausdorff. -/
theorem t2Space : T2Space RigidHilbertCube := RigidAttachment.t2Space

/-- `RigidHilbertCube` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology RigidHilbertCube :=
  RigidAttachment.secondCountableTopology

/-- `RigidHilbertCube` is separable. -/
theorem separableSpace : SeparableSpace RigidHilbertCube := RigidAttachment.separableSpace

/-- `RigidHilbertCube` is metrizable. -/
theorem metrizableSpace : MetrizableSpace RigidHilbertCube := RigidAttachment.metrizableSpace

/-- `RigidHilbertCube` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace RigidHilbertCube :=
  RigidAttachment.isCompletelyMetrizableSpace

/-- `RigidHilbertCube` is a Polish space. -/
theorem polishSpace : PolishSpace RigidHilbertCube := RigidAttachment.polishSpace

/-- `RigidHilbertCube` is nontrivial. -/
theorem nontrivial : Nontrivial RigidHilbertCube := RigidAttachment.nontrivial

/-- `RigidHilbertCube` is compact. -/
theorem compactSpace : CompactSpace RigidHilbertCube := RigidAttachment.compactSpace

/-- `RigidHilbertCube` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace RigidHilbertCube := by
  have _ : CompactSpace RigidHilbertCube := compactSpace; infer_instance

/-- `RigidHilbertCube` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace RigidHilbertCube := by
  have _ : CompactSpace RigidHilbertCube := compactSpace; infer_instance

/-- `RigidHilbertCube` is not nowhere locally compact. -/
theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace RigidHilbertCube :=
  RigidAttachment.not_nowhereLocallyCompactSpace

/-- `RigidHilbertCube` is contractible. -/
theorem contractibleSpace : ContractibleSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.contractibleSpace

/-- `RigidHilbertCube` is path-preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.pathPreconnectedSpace

/-- `RigidHilbertCube` is connected. -/
theorem preconnectedSpace : PreconnectedSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.preconnectedSpace

/-- `RigidHilbertCube` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RigidHilbertCube := by
  have _ : LocallyConnectedSpace (ℕ → I) := locallyConnectedSpace_hilbertCube
  exact RigidAttachment.locallyConnectedSpace

/-- `RigidHilbertCube` has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty RigidHilbertCube := by
  have _ : FixedPointProperty (ℕ → I) := PolishSpaces.fixedPointProperty_hilbertCube
  exact RigidAttachment.fixedPointProperty

/-- `RigidHilbertCube` is rigid. -/
theorem rigidSpace : RigidSpace RigidHilbertCube :=
  RigidAttachment.rigidSpace isPreconnected_compl_hilbertCube hilbertCubeDenseSeq_injective
    hilbertCubeDenseSeq_dense

/-- `RigidHilbertCube` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_biconnectedSpace

/-- `RigidHilbertCube` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint RigidHilbertCube :=
  RigidAttachment.not_hasDispersionPoint PolishSpaces.hilbertCube_not_hasCountableDispersionSet

/-- `RigidHilbertCube` is not totally path-disconnected. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_totallyPathDisconnectedSpace

/-- `RigidHilbertCube` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_totallyDisconnectedSpace

/-- `RigidHilbertCube` is not totally separated. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_totallySeparatedSpace

/-- `RigidHilbertCube` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_zeroDimensionalSpace

/-- `RigidHilbertCube` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace RigidHilbertCube := by
  have _ : RigidSpace RigidHilbertCube := rigidSpace
  exact RigidAttachment.not_scatteredSpace

/-- `RigidHilbertCube` is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_discreteTopology

/-- `RigidHilbertCube` is not punctiform. -/
theorem not_punctiformSpace : ¬PunctiformSpace RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_punctiformSpace

/-- `RigidHilbertCube` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RigidHilbertCube :=
  RigidAttachment.not_hasCountableDispersionSet
    PolishSpaces.hilbertCube_not_hasCountableDispersionSet

/-- `RigidHilbertCube` has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint RigidHilbertCube := by
  have _ : ContractibleSpace (ℕ → I) := PolishSpaces.hilbertCube_contractible
  exact RigidAttachment.not_hasIsolatedPoint

/-- `RigidHilbertCube` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace RigidHilbertCube := by
  have _ : RigidSpace RigidHilbertCube := rigidSpace
  exact RigidAttachment.not_homogeneousSpace

/-- `RigidHilbertCube` is not bihomogeneous. -/
theorem not_bihomogeneousSpace : ¬BihomogeneousSpace RigidHilbertCube := by
  have _ : RigidSpace RigidHilbertCube := rigidSpace
  exact RigidAttachment.not_bihomogeneousSpace

/-- `RigidHilbertCube` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace RigidHilbertCube := by
  have _ : RigidSpace RigidHilbertCube := rigidSpace
  exact RigidAttachment.not_countableDenseHomogeneousSpace

/-- `RigidHilbertCube` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure RigidHilbertCube := by
  have _ : RigidSpace RigidHilbertCube := rigidSpace
  exact RigidAttachment.not_admitsTopologicalGroupStructure

/-- `RigidHilbertCube` is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder RigidHilbertCube, @OrderTopology RigidHilbertCube _ o.toPreorder :=
  RigidAttachment.not_linearlyOrderable PolishSpaces.hilbertCube_not_hasCountableDispersionSet

/-- `RigidHilbertCube` does not embed into `ℝ`. -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine RigidHilbertCube :=
  RigidAttachment.not_embeddableInRealLine PolishSpaces.hilbertCube_not_hasCountableDispersionSet

/-- `RigidHilbertCube` does not have covering dimension at most `1`. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace RigidHilbertCube := fun _ ↦
  PolishSpaces.not_dimAtMostOneSpace_hilbertCube
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := hilbertCubeDenseSeq)))

/-- `RigidHilbertCube` is not finite-dimensional. -/
theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace RigidHilbertCube := fun _ ↦
  PolishSpaces.not_finiteDimensionalSpace_hilbertCube
    (PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := hilbertCubeDenseSeq)))

/-- `RigidHilbertCube` is strongly infinite-dimensional (not weakly infinite-dimensional). -/
theorem not_weaklyInfiniteDimensionalSpace : ¬WeaklyInfiniteDimensionalSpace RigidHilbertCube :=
  fun _ ↦ PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := hilbertCubeDenseSeq)))

/-- `RigidHilbertCube` is not countable-dimensional. -/
theorem not_countableDimensionalSpace : ¬CountableDimensionalSpace RigidHilbertCube := fun _ ↦ by
  have _ : SecondCountableTopology RigidHilbertCube := secondCountableTopology
  have _ : MetrizableSpace RigidHilbertCube := metrizableSpace
  let _ := metrizableSpaceMetric RigidHilbertCube
  exact not_weaklyInfiniteDimensionalSpace
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end RigidHilbertCube

/-! ### Landmark Space 3: `RigidRealPower` -/

/-- The rigid real power: `ℕ → ℝ` with shrinking pairwise-disjoint rigid dendrite subtrees
attached along a countable dense sequence. -/
abbrev RigidRealPower : Type := RigidAttachment (ℕ → ℝ) realPowerDenseSeq

namespace RigidRealPower

/-- `RigidRealPower` is Hausdorff. -/
theorem t2Space : T2Space RigidRealPower := RigidAttachment.t2Space

/-- `RigidRealPower` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology RigidRealPower :=
  RigidAttachment.secondCountableTopology

/-- `RigidRealPower` is separable. -/
theorem separableSpace : SeparableSpace RigidRealPower := RigidAttachment.separableSpace

/-- `RigidRealPower` is metrizable. -/
theorem metrizableSpace : MetrizableSpace RigidRealPower := RigidAttachment.metrizableSpace

/-- `RigidRealPower` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace RigidRealPower :=
  RigidAttachment.isCompletelyMetrizableSpace

/-- `RigidRealPower` is a Polish space. -/
theorem polishSpace : PolishSpace RigidRealPower := RigidAttachment.polishSpace

/-- `RigidRealPower` is nontrivial. -/
theorem nontrivial : Nontrivial RigidRealPower := RigidAttachment.nontrivial

/-- `RigidRealPower` is not σ-compact (contains `ℕ → ℝ` as a closed subspace). -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace RigidRealPower := fun _ ↦ by
  let S : Set RigidRealPower := range (RigidAttachment.baseIncl (d := realPowerDenseSeq))
  have hSc : IsClosed S := RigidAttachment.isClosedEmbedding_baseIncl.isClosed_range
  have hSsc : SigmaCompactSpace S := by
    refine ⟨⟨fun n ↦ Subtype.val ⁻¹' (compactCovering RigidRealPower n), fun n ↦ ?_, ?_⟩⟩
    · have hcmp : IsCompact (S ∩ compactCovering RigidRealPower n) :=
        (isCompact_compactCovering RigidRealPower n).inter_left hSc
      rw [Topology.IsInducing.subtypeVal.isCompact_iff]
      have himg : Subtype.val '' (Subtype.val ⁻¹' compactCovering RigidRealPower n : Set S) =
          S ∩ compactCovering RigidRealPower n := by
        ext x; simp only [mem_image, mem_preimage, mem_inter_iff]
        exact ⟨fun ⟨y, hy, hxy⟩ ↦ hxy ▸ ⟨y.property, hy⟩, fun ⟨hxS, hxK⟩ ↦ ⟨⟨x, hxS⟩, hxK, rfl⟩⟩
      rwa [himg]
    · ext x
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 ((iUnion_compactCovering RigidRealPower) ▸ trivial)
  have _ : SigmaCompactSpace (ℕ → ℝ) :=
    (Homeomorph.sigmaCompactSpace_iff
      RigidAttachment.isClosedEmbedding_baseIncl.toHomeomorph).2 hSsc
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
  exact (PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty (X := ℕ → ℝ)).false 0

/-- `RigidRealPower` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace RigidRealPower := fun _ ↦ by
  have _ : SecondCountableTopology RigidRealPower := secondCountableTopology
  exact not_sigmaCompactSpace inferInstance

/-- `RigidRealPower` is not compact. -/
theorem not_compactSpace : ¬CompactSpace RigidRealPower := fun _ ↦
  not_locallyCompactSpace inferInstance

/-- `RigidRealPower` is not nowhere locally compact. -/
theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace RigidRealPower :=
  RigidAttachment.not_nowhereLocallyCompactSpace

/-- `RigidRealPower` is contractible. -/
theorem contractibleSpace : ContractibleSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.contractibleSpace

/-- `RigidRealPower` is path-preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.pathPreconnectedSpace

/-- `RigidRealPower` is connected. -/
theorem preconnectedSpace : PreconnectedSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.preconnectedSpace

/-- `RigidRealPower` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RigidRealPower :=
  RigidAttachment.locallyConnectedSpace

/-- `RigidRealPower` does not have the fixed-point property (it retracts continuously onto `ℝ`). -/
theorem not_fixedPointProperty : ¬FixedPointProperty RigidRealPower := by
  intro _
  let i : C(ℝ, RigidRealPower) :=
    ⟨fun t ↦ RigidAttachment.baseIncl (fun _ ↦ t),
      RigidAttachment.isClosedEmbedding_baseIncl.continuous.comp
        (continuous_pi fun _ ↦ continuous_id)⟩
  let r : C(RigidRealPower, ℝ) :=
    ⟨fun x ↦ x.val.1 0, (continuous_apply 0).comp (continuous_fst.comp continuous_subtypeVal)⟩
  have hfp : FixedPointProperty ℝ := RigidAttachment.fixedPointProperty_of_retract i r fun _ ↦ rfl
  exact PolishSpaces.realLine_not_fixedPointProperty hfp

/-- `RigidRealPower` is rigid. -/
theorem rigidSpace : RigidSpace RigidRealPower :=
  RigidAttachment.rigidSpace isPreconnected_compl_realPower realPowerDenseSeq_injective
    realPowerDenseSeq_dense

/-- `RigidRealPower` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_biconnectedSpace

/-- `RigidRealPower` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint RigidRealPower :=
  RigidAttachment.not_hasDispersionPoint PolishSpaces.realPower_not_hasCountableDispersionSet

/-- `RigidRealPower` is not totally path-disconnected. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_totallyPathDisconnectedSpace

/-- `RigidRealPower` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_totallyDisconnectedSpace

/-- `RigidRealPower` is not totally separated. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_totallySeparatedSpace

/-- `RigidRealPower` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_zeroDimensionalSpace

/-- `RigidRealPower` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace RigidRealPower := by
  have _ : RigidSpace RigidRealPower := rigidSpace
  exact RigidAttachment.not_scatteredSpace

/-- `RigidRealPower` is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_discreteTopology

/-- `RigidRealPower` is not punctiform. -/
theorem not_punctiformSpace : ¬PunctiformSpace RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_punctiformSpace

/-- `RigidRealPower` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RigidRealPower :=
  RigidAttachment.not_hasCountableDispersionSet
    PolishSpaces.realPower_not_hasCountableDispersionSet

/-- `RigidRealPower` has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint RigidRealPower := by
  have _ : ContractibleSpace (ℕ → ℝ) := PolishSpaces.realPower_contractible
  exact RigidAttachment.not_hasIsolatedPoint

/-- `RigidRealPower` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace RigidRealPower := by
  have _ : RigidSpace RigidRealPower := rigidSpace
  exact RigidAttachment.not_homogeneousSpace

/-- `RigidRealPower` is not bihomogeneous. -/
theorem not_bihomogeneousSpace : ¬BihomogeneousSpace RigidRealPower := by
  have _ : RigidSpace RigidRealPower := rigidSpace
  exact RigidAttachment.not_bihomogeneousSpace

/-- `RigidRealPower` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace RigidRealPower := by
  have _ : RigidSpace RigidRealPower := rigidSpace
  exact RigidAttachment.not_countableDenseHomogeneousSpace

/-- `RigidRealPower` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure RigidRealPower := by
  have _ : RigidSpace RigidRealPower := rigidSpace
  exact RigidAttachment.not_admitsTopologicalGroupStructure

/-- `RigidRealPower` is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder RigidRealPower, @OrderTopology RigidRealPower _ o.toPreorder :=
  RigidAttachment.not_linearlyOrderable PolishSpaces.realPower_not_hasCountableDispersionSet

/-- `RigidRealPower` does not embed into `ℝ`. -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine RigidRealPower :=
  RigidAttachment.not_embeddableInRealLine PolishSpaces.realPower_not_hasCountableDispersionSet

/-- `RigidRealPower` does not have covering dimension at most `1`. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace RigidRealPower := fun _ ↦
  PolishSpaces.not_dimAtMostOneSpace_realPower
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := realPowerDenseSeq)))

/-- `RigidRealPower` is not finite-dimensional. -/
theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace RigidRealPower := fun _ ↦
  PolishSpaces.not_finiteDimensionalSpace_realPower
    (PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := realPowerDenseSeq)))

/-- `RigidRealPower` is strongly infinite-dimensional (not weakly infinite-dimensional). -/
theorem not_weaklyInfiniteDimensionalSpace : ¬WeaklyInfiniteDimensionalSpace RigidRealPower :=
  fun _ ↦ PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (RigidAttachment.isClosedEmbedding_baseIncl (d := realPowerDenseSeq)))

/-- `RigidRealPower` is not countable-dimensional. -/
theorem not_countableDimensionalSpace : ¬CountableDimensionalSpace RigidRealPower := fun _ ↦ by
  have _ : SecondCountableTopology RigidRealPower := secondCountableTopology
  have _ : MetrizableSpace RigidRealPower := metrizableSpace
  let _ := metrizableSpaceMetric RigidRealPower
  exact not_weaklyInfiniteDimensionalSpace
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end RigidRealPower

/-! ### Clopenness of isolated points in CDH spaces -/

namespace PolishSpaces

/-- In any second-countable countable-dense-homogeneous space, every autohomeomorphism-invariant
subset is closed. -/
private theorem isClosed_of_homeomorph_invariant_cdh {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] [CountableDenseHomogeneousSpace X]
    {U : Set X} (hUinv : ∀ h : X ≃ₜ X, h '' U = U) : IsClosed U := by
  obtain ⟨D₁, hD₁c, hD₁d⟩ := exists_countable_dense U
  obtain ⟨D₂, hD₂c, hD₂d⟩ := exists_countable_dense ((closure U)ᶜ : Set X)
  let D : Set X := (Subtype.val '' D₁) ∪ (Subtype.val '' D₂)
  have hDc : D.Countable := (hD₁c.image _).union (hD₂c.image _)
  have hDd : Dense D := by
    rw [dense_iff_closure_eq]
    have h1 : closure U ⊆ closure (Subtype.val '' D₁) := by
      refine closure_minimal (fun z hz ↦ ?_) isClosed_closure
      rw [mem_closure_iff]
      intro W hWo hzW
      obtain ⟨⟨w, hwU⟩, hwW, hwD₁⟩ := hD₁d.inter_open_nonempty (Subtype.val ⁻¹' W)
        (hWo.preimage continuous_subtypeVal) ⟨⟨z, hz⟩, hzW⟩
      exact ⟨w, hwW, ⟨w, hwU⟩, hwD₁, rfl⟩
    have h2 : (closure U)ᶜ ⊆ closure (Subtype.val '' D₂) := by
      intro z hz
      rw [mem_closure_iff]
      intro W hWo hzW
      obtain ⟨⟨w, hwc⟩, hwW, hwD₂⟩ := hD₂d.inter_open_nonempty (Subtype.val ⁻¹' W)
        (hWo.preimage continuous_subtypeVal) ⟨⟨z, hz⟩, hzW⟩
      exact ⟨w, hwW, ⟨w, hwc⟩, hwD₂, rfl⟩
    rw [closure_union]
    exact eq_univ_of_forall fun z ↦ by
      by_cases hz : z ∈ closure U
      · exact Or.inl (h1 hz)
      · exact Or.inr (h2 hz)
  rw [← closure_subset_iff_isClosed]
  intro z hz
  by_contra hzU
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (insert z D) D
    (hDc.insert z) (hDd.mono (subset_insert z D)) hDc hDd
  have hhzD : h z ∈ D := hh ▸ ⟨z, mem_insert z D, rfl⟩
  have hhzcl : h z ∈ closure U := by
    have hcl : h '' closure U = closure U := by rw [h.image_closure, hUinv h]
    rw [← hcl]; exact ⟨z, hz, rfl⟩
  have hhzU : h z ∉ U := fun hmem ↦ by
    rw [← hUinv h] at hmem
    obtain ⟨w, hwU, hweq⟩ := hmem
    exact hzU (h.injective hweq ▸ hwU)
  rcases hhzD with ⟨⟨w, hwU⟩, _, hweq⟩ | ⟨⟨w, hwc⟩, _, hweq⟩
  · exact hhzU (hweq ▸ hwU)
  · exact hwc (by rw [show w = h z from hweq]; exact hhzcl)

/-- In any second-countable countable-dense-homogeneous space, the set of isolated points is
clopen. -/
theorem cdh_isClopen_isolatedPoints {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] [CountableDenseHomogeneousSpace X] :
    IsClopen {x : X | IsOpen ({x} : Set X)} := by
  let Iso : Set X := {x : X | IsOpen ({x} : Set X)}
  have hopen : IsOpen Iso := by
    have heq : Iso = ⋃ (x : X) (_ : IsOpen ({x} : Set X)), ({x} : Set X) := by
      ext y; simp only [mem_ofPred_eq, mem_iUnion, mem_singleton_iff, exists_prop,
          exists_eq_right', Iso]
    rw [heq]
    exact isOpen_iUnion fun x ↦ isOpen_iUnion fun hx ↦ hx
  have hinv : ∀ h : X ≃ₜ X, h '' Iso = Iso := fun h ↦ by
    ext y
    simp only [Iso, mem_image, mem_ofPred_eq]
    constructor
    · rintro ⟨x, hx, rfl⟩
      have : h '' {x} = {h x} := by simp only [image_singleton]
      exact this ▸ h.isOpenMap _ hx
    · intro hy
      refine ⟨h.symm y, ?_, h.apply_symm_apply y⟩
      have : h.symm '' {y} = {h.symm y} := by simp only [image_singleton]
      exact this ▸ h.symm.isOpenMap _ hy
  exact ⟨isClosed_of_homeomorph_invariant_cdh hinv, hopen⟩

/-- Every connected nontrivial second-countable countable-dense-homogeneous space has no isolated
points. -/
theorem cdh_connected_nontrivial_not_hasIsolatedPoint {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] [PreconnectedSpace X] [Nontrivial X]
    [CountableDenseHomogeneousSpace X] : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  have hcl : IsClopen {y : X | IsOpen ({y} : Set X)} := cdh_isClopen_isolatedPoints
  have huniv : {y : X | IsOpen ({y} : Set X)} = univ := hcl.eq_univ ⟨x, hx⟩
  have _ : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.2 fun y ↦
    show y ∈ {z : X | IsOpen ({z} : Set X)} from huniv ▸ mem_univ y
  have hcl_x : IsClopen ({x} : Set X) := ⟨isClosed_discrete _, isOpen_discrete _⟩
  have hxuniv : ({x} : Set X) = univ := hcl_x.eq_univ (singleton_nonempty x)
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  exact hab ((mem_singleton_iff.1 (hxuniv ▸ mem_univ a)).trans
    (mem_singleton_iff.1 (hxuniv ▸ mem_univ b)).symm)

/-- Every compact second-countable countable-dense-homogeneous space has finitely many isolated
points. -/
theorem cdh_compact_finite_isolatedPoints {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [SecondCountableTopology X] [CountableDenseHomogeneousSpace X] :
    {x : X | IsOpen ({x} : Set X)}.Finite := by
  let Iso : Set X := {x : X | IsOpen ({x} : Set X)}
  have hcmp : IsCompact Iso := cdh_isClopen_isolatedPoints.isClosed.isCompact
  have hcov : Iso ⊆ ⋃ x : Iso, ({x.val} : Set X) := fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, rfl⟩
  obtain ⟨t, ht⟩ := hcmp.elim_finite_subcover (fun x : Iso ↦ ({x.val} : Set X))
    (fun x ↦ x.property) hcov
  have hsub : Iso ⊆ Subtype.val '' (t : Set Iso) := fun y hy ↦ by
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 (ht hy)
    exact ⟨x, hx, hxy.symm⟩
  exact (t.finite_toSet.image Subtype.val).subset hsub

end PolishSpaces

/-! ### Fixed-point property and covering dimension of the bucket-handle continuum -/

namespace BucketHandle

/-- Iterated bonding-map identity for points of the bucket-handle inverse limit. -/
private theorem coord_eq_iterate_tent (x : Space) (m : ℕ) :
    ∀ d : ℕ, x.val m = tent^[d] (x.val (m + d))
  | 0 => rfl
  | d + 1 => by
    rw [coord_eq_iterate_tent x m d, Function.iterate_succ_apply]
    congr 1
    exact (x.property (m + d)).symm

/-- **Fixed-Point Property of the Bucket-Handle Continuum**: every continuous self-map of
`BucketHandle.Space` has a fixed point (via IVT on each finite coordinate projection and
sequential compactness). -/
theorem fixedPointProperty : FixedPointProperty Space := by
  have _ : CompactSpace Space := inferInstance
  have _ : MetrizableSpace Space := inferInstance
  have _ : PreconnectedSpace Space := inferInstance
  let _ := metrizableSpaceMetric Space
  refine ⟨fun f hf ↦ ?_⟩
  have hex : ∀ N : ℕ, ∃ x : Space, (f x).val N = x.val N := fun N ↦ by
    let g : Space → ℝ := fun x ↦ (x.val N : ℝ) - ((f x).val N : ℝ)
    have hg : Continuous g :=
      (continuous_subtypeVal.comp ((continuous_apply N).comp continuous_subtypeVal)).sub
        (continuous_subtypeVal.comp ((continuous_apply N).comp (continuous_subtypeVal.comp hf)))
    obtain ⟨a, ha⟩ := surjective_projection N 0
    obtain ⟨b, hb⟩ := surjective_projection N 1
    have hga : g a ≤ 0 := by
      change (a.val N : ℝ) - ((f a).val N : ℝ) ≤ 0
      change a.val N = 0 at ha
      rw [ha, Set.Icc.coe_zero]; linarith [((f a).val N).property.1]
    have hgb : 0 ≤ g b := by
      change 0 ≤ (b.val N : ℝ) - ((f b).val N : ℝ)
      change b.val N = 1 at hb
      rw [hb, Set.Icc.coe_one]; linarith [((f b).val N).property.2]
    have hord : (range g).OrdConnected := (isPreconnected_range hg).ordConnected
    obtain ⟨x, hx⟩ := hord.out ⟨a, rfl⟩ ⟨b, rfl⟩ ⟨hga, hgb⟩
    exact ⟨x, Subtype.ext (by dsimp only [g] at hx; linarith)⟩
  choose seq hseq using hex
  obtain ⟨x₀, -, φ, hφ_mono, hφ_lim⟩ :=
    isCompact_univ.tendsto_subseq (fun N ↦ mem_univ (seq N))
  refine ⟨x₀, Subtype.ext (funext fun m ↦ ?_)⟩
  have h1 : Tendsto (fun k ↦ (f (seq (φ k))).val m) atTop (𝓝 ((f x₀).val m)) :=
    (((continuous_apply m).comp continuous_subtypeVal).comp hf).continuousAt.tendsto.comp hφ_lim
  have h2 : Tendsto (fun k ↦ (seq (φ k)).val m) atTop (𝓝 (x₀.val m)) :=
    ((continuous_apply m).comp continuous_subtypeVal).continuousAt.tendsto.comp hφ_lim
  have hev : ∀ᶠ k in atTop, (f (seq (φ k))).val m = (seq (φ k)).val m := by
    refine Filter.eventually_atTop.2 ⟨m, fun k hk ↦ ?_⟩
    have hmk : m ≤ φ k := hk.trans (hφ_mono.id_le k)
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hmk
    rw [coord_eq_iterate_tent (f (seq (φ k))) m d, coord_eq_iterate_tent (seq (φ k)) m d, ← hd,
      hseq (φ k)]
  exact tendsto_nhds_unique h1 (h2.congr' (hev.mono fun _ h ↦ h.symm))

/-- The bucket-handle continuum has covering dimension at most `1` (direct pullback from
`unitInterval_dimAtMostOne` via compactness of the sequential inverse limit). -/
theorem dimAtMostOneSpace : DimAtMostOneSpace Space := by
  classical
  refine ⟨fun m U hUo hUcov ↦ ?_⟩
  have hlocal : ∀ x : Space, ∃ (i : Fin m) (N : ℕ) (W : Set I),
      IsOpen W ∧ x.val N ∈ W ∧ {y : Space | y.val N ∈ W} ⊆ U i := fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ▸ mem_univ x)
    obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 (hUo i)
    have hxO : x.val ∈ O := by
      have : x ∈ Subtype.val ⁻¹' O := hOpre.symm ▸ hi
      exact this
    obtain ⟨F, u, hu, hFsub⟩ := (isOpen_pi_iff.1 hOo) x.val hxO
    let N : ℕ := F.sup id
    let W : Set I := ⋂ (k : F), (tent^[N - k.val]) ⁻¹' u k.val
    have hWo : IsOpen W := isOpen_iInter_of_finite fun k ↦
      (hu k.val k.property).1.preimage (tent.continuous.iterate (N - k.val))
    have hxW : x.val N ∈ W := mem_iInter.2 fun k ↦ by
      have hkN : k.val ≤ N := Finset.le_sup (f := id) k.property
      have heq : k.val + (N - k.val) = N := Nat.add_sub_of_le hkN
      have hiter : tent^[N - k.val] (x.val N) = x.val k.val := by
        rw [coord_eq_iterate_tent x k.val (N - k.val), heq]
      change tent^[N - k.val] (x.val N) ∈ u k.val
      rw [hiter]
      exact (hu k.val k.property).2
    refine ⟨i, N, W, hWo, hxW, fun y hy ↦ ?_⟩
    rw [← hOpre]
    refine hFsub fun k hkF ↦ ?_
    have hkN : k ≤ N := Finset.le_sup (f := id) hkF
    have heq : k + (N - k) = N := Nat.add_sub_of_le hkN
    rw [coord_eq_iterate_tent y k (N - k), heq]
    exact mem_iInter.1 hy ⟨k, hkF⟩
  choose idx Nx Wx hWxo hxWx hWxsub using hlocal
  have hcov : (univ : Set Space) ⊆ ⋃ x : Space, {y : Space | y.val (Nx x) ∈ Wx x} :=
    fun x _ ↦ mem_iUnion.2 ⟨x, hxWx x⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (fun x : Space ↦ {y : Space | y.val (Nx x) ∈ Wx x})
    (fun x ↦ (hWxo x).preimage ((continuous_apply (Nx x)).comp continuous_subtypeVal)) hcov
  let N : ℕ := t.sup Nx
  let UI : Fin m → Set I := fun i ↦
    ⋃ (x ∈ t) (_ : idx x = i), (tent^[N - Nx x]) ⁻¹' Wx x
  have hUIo : ∀ i, IsOpen (UI i) := fun i ↦
    isOpen_biUnion fun x _ ↦ isOpen_iUnion fun _ ↦
      (hWxo x).preimage (tent.continuous.iterate (N - Nx x))
  have hUIcov : (⋃ i, UI i) = univ := eq_univ_of_forall fun a ↦ by
    obtain ⟨y, hy⟩ := surjective_projection N a
    obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.1 (ht (mem_univ y))
    refine mem_iUnion.2 ⟨idx x, mem_iUnion₂.2 ⟨x, hxt, mem_iUnion.2 ⟨rfl, ?_⟩⟩⟩
    have hle : Nx x ≤ N := Finset.le_sup (f := Nx) hxt
    have heq : Nx x + (N - Nx x) = N := Nat.add_sub_of_le hle
    have hiter : tent^[N - Nx x] a = y.val (Nx x) := by
      have hy' : y.val N = a := hy
      rw [← hy', coord_eq_iterate_tent y (Nx x) (N - Nx x), heq]
    change tent^[N - Nx x] a ∈ Wx x
    rw [hiter]
    exact hyx
  obtain ⟨VI, hVIo, hVIU, hVIcov, hVIord⟩ :=
    PolishSpaces.unitInterval_dimAtMostOne.out m UI hUIo hUIcov
  refine ⟨fun i ↦ {y : Space | y.val N ∈ VI i},
    fun i ↦ (hVIo i).preimage ((continuous_apply N).comp continuous_subtypeVal),
    fun i y hy ↦ ?_, ?_, fun y ↦ hVIord (y.val N)⟩
  · obtain ⟨x, hxt, rfl, hyW⟩ := by
      have := hVIU i hy
      simp only [UI, mem_iUnion, exists_prop] at this
      exact this
    have hle : Nx x ≤ N := Finset.le_sup (f := Nx) hxt
    have heq : Nx x + (N - Nx x) = N := Nat.add_sub_of_le hle
    apply hWxsub x
    change y.val (Nx x) ∈ Wx x
    rw [coord_eq_iterate_tent y (Nx x) (N - Nx x), heq]
    exact hyW
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hVIcov ▸ mem_univ (y.val N))
    exact mem_iUnion.2 ⟨i, hi⟩

end BucketHandle

end TopologyByExample

