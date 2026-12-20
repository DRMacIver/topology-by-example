/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSheets
public import TopologyByExample.Theorems.NormInfinityExtension
public import TopologyByExample.Theorems.RigidGapOrbit

/-!
# Bounded finite sheet embeddings

Take products with a discrete family of distinct heights in the unit interval.
Every automorphism over a rigid base changes the norm by at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedSheets

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]

/-- Equally spaced heights, starting at zero. -/
def height {n : ℕ} (i : Fin n) : ℝ := (i.val : ℝ) / n

/-- The heights lie in the unit ball. -/
theorem norm_height_le {n : ℕ} (i : Fin n) : ‖height i‖ ≤ 1 := by
  have h : (0 : ℝ) < n := by exact_mod_cast Nat.zero_lt_of_lt i.isLt
  rw [height, Real.norm_of_nonneg (by positivity), div_le_iff₀ h, one_mul]
  exact_mod_cast i.isLt.le

/-- The height coordinate embeds the index set as a finite discrete subspace. -/
theorem isEmbedding_height {n : ℕ} : IsEmbedding (@height n) := by
  apply (show IsClosedEmbedding (@height n) from ?_).isEmbedding
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_of_discreteTopology
    ?_ (fun s _ ↦ (s.toFinite.image height).isClosed)
  intro i j he
  have h : (0 : ℝ) < n := by exact_mod_cast Nat.zero_lt_of_lt i.isLt
  have he' : (i.val : ℝ) = j.val := (div_left_inj₀ h.ne').mp he
  exact Fin.ext (by exact_mod_cast he')

/-- The product embedding using bounded heights. -/
def sheets (j : X → E) (n : ℕ) : X × Fin n → E × ℝ := Prod.map j height

variable {j : X → E} {n : ℕ}

/-- The product with the height coordinate preserves embeddings. -/
theorem isEmbedding_sheets (hj : IsEmbedding j) (n : ℕ) : IsEmbedding (sheets j n) :=
  hj.prodMap isEmbedding_height

omit [TopologicalSpace X] in
/-- Finite replication preserves the G-delta range condition. -/
theorem isGδ_range_sheets (hj : IsGδ (range j)) (n : ℕ) : IsGδ (range (sheets j n)) := by
  rw [sheets, range_prodMap, Set.prod_eq]
  exact (hj.preimage continuous_fst).inter
    ((finite_range (@height n)).isClosed.isGδ.preimage continuous_snd)

omit [TopologicalSpace X] in
/-- Each fibre has norm oscillation bounded by one. -/
theorem norm_sheets_le (j : X → E) (x : X) (i k : Fin n) :
    ‖sheets j n (x, i)‖ ≤ ‖sheets j n (x, k)‖ + 1 := by
  change ‖(j x, height i)‖ ≤ _
  rw [Prod.norm_def]
  refine max_le ?_ ((norm_height_le i).trans (le_add_of_nonneg_left (norm_nonneg _)))
  exact (norm_fst_le (sheets j n (x, k))).trans (le_add_of_nonneg_right zero_le_one)

/-- Over a rigid base every homeomorphism has bounded effect on the norm. -/
theorem norm_sheets_map [RigidSpace X] (j : X → E) (e : X × Fin n ≃ₜ X × Fin n) (p : X × Fin n) :
    ‖sheets j n p‖ ≤ ‖sheets j n (e p)‖ + 1 := by
  have he : e p = (p.1, (e p).2) := Prod.ext (RigidSpace.fst_eq e p.1 p.2) rfl
  rw [he]
  exact norm_sheets_le _ _ _ _

/-- The inclusion of an individual sheet is a closed embedding. -/
theorem isClosedEmbedding_sheet (i : Fin n) : IsClosedEmbedding (fun x : X ↦ (x, i)) := by
  refine ⟨isEmbedding_prodMkLeft i, ?_⟩
  have h : range (fun x : X ↦ (x, i)) = Prod.snd ⁻¹' {i} := by
    ext p
    exact ⟨by rintro ⟨x, rfl⟩; exact rfl, fun hp ↦ ⟨p.1, Prod.ext rfl (Eq.symm hp)⟩⟩
  rw [h]
  exact isClosed_singleton.preimage continuous_snd

end TopologyByExample.MarkedSheets

/-!
## All homeomorphisms of a norm extension

Restriction to the puncture identifies the homeomorphism groups when the
added point is fixed and all puncture automorphisms have bounded effect on
norms. This applies to finite sums of rigid spaces embedded at bounded heights.
The compact-open topology is then a group topology.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedSheets

open NormInfinityExtension

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {j : X → E}

/-- Restricting an automorphism to the puncture is a group isomorphism under
a uniform bound on norm distortion and invariance of the added point. -/
def restrictEquiv (hj : IsEmbedding j) (hf : ∀ h : Ext j ≃ₜ Ext j, h (point j) = point j)
    (hb : ∀ (g : X ≃ₜ X) x, ‖j x‖ ≤ ‖j (g x)‖ + 1) :
    (Ext j ≃ₜ Ext j) ≃* (X ≃ₜ X) where
  toFun h := lift hj h (hf h)
  invFun g := extend hj g (hb g) (hb g.symm)
  left_inv h := by
    apply Homeomorph.ext
    intro z
    obtain rfl | ⟨x, rfl⟩ := eq_point_or_incl z
    · exact (hf _).trans (hf h).symm
    · let g := lift hj h (hf h)
      exact (extend_incl hj g (hb g) (hb g.symm) x).trans (incl_lift hj h (hf h) x)
  right_inv g := by
    apply Homeomorph.ext
    intro x
    apply incl_injective hj.injective
    let h := extend hj g (hb g) (hb g.symm)
    exact (incl_lift hj h (hf h) x).trans (extend_incl hj g (hb g) (hb g.symm) x)
  map_mul' f g := by
    apply Homeomorph.ext
    intro x
    apply incl_injective hj.injective
    rw [Homeomorph.mul_apply, incl_lift, incl_lift, incl_lift, Homeomorph.mul_apply]

variable [RigidSpace X] {n : ℕ}

/-- Every point-fixing extension of bounded sheets over a rigid space has the
full group of locally constant permutations. -/
def fullGroup (hj : IsEmbedding j)
    (hf : ∀ e : Ext (sheets j n) ≃ₜ Ext (sheets j n),
      e (point (sheets j n)) = point (sheets j n)) :
    (Ext (sheets j n) ≃ₜ Ext (sheets j n)) ≃* LocallyConstant X (Equiv.Perm (Fin n)) :=
  (restrictEquiv (isEmbedding_sheets hj n) hf (norm_sheets_map j)).trans RigidSpace.actionEquiv

/-- The group isomorphism reads off the permutation at each point. -/
theorem fullGroup_apply (hj : IsEmbedding j)
    (hf : ∀ e : Ext (sheets j n) ≃ₜ Ext (sheets j n),
      e (point (sheets j n)) = point (sheets j n))
    (e : Ext (sheets j n) ≃ₜ Ext (sheets j n)) (x : X) (i : Fin n) :
    e (incl (sheets j n) (x, i)) = incl (sheets j n) (x, fullGroup hj hf e x i) := by
  rw [← incl_lift (isEmbedding_sheets hj n) e (hf e)]
  exact congrArg (incl _) (Prod.ext (RigidSpace.fst_eq _ _ _) rfl)

/-- Away from infinity the orbits are exactly the fibres. -/
theorem same_orbit_incl_iff (hj : IsEmbedding j)
    (hf : ∀ e : Ext (sheets j n) ≃ₜ Ext (sheets j n),
      e (point (sheets j n)) = point (sheets j n)) (p q : X × Fin n) :
    (∃ e : Ext (sheets j n) ≃ₜ Ext (sheets j n),
      e (incl (sheets j n) p) = incl (sheets j n) q) ↔ p.1 = q.1 := by
  rw [← RigidSpace.same_orbit_iff]
  have hs := isEmbedding_sheets hj n
  constructor
  · rintro ⟨e, he⟩
    exact ⟨lift hs e (hf e), incl_injective hs.injective ((incl_lift hs e (hf e) p).trans he)⟩
  · rintro ⟨g, hg⟩
    subst q
    exact ⟨extend hs g (norm_sheets_map j g) (norm_sheets_map j g.symm), extend_incl hs g _ _ p⟩

/-- Constant permutations enumerate the orbit of every point. Hence the compact-open
topology is a group topology even without any local compactness hypothesis. -/
theorem compactOpen_of_sheets (hj : IsEmbedding j)
    (hf : ∀ e : Ext (sheets j n) ≃ₜ Ext (sheets j n),
      e (point (sheets j n)) = point (sheets j n)) :
    CompactOpenHomeoGroup (Ext (sheets j n)) := by
  let F := fullGroup hj hf
  let c (σ : Equiv.Perm (Fin n)) := F.symm (LocallyConstant.const X σ)
  apply HomeoGroups.compactOpenHomeoGroup_of_finite_orbit_cover c
  intro g z
  obtain rfl | ⟨⟨x, i⟩, rfl⟩ := eq_point_or_incl z
  · exact ⟨1, (hf _).trans (hf _).symm⟩
  · refine ⟨F g x, ?_⟩
    have h : fullGroup hj hf (c (F g x)) = LocallyConstant.const X (F g x) :=
      F.apply_symm_apply _
    rw [fullGroup_apply hj hf, fullGroup_apply hj hf, h]
    rfl

end TopologyByExample.MarkedSheets
