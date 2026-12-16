/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part21
public import VaughtConjecture.Knight.Part22
public import VaughtConjecture.Knight.Part25
public import VaughtConjecture.Knight.Part26
public import VaughtConjecture.Knight.Part27
public import VaughtConjecture.Knight.Part29

/-!
# `VaughtConjecture.Knight.Part30`

Consolidated from 38 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepDecode
section _Consolidated_001

/-! # Protected repair on every constructed padded LOW successor

The scalar repair's fixed grid and orbit receipts imply cap agreement at
every actual installed coordinate. Both source sections are lawful by the
constructed recursion, so positive-cut transport gives lawful decoding even
at long inherited rows. The input is a lawful prescription at the native
source cut, not an arbitrary external ambient.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepDecode
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedStepRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def original (d : Cell I.boundary) : Cell (carrier P hnext) :=
  old P hnext (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) d))

theorem original_index (d : Cell I.boundary) :
    (carrier P hnext).cell (original P hnext d) = I.boundary.cell d := by
  rw [original, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index,
    P.base_index, RelativeLadderLayer.old_index]

theorem source_original (a : F.Anchor (k + 1)) (d : Cell I.boundary) :
    source P hk hnext a (original P hnext d) = F.fields (k + 1) a (field I d) := by
  rw [original, source_old]
  exact (P.original_readback I F hroot hA hB hC (Nat.le_succ k)
    (state F a) (state_admissible F a) (state_proper F a)
    (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ k))
    ((PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by rw [state_profile]; exact LowOnlyRecursiveCharts.anchor_bound F a f) d).trans
    (congrFun (state_profile F a) (field I d))

theorem leaf_row (a : F.Anchor (k + 1))
    (d : (carrier P hnext).below ((carrier P hnext).cell (controller P hnext a).1)) :
    (rows P hk hnext).E (controller P hnext a).1 d = source P hk hnext a d.1 :=
  (data P hk hnext).row_new _ _

theorem source_ceiling (a : F.Anchor (k + 1)) :
    source P hk hnext a (controller P hnext a).1 = ceiling P :=
  (data P hk hnext).profile_diagonal _

theorem protected_caps {b : ℕ} {a : F.Anchor (k + 1)} {S : State I.left I.right}
    (r : F.ProtectedRepair a.val S (k + 1) b)
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1)
    (d : Cell (carrier P hnext)) :
    min (r.decoder (source P hk hnext r.anchor d)) (CanonicalPairedInverse.grid (k + 1) b) =
      min (source P hk hnext a d) (CanonicalPairedInverse.grid (k + 1) b) := by
  exact OrbitPrefixSupport.decode_agree r.witness (CanonicalPairedInverse.grid_visible _ _)
    (by rw [gTop_of_le le_rfl]; exact le_top) r.reaches
    (fun _ hz hlt => LowOnlyPaddedDecode.grid_fixed_below r hz hlt) r.boundary_fixed
    (source_supported P hk hnext a)
    (source_agreement P hk hnext r.anchor a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq) d

theorem protected_lawful {b : ℕ} {a : F.Anchor (k + 1)} {S : State I.left I.right}
    (r : F.ProtectedRepair a.val S (k + 1) b)
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => r.decoder (source P hk hnext r.anchor d.1)) := by
  exact (OrbitPrefixSupport.decode_respects_of_positive_cut r.witness
    (source_lawful P hk hnext a) (source_lawful P hk hnext r.anchor)
    (fun d => d.2.2) (CanonicalPairedInverse.grid_visible _ _) (ofOrd_ne_bot _) r.reaches
    (fun _ hz hlt => LowOnlyPaddedDecode.grid_fixed_below r hz hlt) r.boundary_fixed
    (fun d => source_supported P hk hnext a d.1)
    (fun d => source_agreement P hk hnext r.anchor a
      (PairedSlotComparison.sourceGrid_endpoint hb) r.prefix_eq d.1)).1

theorem original_decode {b : ℕ} {a : F.Anchor (k + 1)} {S : State I.left I.right}
    (r : F.ProtectedRepair a.val S (k + 1) b) (d : Cell I.boundary) :
    r.decoder (source P hk hnext r.anchor (original P hnext d)) =
      S.profile (field I d) := by
  rw [source_original]
  exact r.readback _

def privateAt (d : I.right.scheme.below (effC n (k + 1))) :
    (carrier P hnext).below (A, k + 1) :=
  ⟨original P hnext (I.rightFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.rightFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

def donorAt (d : I.left.scheme.below (effC n (k + 1))) :
    (carrier P hnext).below (A, k + 1) :=
  ⟨original P hnext (I.leftFace.map d.1), by
    rw [original_index]
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.leftFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))⟩

theorem private_source_repair {b : ℕ} {S : State I.left I.right}
    (hS : F.Admissible (k + 1) S)
    (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1))
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1)
    {v : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    (hv : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) v)
    (hag : ∀ d, min (v d) (CanonicalPairedInverse.grid (k + 1) b) =
      min (S.lowerC (k + 1) d) (CanonicalPairedInverse.grid (k + 1) b)) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      (∀ d, w (privateAt P hnext d) = v d) ∧
      ∀ d, min (w d) (CanonicalPairedInverse.grid (k + 1) b) =
        min (source P hk hnext ⟨S.profile, hc, S, hS, rfl⟩ d.1)
          (CanonicalPairedInverse.grid (k + 1) b) := by
  obtain ⟨S', hS', he, _, _, ⟨r⟩⟩ := F.private_protected_repair (by omega) hS hc hv hag
  refine ⟨_, protected_lawful P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source P hk hnext r.anchor (original P hnext (I.rightFace.map d.1))) = v d
  exact (original_decode P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r
    (I.rightFace.map d.1)).trans
    ((field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS') d.1).trans
      (congrFun he d))

theorem donor_source_repair {b : ℕ} {S : State I.left I.right}
    (hS : F.Admissible (k + 1) S)
    (hc : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1))
    (hb : b ≤ 2 * Fintype.card (Field I.left I.right) + 1)
    {u : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    (hu : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) u)
    (hag : ∀ d, min (u d) (CanonicalPairedInverse.grid (k + 1) b) =
      min (S.lowerP (k + 1) d) (CanonicalPairedInverse.grid (k + 1) b)) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      (∀ d, w (donorAt P hnext d) = u d) ∧
      ∀ d, min (w d) (CanonicalPairedInverse.grid (k + 1) b) =
        min (source P hk hnext ⟨S.profile, hc, S, hS, rfl⟩ d.1)
          (CanonicalPairedInverse.grid (k + 1) b) := by
  obtain ⟨S', _hS', he, _, _, ⟨r⟩⟩ := F.donor_protected_repair (by omega) hS hc hu hag
  refine ⟨_, protected_lawful P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb, ?_,
    fun d => protected_caps P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r hb d.1⟩
  intro d
  change r.decoder (source P hk hnext r.anchor (original P hnext (I.leftFace.map d.1))) = u d
  exact (original_decode P hk hnext (a := ⟨S.profile, hc, S, hS, rfl⟩) r
    (I.leftFace.map d.1)).trans
    ((field_read I S' (I.leftFace.map d.1)).trans
      ((I.paste_left S'.u S'.v d.1).trans (congrFun he d)))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepDecode

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepChart
section _Consolidated_002

/-! # Arbitrary-section charts on the higher installed LOW rows

Availability and actual owner locality construct a serving catalogue member
and a faithful chart on the whole current lower set. No selected-display,
synchronization or supplied chart hypothesis is used. When a current-grade
coordinate is top the chart is uncapped everywhere in that lower set.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepChart
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyPaddedStepDecode
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def leafAt (a : F.Anchor (k + 1)) : (carrier P hnext).below (A, k + 1) :=
  ⟨(controller P hnext a).1, (controller P hnext a).2.symm ▸ GradedLe.refl _⟩

theorem exists_chart {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q) :
    ∃ a : F.Anchor (k + 1), ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop (k + 1)) σ ∧
      (∀ d, (carrier P hnext).grade d.1 = k + 1 → q d ≤ M) ∧
      ∀ d, σ (source P hk hnext a d.1) = min (q d) M := by
  obtain ⟨a₀, _⟩ := F.exists_rank_anchor (Nat.succ_pos k) (F.zero_admissible (k + 1))
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨leafAt P hnext a₀, (controller P hnext a₀).2⟩
  let a := member P hk hnext ⟨H.owner.1, H.index⟩
  have ha : (controller P hnext a).1 = H.owner.1 := congrArg Subtype.val
    ((SeparatedSourceLayerCarrier.controllerEquiv P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext
      (P.separated I F hroot hA hB hC (by omega))).apply_symm_apply ⟨H.owner.1, H.index⟩)
  refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
  intro d
  have hr := H.read_capped d d.2.2
  have he : ∀ e : (carrier P hnext).below ((carrier P hnext).cell H.owner.1),
      (rows P hk hnext).E H.owner.1 e = source P hk hnext a e.1 := by
    rw [← ha]
    exact leaf_row P hk hnext a
  rwa [he] at hr

theorem exists_top_chart {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    (htop : ∃ d, (carrier P hnext).grade d.1 = k + 1 ∧ q d = ⊤) :
    ∃ a : F.Anchor (k + 1), ∃ σ : ExtOrd → ExtOrd,
      Witness (gTop (k + 1)) σ ∧ ∀ d, σ (source P hk hnext a d.1) = q d := by
  obtain ⟨a, σ, M, hσ, hM, hread⟩ := exists_chart P hk hnext hq
  obtain ⟨d, hd, htop⟩ := htop
  have hMt : M = ⊤ := top_le_iff.mp (htop ▸ hM d hd)
  exact ⟨a, σ, hσ, fun d => (hread d).trans (by rw [hMt, min_top_right])⟩

theorem private_grade (d : I.right.scheme.below (effC n (k + 1))) :
    (carrier P hnext).grade (privateAt P hnext d).1 = I.right.scheme.grade d.1 :=
  congrArg Prod.snd ((original_index P hnext (I.rightFace.map d.1)).trans
    (I.rightFace.index d.1))

theorem source_private (a : F.Anchor (k + 1))
    (d : I.right.scheme.below (effC n (k + 1))) :
    source P hk hnext a (privateAt P hnext d).1 = (state F a).v d.1 :=
  (source_original P hk hnext a (I.rightFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega)
          (state_admissible F a)) d.1))

theorem source_donor (a : F.Anchor (k + 1))
    (d : I.left.scheme.below (effC n (k + 1))) :
    source P hk hnext a (donorAt P hnext d).1 = (state F a).u d.1 :=
  (source_original P hk hnext a (I.leftFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      ((field_read I (state F a) (I.leftFace.map d.1)).trans
        (I.paste_left (state F a).u (state F a).v d.1)))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepChart

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepCharts
section _Consolidated_003

/-! # Actual serving charts on higher padded rows

Locality and availability select an installed native leaf from an arbitrary
lawful target-local ambient. Its chart reads every physical coordinate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepCharts
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- Locality and availability choose an actual installed native leaf. -/
theorem exists_chart
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q) :
    ∃ a : F.Anchor (k + 1), ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop (k + 1)) σ ∧
      (∀ d, (carrier P hnext).grade d.1 = k + 1 → q d ≤ M) ∧
      ∀ d, σ (source P hk hnext a d.1) = min (q d) M := by
  obtain ⟨a₀, _⟩ := F.exists_rank_anchor (by omega : 1 ≤ k + 1)
    (F.zero_admissible (k + 1))
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨⟨(controller P hnext a₀).1, (controller P hnext a₀).2.symm ▸ GradedLe.refl _⟩,
      (controller P hnext a₀).2⟩
  let c : SourcePrefixLayer.Controller (carrier P hnext) (k + 1) := ⟨H.owner.1, H.index⟩
  let a := member P hk hnext c
  have ha : controller P hnext a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext
      (P.separated I F hroot hA hB hC (by omega))).apply_symm_apply c
  refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
  intro d
  have hr := H.read_capped d d.2.2
  have he : (rows P hk hnext).E H.owner.1 (H.occurrence d d.2.2) =
      source P hk hnext a d.1 := by
    change (data P hk hnext).rows.E c.1 _ = (data P hk hnext).profile _ _
    rw [ScopedSourcePrefixLayer.Data.row_new _ c]
    rw [ha]
    rfl
  rwa [he] at hr

end
end VaughtConjecture.Knight.LowOnlyPaddedStepCharts

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepDonorRepair
section _Consolidated_004

/-! # Constructed higher donor owner-capped repair

The actual chart supplies lawful source-cut factorization. The donor fibre
is used explicitly; LOW is not exchanged between faces. Supported decoding
retains every physical coordinate's external cap.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepDonorRepair
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem donor_grade (d : I.left.scheme.below (effC n (k + 1))) :
    (carrier P hnext).grade (donorAt P hnext d).1 =
      I.left.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.leftFace.map d.1))).trans (congrArg Prod.snd (I.leftFace.index d.1))

/-- A supplied original owner identifies the actual donor lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.left.scheme.below (effC n (k + 1)))
    (hc : I.left.scheme.cell c.1 = effC n (k + 1)) (hg : I.left.scheme.grade c.1 = (k + 1))
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (donorAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := LowOnlyPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((donor_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : F.Anchor (k + 1)) = a := Subtype.ext he
  have hdonor (d : I.left.scheme.below (effC n (k + 1))) :
      source P hk hnext a (donorAt P hnext d).1 = S.lowerP (k + 1) d := by
    change source P hk hnext a
      (original P hnext (I.leftFace.map d.1)) = _
    rw [source_original]
    change a.val (LowOnlyOrderedLadder.field I (I.leftFace.map d.1)) = S.u d.1
    rw [← he]
    exact LowOnlyOrderedLadder.field_donor I S d.1
  let toEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (I.left.scheme.cell c.1) (effC n (k + 1)) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (effC n (k + 1)) (I.left.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := S.lowerP (k + 1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) s := hS.lawfulP.mono _
  have hp' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.left I.right)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inl d.1))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inl d.1))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.lowerP (k + 1) (toEff d))) γ = min (p (toEff d)) γ
      rw [← hdonor]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.left I.right) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := donor_source_repair P hk hnext hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.left.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepDonorRepair

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepPrivateRepair
section _Consolidated_005

/-! # Constructed higher private owner-capped repair

The actual chart supplies lawful source-cut factorization. The private fibre
and supported decoder construct the replacement and every external-cap receipt.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepPrivateRepair
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem private_grade (d : I.right.scheme.below (effC n (k + 1))) :
    (carrier P hnext).grade (privateAt P hnext d).1 =
      I.right.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.rightFace.map d.1))).trans (congrArg Prod.snd (I.rightFace.index d.1))

/-- A supplied original owner identifies the actual private lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.right.scheme.below (effC n (k + 1)))
    (hc : I.right.scheme.cell c.1 = effC n (k + 1)) (hg : I.right.scheme.grade c.1 = (k + 1))
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (privateAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := LowOnlyPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((private_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : F.Anchor (k + 1)) = a := Subtype.ext he
  have hprivate (d : I.right.scheme.below (effC n (k + 1))) :
      source P hk hnext a (privateAt P hnext d).1 = S.lowerC (k + 1) d := by
    change source P hk hnext a
      (original P hnext (I.rightFace.map d.1)) = _
    rw [source_original]
    change a.val (LowOnlyOrderedLadder.field I (I.rightFace.map d.1)) = S.v d.1
    rw [← he]
    exact LowOnlyOrderedLadder.field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d.1
  let toEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (I.right.scheme.cell c.1) (effC n (k + 1)) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (effC n (k + 1)) (I.right.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := S.lowerC (k + 1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) s := hS.lawfulC.mono _
  have hp' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.left I.right)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inr (.inl d.1)))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inr (.inl d.1)))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.lowerC (k + 1) (toEff d))) γ = min (p (toEff d)) γ
      rw [← hprivate]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.left I.right) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := private_source_repair P hk hnext hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.right.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepPrivateRepair

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepReadback
section _Consolidated_006

/-! # The paired LOW separator on the actual higher rows

For native grades at least three, an arbitrary lawful section that keeps the
private gap owner and low source top and strictly separates the two specified
leaves reads every donor top literally. The serving member and chart are
constructed from that section. The strict physical separator is still an
explicit premise; no model realization or bountifulness is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepReadback
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyPaddedStepDecode
open LowOnlyPaddedStepChart
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n k : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n}
  {F : LowOnly.Family I.left I.right (k + 1)}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)
  (S : State I.left I.right) (hS : F.Admissible (k + 1) S)
  (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1))
  (hlt : LowSeparator.cutoffCut (k + 1) (LowSeparator.donorField F) S.profile < S.b)

def selectedAnchor : F.Anchor (k + 1) := ⟨S.profile, hcan, S, hS, rfl⟩

def partnerAnchor : F.Anchor (k + 1) :=
  ⟨(LowSeparator.partnerState F S).profile, LowSeparator.partnerState_mem F hcan,
    LowSeparator.partnerState F S,
    LowSeparator.partnerState_admissible F hS hlt (Nat.succ_pos k), rfl⟩

def donorTopAt (d : Cell I.left.scheme) (hd : F.p d = ⊤) :
    (carrier P hnext).below (A, k + 1) :=
  donorAt P hnext ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩

/-- The raw selected row really separates the two installed leaves. This
does not assert the additional literal-top receipts of a realized display. -/
theorem selected_separates :
    source P hk hnext (selectedAnchor S hS hcan)
        (leafAt P hnext (partnerAnchor S hS hcan hlt)).1 <
      source P hk hnext (selectedAnchor S hS hcan)
        (leafAt P hnext (selectedAnchor S hS hcan)).1 := by
  change source P hk hnext (selectedAnchor S hS hcan)
      (controller P hnext (partnerAnchor S hS hcan hlt)).1 <
    source P hk hnext (selectedAnchor S hS hcan)
      (controller P hnext (selectedAnchor S hS hcan)).1
  rw [source_new, source_ceiling]
  change SourcePrefixRows.cut (LowSeparator.grid (k + 1)) S.profile
    (LowSeparator.partnerState F S).profile < LowSeparator.ceiling (k + 1)
  rw [LowSeparator.partnerState_profile, LowSeparator.cut_partner (k + 1)
    (LowSeparator.donorField F) LowSeparator.cutoffField hcan hlt]
  exact LowSeparator.cutoffCut_lt_ceiling (k + 1) (LowSeparator.donorField F) hcan

/-- All chart receipts are derived from lawfulness on the installed carrier.
Only the two original top receipts and the named-leaf comparison are supplied. -/
theorem donor_top_of_separator
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    (hc : q (privateAt P hnext (F.gap.cC le_rfl)) = ⊤)
    (hr : q (privateAt P hnext (F.gap.rC le_rfl)) = ⊤)
    (hsep : q (leafAt P hnext (partnerAnchor S hS hcan hlt)) <
      q (leafAt P hnext (selectedAnchor S hS hcan)))
    (d : Cell I.left.scheme) (hd : F.p d = ⊤) : q (donorTopAt P hnext d hd) = ⊤ := by
  obtain ⟨a, σ, hσ, hread⟩ := exists_top_chart P hk hnext hq
    ⟨privateAt P hnext (F.gap.cC le_rfl),
      (private_grade P hnext (F.gap.cC le_rfl)).trans F.gap.c_grade, hc⟩
  have hc' : σ ((state F a).v F.gap.c) = ⊤ := by
    have he := hread (privateAt P hnext (F.gap.cC le_rfl))
    rw [source_private] at he
    exact he.trans hc
  have hr' : σ ((state F a).v F.gap.r.1) = ⊤ := by
    have he := hread (privateAt P hnext (F.gap.rC le_rfl))
    rw [source_private] at he
    exact he.trans hr
  have hs' := hread (leafAt P hnext (selectedAnchor S hS hcan))
  have ht' := hread (leafAt P hnext (partnerAnchor S hS hcan hlt))
  change σ (source P hk hnext a (controller P hnext (selectedAnchor S hS hcan)).1) = _ at hs'
  change σ (source P hk hnext a (controller P hnext (partnerAnchor S hS hcan hlt)).1) = _ at ht'
  rw [source_new] at hs' ht'
  have hsep' : σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (k + 1))
      (state F a).profile (LowSeparator.partnerState F S).profile) <
      σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (k + 1))
        (state F a).profile S.profile) := by
    simpa only [state_profile, Family.fields, selectedAnchor, partnerAnchor] using
      ht'.trans_lt (hsep.trans_eq hs'.symm)
  have htop := LowSeparator.serving_readback F (state_admissible F a) hcan hlt
    hσ hsep' hc' hr' d hd
  have he := hread (donorTopAt P hnext d hd)
  exact he.symm.trans ((congrArg σ (source_donor P hk hnext a
    ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩)).trans htop)

end
end VaughtConjecture.Knight.LowOnlyPaddedStepReadback

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepSupply
section _Consolidated_007

/-! # Literal-top section supply on the recursive padded LOW rows

Terminal insertion supplies finite bottom reflection on the complete field
vector. The exact padded-base table then transports long-row lawfulness;
higher full-scope rows use short-row composition. No positive external cap,
predecessor lift or bountifulness of the new output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepSupply
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyPaddedStepDecode
open LowOnlyPaddedStepRendering SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def birth (a : F.Anchor (k + 1)) : F.Anchor 1 :=
  P.birth (Nat.le_succ k) (state F a) (state_admissible F a) (state_proper F a)

theorem birth_ranks (a : F.Anchor (k + 1)) (d : Field I.left I.right) :
    RelativeLadderLayer.ranks (F.fields 1) (birth P a) d =
      LadderScalarRendering.fieldRank (F.fields (k + 1) a) d := by
  rw [birth, P.birth_ranks, state_profile]

theorem source_base (a : F.Anchor (k + 1)) (d : Cell (base I F hroot hA hB hC)) :
    source P hk hnext a (baseMap P hnext d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (F.fields 1) (birth P a) (F.fields (k + 1) a) (ceiling P) d := by
  rw [baseMap, source_old]
  have he := P.render_base (Nat.le_succ k) (state F a) (state_admissible F a)
    (state_proper F a) (G := grid P) (H := ceiling P)
    (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ k))
    ((PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by rw [state_profile]; exact LowOnlyRecursiveCharts.anchor_bound F a f) d
  simpa only [selected, birth, state_profile] using he

theorem decoded_base (a : F.Anchor (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (baseRows I F hroot hA hB hC) (A, k + 1)
      (fun d => δ (source P hk hnext a (baseMap P hnext d.1))) := by
  simp only [source_base]
  by_cases hz : δ (ceiling P) = ⊥
  · have he (d : Cell (base I F hroot hA hB hC)) :
        δ (RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (F.fields 1)
          (birth P a) (F.fields (k + 1) a) (ceiling P) d) = ⊥ := by
      rw [← source_base P hk hnext a d]
      exact le_bot_iff.mp ((hδ.mono (source_bound P hk hnext a _)).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((baseRows I F hroot hA hB hC).E c.1),
      fun _ c _ _ => ⟨c, rfl, le_rfl⟩⟩
  · let f := fun i => δ (LadderScalarRendering.level
      (LadderScalarRendering.values (F.fields (k + 1) a)) (ceiling P) i)
    apply RelativeLadderLayer.image_respects I.boundary I.rows (by omega : 0 < A.card)
      (field I) (F.fields 1) (proper I hB hC) (birth P a) f
      (hδ.mono.comp (LadderScalarRendering.level_mono
        (LadderScalarRendering.values_bound (LowOnlyRecursiveCharts.anchor_bound F a))))
      (by simp only [f, LadderScalarRendering.level_zero, hδ.bot])
    · intro i
      have hv := LadderScalarRendering.level_visible (C := ceiling P)
        (LowOnlyRecursiveCharts.profile_visible_one F (Nat.succ_pos k) (state_admissible F a))
        ((PairedSlotComparison.sourceGrid_visible
          (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.succ_pos k)) i
      rw [state_profile] at hv
      have he := hδ.clause5
        (LadderScalarRendering.level (LadderScalarRendering.values (F.fields (k + 1) a))
          (ceiling P) i) 1
        (by rw [gTop_of_le (Nat.succ_pos k)]; exact le_top) 1 le_rfl
      change SelfVis 1 (δ _)
      rw [hv] at he
      exact he.symm
    · intro i hi _
      have hp := LadderScalarRendering.level_pos
        (LadderScalarRendering.bot_not_values (F.fields (k + 1) a))
        (LadderScalarRendering.values_bound (LowOnlyRecursiveCharts.anchor_bound F a))
        (fun h => hz (h ▸ hδ.bot)) hi
      rcases LadderScalarRendering.level_supported
          (LadderScalarRendering.values (F.fields (k + 1) a)) (ceiling P) i with he | he | he
      · exact (hp he).elim
      · obtain ⟨_, x, hx⟩ := LadderScalarRendering.mem_values.mp he
        intro h
        have hb := hreflect x ((congrArg δ hx).trans h)
        exact hp (hx.symm.trans hb)
      · exact fun h => hz (he ▸ h)
    · simpa only [f, birth_ranks, LadderScalarRendering.field_readback,
        Family.fields] using horiginal

theorem decoded_lawful (a : F.Anchor (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => δ (source P hk hnext a d.1)) := by
  have hs := source_lawful P hk hnext a
  have hl := decoded_base P hk hnext a hδ hreflect horiginal
  apply map_respects_of_short_or_local hs (fun d => d.2.2) hδ
  intro c
  rcases LowOnlyPaddedStepRendering.cell_cases P hk hnext c.1 with
    ⟨b, he⟩ | ⟨hscope, hgrade, _⟩
  · right
    have hb : GradedLe ((base I F hroot hA hB hC).cell b) (A, k + 1) := by
      simpa only [he, base_index] using c.2
    have hr : RespectsSemanticsBelow (rows P hk hnext)
        ((carrier P hnext).cell (baseMap P hnext b))
        (fun d => δ (source P hk hnext a d.1)) :=
      (base_respects P hk hnext b (fun d => δ (source P hk hnext a d))).mpr (hl.mono hb)
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact hr.locality ⟨_, GradedLe.refl _⟩
  · exact Or.inl (higher_short P hk hnext c.1 hscope hgrade)

/-- Native section supply for every admitted state, with literal-top fields.
No external positive cap or lower-layer lifting theorem is used. -/
theorem exists_section {S : State I.left I.right} (hS : F.Admissible (k + 1) S) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d : I.boundary.below (A, k + 1),
        w ⟨original P hnext d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (field I d.1) := by
  obtain ⟨S₀, Q, _, _, hcap, hQeq, hQ, hcanon, δ, hδ, hread⟩ :=
    F.terminal_insertion (Nat.succ_pos k) hS 0
  let a : F.Anchor (k + 1) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have hreflect (f) (hf : δ (a.val f) = ⊥) : a.val f = ⊥ := by
    have hSf : S.profile f = ⊥ := (hread f).symm.trans hf
    have he := State.capEq_iff_profile.mp hcap f
    rw [hSf, min_bot_left] at he
    have hS₀ : S₀.profile f = ⊥ := (min_eq_bot.mp he).resolve_right (ofOrd_ne_bot 0)
    change Q.profile f = ⊥
    rw [hQeq, State.profile_normalize]
    exact (PairedSlotEncoding.normalize_bot_iff (k + 1) S₀.profile f).mpr hS₀
  have horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1))) := by
    simpa only [a, hread] using LowOnlyOrderedSources.boundary_lawful_at I F hroot (k + 1) S hS
  refine ⟨_, decoded_lawful P hk hnext a hδ hreflect horiginal, ?_⟩
  intro d
  change δ (source P hk hnext a (original P hnext d.1)) = _
  rw [source_original]
  exact hread _

theorem private_bottom_supply
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (privateAt P hnext d) = p d := by
  obtain ⟨S, hS, hr, _, _⟩ := F.private_bottom_supply hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.rightFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.rightFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))
  exact (hread ⟨_, hd⟩).trans
    ((field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d.1).trans
      (congrFun hr d))

theorem donor_bottom_supply
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (donorAt P hnext d) = p d := by
  obtain ⟨S, hS, hr, _, _⟩ := F.donor_bottom_supply hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.leftFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.leftFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))
  exact (hread ⟨_, hd⟩).trans ((field_read I S (I.leftFace.map d.1)).trans
    ((I.paste_left S.u S.v d.1).trans (congrFun hr d)))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepSupply

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.LowOnlyPaddedSupply
section _Consolidated_008

/-! # Independent physical section supply on the padded grade-two carrier

Long inherited ladder rows are handled by their actual rank tables. Only the
new grade-two leaves use short-row composition. No positive-cap transport is
used to obtain bottom supply.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedSupply
open Transform Value ExtOrd CappedDonor LowOnly
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode LowOnlyPaddedCharts
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem decoded_lower (a : F.Anchor 2) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop 2) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (LowOnlyOrderedLadder.field I d.1)))) :
    RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows (A, 2)
      (fun d => δ ((input I F hroot hA hB hC).predecessor a d.1)) := by
  let J := input I F hroot hA hB hC
  by_cases hz : δ J.ceiling = ⊥
  · have he (d) : δ (J.predecessor a d) = ⊥ :=
      le_bot_iff.mp ((hδ.mono (J.predecessor_bound a d)).trans_eq hz)
    change RespectsSemanticsBelow J.lowerRows (A, 2) (fun d => δ (J.predecessor a d.1))
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot (J.lowerRows.E c.1),
      fun _ c _ _ => ⟨c, rfl, le_rfl⟩⟩
  · let f := fun i => δ (LadderScalarRendering.level
      (LadderScalarRendering.values (F.fields 2 a)) J.ceiling i)
    apply RelativeLadderLayer.image_respects I.boundary I.rows J.one
      (LowOnlyOrderedLadder.field I) (F.fields 1) (LowOnlyOrderedLadder.proper I hB hC)
      (baseAnchor F a) f
      (hδ.mono.comp (LadderScalarRendering.level_mono
        (LadderScalarRendering.values_bound (J.bounded a))))
      (by simp only [f, LadderScalarRendering.level_zero, hδ.bot])
    · intro i
      have hv := LadderScalarRendering.level_visible (J.visible a)
        ((J.grid_visible _ J.ceiling_mem).mono (by decide : 1 ≤ 2)) i
      have he := hδ.clause5
        (LadderScalarRendering.level (LadderScalarRendering.values (J.upper a)) J.ceiling i)
        1 (by rw [gTop_of_le (by decide : 1 ≤ 2)]; exact le_top) 1 le_rfl
      change SelfVis 1 (δ _)
      rw [hv] at he
      exact he.symm
    · intro i hi _
      have hp := LadderScalarRendering.level_pos
        (LadderScalarRendering.bot_not_values (F.fields 2 a))
        (LadderScalarRendering.values_bound (J.bounded a))
        (fun h => hz (h ▸ hδ.bot)) hi
      rcases LadderScalarRendering.level_supported
          (LadderScalarRendering.values (F.fields 2 a)) J.ceiling i with he | he | he
      · exact (hp he).elim
      · obtain ⟨_, x, hx⟩ := LadderScalarRendering.mem_values.mp he
        intro h
        have hb := hreflect x ((congrArg δ hx).trans h)
        exact hp (hx.symm.trans hb)
      · exact fun h => hz (he ▸ h)
    · simpa only [f, baseAnchor_ranks, LadderScalarRendering.field_readback,
        Family.fields] using horiginal

/-- Retained proper owners can have grade two or higher. Separation, rather
than a false global predecessor grade bound, identifies their domains. -/
theorem old_respects_iff (c : Cell (input I F hroot hA hB hC).lower)
    (p : (carrier I F hroot hA hB hC).below
      ((carrier I F hroot hA hB hC).cell (old I F hroot hA hB hC c)) → ExtOrd) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC)
      ((carrier I F hroot hA hB hC).cell (old I F hroot hA hB hC c)) p ↔
    RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows
      ((input I F hroot hA hB hC).lower.cell c)
      (p ∘ SeparatedSourceLayerCarrier.ownerEquiv (input I F hroot hA hB hC).lower
        (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
        2 (by decide) hA (input I F hroot hA hB hC).separation c) := by
  let J := input I F hroot hA hB hC
  let e := SeparatedSourceLayerCarrier.ownerEquiv J.lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
    2 (by decide) hA J.separation c
  have hh := respects_iff_of_equiv e
    (fun d => (congrArg Prod.snd (SourceLayerCarrier.cell_toCell
      J.lower _ 2 (by decide) hA (.inl d.1))).symm)
    (fun d y => by simp only [e, CellScheme.scope,
      SeparatedSourceLayerCarrier.ownerEquiv_val, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index])
    (fun b d _ => (inherited_row I F hroot hA hB hC b.1 d).symm) (p ∘ e)
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hh.symm

theorem decoded_lawful (a : F.Anchor 2) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop 2) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (LowOnlyOrderedLadder.field I d.1)))) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2)
      (fun d => δ (source I F hroot hA hB hC a d.1)) := by
  let J := input I F hroot hA hB hC
  have hs := source_lawful I F hroot hA hB hC a
  have hl := decoded_lower I F hroot hA hB hC a hδ hreflect horiginal
  apply SharpWitnessComposition.map_respects_of_short_or_local hs (fun d => d.2.2) hδ
  intro c
  obtain ⟨x, hx⟩ | ⟨b, hb⟩ := LowOnlyPaddedSuccessor.cell_cases I F hroot hA hB hC c.1
  · right
    have hxc : GradedLe (J.lower.cell x) (A, 2) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    have hp : RespectsSemanticsBelow (rows I F hroot hA hB hC)
        ((carrier I F hroot hA hB hC).cell (old I F hroot hA hB hC x))
        (fun d => δ (source I F hroot hA hB hC a d.1)) := by
      apply (old_respects_iff I F hroot hA hB hC x _).mpr
      simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
        LadderWeightedSuccessor.Input.source_old, CellScheme.below.mono] using hl.mono hxc
    rcases c with ⟨c, hc⟩
    dsimp only at hx
    subst c
    exact hp.locality ⟨_, GradedLe.refl _⟩
  · left
    have hgrade : (carrier I F hroot hA hB hC).grade c.1 = 2 := by
      rw [hb]; exact congrArg Prod.snd (leaf_index I F hroot hA hB hC b)
    rw [hgrade, hb]
    intro d
    rw [leaf_row]
    exact source_short I F hroot hA hB hC b d.1

/-- Terminal insertion constructs the finite bottom reflection needed by the
long ladder rows. No global bottom-reflecting decoder is assumed. -/
theorem exists_section {S : State I.left I.right} (hS : F.Admissible 2 S) :
    ∃ w, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) w ∧
      ∀ d : I.boundary.below (A, 2),
        w ⟨original I F hroot hA hB hC d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (LowOnlyOrderedLadder.field I d.1) := by
  obtain ⟨S₀, Q, _, _, hcap, hQeq, hQ, hcanon, δ, hδ, hread⟩ :=
    F.terminal_insertion (by decide : 1 ≤ 2) hS 0
  let a : F.Anchor 2 := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have hreflect (f) (hf : δ (a.val f) = ⊥) : a.val f = ⊥ := by
    have hSf : S.profile f = ⊥ := (hread f).symm.trans hf
    have he := State.capEq_iff_profile.mp hcap f
    rw [hSf, min_bot_left] at he
    have hS₀ : S₀.profile f = ⊥ :=
      (min_eq_bot.mp he).resolve_right (ofOrd_ne_bot 0)
    change Q.profile f = ⊥
    rw [hQeq, State.profile_normalize]
    exact (PairedSlotEncoding.normalize_bot_iff 2 S₀.profile f).mpr hS₀
  have horiginal : RespectsSemanticsBelow I.rows (A, 2)
      (fun d => δ (a.val (LowOnlyOrderedLadder.field I d.1))) := by
    simpa only [a, hread] using LowOnlyOrderedSources.boundary_lawful_at I F hroot 2 S hS
  refine ⟨_, decoded_lawful I F hroot hA hB hC a hδ hreflect horiginal, ?_⟩
  intro d
  change δ (source I F hroot hA hB hC a (original I F hroot hA hB hC d.1)) = _
  rw [original_readback]
  exact hread _

theorem private_bottom_supply
    {p : I.right.scheme.below (effC n 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 2) p) :
    ∃ w, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) w ∧
      ∀ d, w (privateAt I F hroot hA hB hC d) = p d := by
  obtain ⟨S, hS, hr, _, _⟩ := F.private_bottom_supply hp
  obtain ⟨w, hw, hread⟩ := exists_section I F hroot hA hB hC hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.rightFace.map d.1)) (A, 2) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.rightFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))
  exact (hread ⟨_, hd⟩).trans
    ((LowOnlyOrderedLadder.field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by decide) (by decide) hS) d.1).trans
      (congrFun hr d))

theorem donor_bottom_supply
    {p : I.left.scheme.below (effC n 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 2) p) :
    ∃ w, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) w ∧
      ∀ d, w (donorAt I F hroot hA hB hC d) = p d := by
  obtain ⟨S, hS, hr, _, _⟩ := F.donor_bottom_supply hp
  obtain ⟨w, hw, hread⟩ := exists_section I F hroot hA hB hC hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.leftFace.map d.1)) (A, 2) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.leftFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))
  exact (hread ⟨_, hd⟩).trans
    ((LowOnlyOrderedLadder.field_donor I S d.1).trans (congrFun hr d))

end
end VaughtConjecture.Knight.LowOnlyPaddedSupply

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.LowOnlyPaddedOriginalLifts
section _Consolidated_009

/-! # Both all-cap original-face grade-two lifts on unchanged LOW rows

Bottom supply is independent. Inactive prescriptions use the capped ambient
and the checked lower lift; active ones use their own asymmetric scalar fibre.
No pair ledger or higher successor is constructed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedOriginalLifts
open Transform Value ExtOrd CappedDonor LowOnly
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem private_inactive
    {p : I.right.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hinactive : ∀ d, I.right.scheme.grade d.1 = 2 → p d ≤ γ)
    (hag : ∀ d, min (q (privateAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedPrivateLift.restore I F hroot hA hB hC hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem private_lift
    {p : I.right.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d, min (q (privateAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (privateAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := LowOnlyPaddedSupply.private_bottom_supply I F hroot hA hB hC hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.right.scheme.grade d.1 = 2 ∧ γ < p d
  · exact LowOnlyPaddedPrivateLift.active_private_lift I F hroot hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact private_inactive I F hroot hA hB hC hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

theorem donor_inactive
    {p : I.left.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hinactive : ∀ d, I.left.scheme.grade d.1 = 2 → p d ≤ γ)
    (hag : ∀ d, min (q (donorAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedDonorLift.restore I F hroot hA hB hC hp
    (hq.cap hγ) hγ hag (fun _ => min_le_right _ _) hinactive
  exact ⟨r, hr, hread, fun d => (hcap d).trans (by rw [min_assoc, min_self])⟩

/-- All permitted original caps, including bottom and top. The prescription
and ambient are arbitrary lawful inputs; every physical cap is retained. -/
theorem donor_lift
    {p : I.left.scheme.below (effC n 2) → ExtOrd}
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n 2) p)
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d, min (q (donorAt I F hroot hA hB hC d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) r ∧
      (∀ d, r (donorAt I F hroot hA hB hC d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := LowOnlyPaddedSupply.donor_bottom_supply I F hroot hA hB hC hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.left.scheme.grade d.1 = 2 ∧ γ < p d
  · exact LowOnlyPaddedDonorLift.active_donor_lift I F hroot hA hB hC hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact donor_inactive I F hroot hA hB hC hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

end
end VaughtConjecture.Knight.LowOnlyPaddedOriginalLifts

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.LowOnlyPaddedFaces
section _Consolidated_010

/-! # Actual inherited faces of the padded LOW successor

Both source layers retain each proper semantic face, including every inherited
owner domain. No bound on the grades of the old schemes is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedFaces
open Transform Value ExtOrd CappedDonor LowOnly AmalgamationPlan CoatomBoundaryExtension
open LowOnlyPaddedSuccessor
noncomputable section

section FullFace
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι} {n : ℕ}
  (P : SemScheme n) (e : Fin n ↪ ι) (he : Finset.univ.image e = B)
  {D : CellScheme A} {sem : Semantics D}
  (G : ExactSemanticFace (PointImageSemantics.rows P.scheme e he P.rows) sem)

/-- Effective full-face domain, retaining the actual occurrence order and values. -/
def fullEquiv (j : ℕ) : P.scheme.below (effC n j) ≃ D.below (B, j) :=
  (show P.scheme.below (effC n j) ≃
      (AmalgamatedBoundary.pointImage P.scheme e he).below (B, j) from {
    toFun := fun d => ⟨d.1,
      (Finset.image_subset_image (Finset.subset_univ _)).trans he.subset,
      d.2.2.trans (min_le_left _ _)⟩
    invFun := fun d => ⟨d.1, Finset.subset_univ _, le_min d.2.2 (gradeC_le d.1)⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }).trans (G.belowEquiv (B, j) (Finset.Subset.refl _))

theorem full_respects_iff (j : ℕ) (q : D.below (B, j) → ExtOrd) :
    RespectsSemanticsBelow sem (B, j) q ↔
      RespectsSemanticsBelow P.rows (effC n j) (q ∘ fullEquiv P e he G j) := by
  have h := respects_iff_of_equiv (sem' := P.rows) (sem := sem)
    (fullEquiv P e he G j) (fun d => (congrArg Prod.snd (G.index d.1)).symm)
    (fun d f => ?_) (fun c d _ => ?_)
    (q ∘ fullEquiv P e he G j)
  · simpa only [Function.comp_def, Equiv.apply_symm_apply] using h.symm
  · change P.scheme.scope d.1 ⊆ P.scheme.scope f.1 ↔
      D.scope (G.map d.1) ⊆ D.scope (G.map f.1)
    change (P.scheme.cell d.1).1 ⊆ (P.scheme.cell f.1).1 ↔
      (D.cell (G.map d.1)).1 ⊆ (D.cell (G.map f.1)).1
    rw [G.index d.1, G.index f.1]
    exact (Finset.image_subset_image_iff e.injective).symm
  · exact (G.row c.1 (PointImageSemantics.belowEquiv P.scheme e he c.1 d)).symm

end FullFace

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (rows I F hroot hA hB hC) := by
  let J := input I F hroot hA hB hC
  let lowerFace := SeparatedLayerFace.face I.boundary
    (RelativeLadderLayer.Point (X := Field I.left I.right) (Q := F.Anchor 1))
    1 Nat.one_pos (by omega) (RelativeLadderLayer.separated I.boundary
      (LowOnlyOrderedLadder.proper I hB hC)) I.rows J.lowerRows
    (RelativeLadderLayer.inherited_row I.boundary I.rows (by omega)
      (LowOnlyOrderedLadder.field I) (F.fields 1) (LowOnlyOrderedLadder.proper I hB hC)) G hT
  exact SeparatedLayerFace.face J.lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty)) 2
    (by decide) hA J.separation J.lowerRows J.rows J.inherited_row lowerFace hT

def donorFace : ExactSemanticFace I.leftRows (rows I F hroot hA hB hC) :=
  face I F hroot hA hB hC I.leftFace hB.not_ge

def privateFace : ExactSemanticFace I.rightRows (rows I F hroot hA hB hC) :=
  face I F hroot hA hB hC I.rightFace hC.not_ge

theorem donor_map (d : Cell I.left.scheme) :
    (donorFace I F hroot hA hB hC).map d = original I F hroot hA hB hC (I.leftFace.map d) := rfl

theorem private_map (d : Cell I.right.scheme) :
    (privateFace I F hroot hA hB hC).map d = original I F hroot hA hB hC (I.rightFace.map d) := rfl

/-- All caps, all inherited target grades, and equal indices. -/
theorem inherited_lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (rows I F hroot hA hB hC) h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace I F hroot hA hB hC).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I F hroot hA hB hC).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.LowOnlyPaddedFaces

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.LowOnlyPaddedPairLift
section _Consolidated_011

/-! # Exhaustive lifting through target grade two on the padded LOW carrier

A proper plan scope must be contained in an original face. This hypothesis is
proved below for a binary two-coface plan; no mixed-prescription theorem is
inferred from the two original-face endpoints.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedPairLift
open Transform Value ExtOrd CappedDonor LowOnly AmalgamationPlan CoatomBoundaryExtension
open LowOnlyPaddedSuccessor LowOnlyPaddedFaces LowOnlyPaddedCharts
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem donor_two : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (B, 2) (A, 2) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace I F hroot hA hB hC) 2
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedOriginalLifts.donor_lift I F hroot hA hB hC
    ((full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace I F hroot hA hB hC) 2 p).mp hp) hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  exact hread x

theorem donor_one : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (B, 1) (A, 1) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := lowerEquiv I F hroot hA hB hC
  let f := fullEquiv I.left I.placeLeft I.imageLeft (donorFace I F hroot hA hB hC) 1
  have hq' : RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows
      (A, 1) (q ∘ e) := by
    apply (lower_respects_iff I F hroot hA hB hC _).mpr
    simpa only [e, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyOrderedLadder.donor_lift I F hroot (by omega) hB hC
    ((full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace I F hroot hA hB hC) 1 p).mp hp) hq' hγ (fun d => hag (f d))
  refine ⟨r ∘ e.symm, (lower_respects_iff I F hroot hA hB hC r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (e.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := f.surjective d
    change r (e.symm (e (Family.donorAt F I.boundary (by omega)
      (LowOnlyOrderedLadder.donorIncl I) x))) = p (f x)
    rw [Equiv.symm_apply_apply]
    exact hread x

theorem private_two : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (C, 2) (A, 2) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace I F hroot hA hB hC) 2
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedOriginalLifts.private_lift I F hroot hA hB hC
    ((full_respects_iff I.right I.placeRight I.imageRight
      (privateFace I F hroot hA hB hC) 2 p).mp hp) hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  exact hread x

theorem private_one : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (C, 1) (A, 1) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := lowerEquiv I F hroot hA hB hC
  let f := fullEquiv I.right I.placeRight I.imageRight (privateFace I F hroot hA hB hC) 1
  have hq' : RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows
      (A, 1) (q ∘ e) := by
    apply (lower_respects_iff I F hroot hA hB hC _).mpr
    simpa only [e, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyOrderedLadder.private_lift I F hroot (by omega) hB hC
    ((full_respects_iff I.right I.placeRight I.imageRight
      (privateFace I F hroot hA hB hC) 1 p).mp hp) hq' hγ (fun d => hag (f d))
  refine ⟨r ∘ e.symm, (lower_respects_iff I F hroot hA hB hC r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (e.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := f.surjective d
    change r (e.symm (e (Family.privateAt F I.boundary (by omega)
      (LowOnlyOrderedLadder.privateIncl I) x))) = p (f x)
    rw [Equiv.symm_apply_apply]
    exact hread x

variable (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

include hcover in
theorem same_grade {S T : Finset ι} {j : ℕ}
    (hS : (S, j) ∈ Plan.gradedPlan R) (hT : (T, j) ∈ Plan.gradedPlan R)
    (hj : j ≤ 2) (hST : S ⊆ T) :
    CappedLift (rows I F hroot hA hB hC)
      (show GradedLe (S, j) (T, j) from ⟨hST, le_rfl⟩) := by
  by_cases ht : T = A
  · subst T
    by_cases hs : S = A
    · subst S; exact lift_refl
    have hjpos := (Plan.mem_gradedPlan.mp hS).2.1
    have hcases : j = 1 ∨ j = 2 := by omega
    rcases hcover S (Plan.mem_gradedPlan.mp hS).1 hs with hb | hc
    · have hBj : (B, j) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hb)⟩
      have hl := inherited_lift I F hroot hA hB hC hS hBj
        (show GradedLe (S, j) (B, j) from ⟨hb, le_rfl⟩) (Or.inl (Finset.Subset.refl _))
      have hu : CappedLift (rows I F hroot hA hB hC)
          (show GradedLe (B, j) (A, j) from ⟨hB.subset, le_rfl⟩) := by
        rcases hcases with rfl | rfl
        · exact donor_one I F hroot hA hB hC
        · exact donor_two I F hroot hA hB hC
      exact hl.comp hu
    · have hCj : (C, j) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hc)⟩
      have hl := inherited_lift I F hroot hA hB hC hS hCj
        (show GradedLe (S, j) (C, j) from ⟨hc, le_rfl⟩) (Or.inr (Finset.Subset.refl _))
      have hu : CappedLift (rows I F hroot hA hB hC)
          (show GradedLe (C, j) (A, j) from ⟨hC.subset, le_rfl⟩) := by
        rcases hcases with rfl | rfl
        · exact private_one I F hroot hA hB hC
        · exact private_two I F hroot hA hB hC
      exact hl.comp hu
  · exact inherited_lift I F hroot hA hB hC hS hT ⟨hST, le_rfl⟩
      (hcover T (Plan.mem_gradedPlan.mp hT).1 ht)

include hcover in
/-- Every permitted pair through target grade two, including equal indices
and grade changes. No completeness at any unfilled higher index is claimed. -/
theorem lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hgrade : V.2 ≤ 2) :
    CappedLift (rows I F hroot hA hB hC) h := by
  rcases U with ⟨S, i⟩
  rcases V with ⟨T, j⟩
  have hTi : (T, i) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
    ⟨(Plan.mem_gradedPlan.mp hV).1, (Plan.mem_gradedPlan.mp hU).2.1,
      h.2.trans (Plan.mem_gradedPlan.mp hV).2.2⟩
  exact (same_grade I F hroot hA hB hC hcover hU hTi (h.2.trans hgrade) h.1).raise_target
    (h := h.1) h.2

/-- The intended binary coface plan supplies coverage by construction.
This does not assert coverage for a larger plan containing new mixed scopes. -/
theorem cover_two_cofaces (s : AmalgamatedBoundaryPlan.Step A)
    (hR : R = s.plan) (hleft : B = A.erase s.a) (hright : C = A.erase s.b) :
    ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C := by
  intro S hS hs
  rw [hR] at hS
  rcases Finset.mem_union.mp hS with hS | hS
  · rcases Finset.mem_union.mp hS with hl | hr
    · exact Or.inl (hleft ▸ s.left_plan.subset_of_mem hl)
    · exact Or.inr (hright ▸ s.right_plan.subset_of_mem hr)
  · exact False.elim (hs (Finset.mem_singleton.mp hS))

theorem lift_two_cofaces (s : AmalgamatedBoundaryPlan.Step A)
    (hR : R = s.plan) (hleft : B = A.erase s.a) (hright : C = A.erase s.b)
    {U V : Finset ι × ℕ} (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hgrade : V.2 ≤ 2) :
    CappedLift (rows I F hroot hA hB hC) h :=
  lift I F hroot hA hB hC (cover_two_cofaces s hR hleft hright) hU hV h hgrade

include hcover in
/-- Completeness only through the installed height; retained proper owners
at higher grades are not removed or bounded by two. -/
theorem complete_through_two {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ 2) :
    ∃ d, (carrier I F hroot hA hB hC).cell d = J := by
  rcases J with ⟨T, j⟩
  by_cases ht : T = A
  · subst T
    have hp := (Plan.mem_gradedPlan.mp hJ).2.1
    have hc : j = 1 ∨ j = 2 := by omega
    rcases hc with rfl | rfl
    · obtain ⟨a, _⟩ := F.exists_rank_anchor (by decide : 1 ≤ 1) (F.zero_admissible 1)
      let v : RelativeLadderLayer.Point (X := Field I.left I.right) (Q := F.Anchor 1) :=
        (a, .inl ⟨0, Nat.succ_pos _⟩)
      refine ⟨old I F hroot hA hB hC (RelativeLadderLayer.added I.boundary (by omega) v), ?_⟩
      exact (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans
        (RelativeLadderLayer.added_index I.boundary (by omega) v)
    · obtain ⟨a, _⟩ := F.exists_rank_anchor (by decide : 1 ≤ 2) (F.zero_admissible 2)
      exact ⟨leaf I F hroot hA hB hC a, leaf_index I F hroot hA hB hC a⟩
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 ht)
    exact ⟨original I F hroot hA hB hC d, (original_index I F hroot hA hB hC d).trans hd⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedPairLift

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.LowOnlyPaddedInstallation
section _Consolidated_012

/-! # Coding and literal ordered faces of the recursive padded LOW carrier

Each recursive output retains both original semantic faces, with their actual
ordered occurrences and exhaustive lower domains. Coding is derived from the
canonical fields and supported native grid, not merely from shortness. Under
the two-original scope cover, completeness holds through the installed height.
No bountifulness of higher outputs is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedInstallation
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedStepRows
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section

section Fields
variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

theorem field_coded {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    IsCodedLabel j (F.fields j a d) := by
  rcases mem_codedAlphabet_iff.mp
      (CanonicalPairedProfiles.inventory_coded (Field P C) j a.property.1 d)
      with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩
end Fields

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem initial_coded : (initial I F hroot hA hB hC).rows.IsCoded := by
  let J := LowOnlyPaddedSuccessor.input I F hroot hA hB hC
  apply CanonicalCodingSupport.layer J.lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
    2 (by decide) hA J.separation J.lowerRows J.rows
    (RelativeLadderLayer.coded I.boundary I.rows (by omega)
      (field I) (F.fields 1) (proper I hB hC) I.coded) J.inherited_row
  rintro ⟨a, v⟩ d
  cases v with
  | some v => exact Empty.elim v
  | none =>
    change IsCodedLabel 2 ((LowOnlyPaddedSuccessor.rows I F hroot hA hB hC).E
      (LowOnlyPaddedSuccessor.leaf I F hroot hA hB hC a) d)
    rw [LowOnlyPaddedSuccessor.leaf_row]
    exact CanonicalCodingSupport.supported
      (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded F a)
      (LowOnlyPaddedSuccessor.source_supported I F hroot hA hB hC a d.1)

section Successor
variable {I F hroot hA hB hC} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem successor_coded (hc : P.rows.IsCoded) : (successor P hk hnext).rows.IsCoded := by
  apply CanonicalCodingSupport.layer P.carrier (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    P.rows (rows P hk hnext) hc (inherited_row P hk hnext)
  intro a d
  change IsCodedLabel (k + 1) ((rows P hk hnext).E (controller P hnext a).1 d)
  have he := (data P hk hnext).row_new (controller P hnext a) d
  exact he.symm ▸ CanonicalCodingSupport.supported
    (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded F a)
    (source_supported P hk hnext a d.1)

def successor_face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows P.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (successor P hk hnext).rows :=
  SeparatedLayerFace.face P.carrier (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) G hT

end Successor

theorem build_coded (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I F hroot hA hB hC t ht).rows.IsCoded := by
  induction t with
  | zero => exact initial_coded I F hroot hA hB hC
  | succ t ih => exact successor_coded _ _ _ (ih (by omega))

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    (t : ℕ) → (ht : t + 2 ≤ A.card) →
      ExactSemanticFace oldRows (build I F hroot hA hB hC t ht).rows
  | 0, _ => LowOnlyPaddedFaces.face I F hroot hA hB hC G hT
  | t + 1, ht => successor_face (build I F hroot hA hB hC t (by omega))
      (by omega) ht (face G hT t (by omega)) hT

theorem face_map {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T)
    (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell E) :
    (face I F hroot hA hB hC G hT t ht).map d =
      (build I F hroot hA hB hC t ht).baseMap
        (RelativeLadderLayer.old I.boundary (by omega) (G.map d)) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    exact congrArg (old (build I F hroot hA hB hC t (by omega)) (by omega)) (ih (by omega))

def donorFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.leftRows (build I F hroot hA hB hC t ht).rows :=
  face I F hroot hA hB hC I.leftFace hB.not_ge t ht

def privateFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.rightRows (build I F hroot hA hB hC t ht).rows :=
  face I F hroot hA hB hC I.rightFace hC.not_ge t ht

theorem donor_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (donorFace I F hroot hA hB hC t ht).map := by
  have he := funext (face_map I F hroot hA hB hC I.leftFace hB.not_ge t ht)
  change StrictMono (face I F hroot hA hB hC I.leftFace hB.not_ge t ht).map
  rw [he]
  exact (build I F hroot hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.left_order)

theorem private_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (privateFace I F hroot hA hB hC t ht).map := by
  have he := funext (face_map I F hroot hA hB hC I.rightFace hC.not_ge t ht)
  change StrictMono (face I F hroot hA hB hC I.rightFace hC.not_ge t ht).map
  rw [he]
  exact (build I F hroot hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.right_order)

/-- Every installed full-scope grade has an actual owner, obtained from the
constructed ceiling receipt rather than an assumed completeness contract. -/
theorem full_occupied (t : ℕ) (ht : t + 2 ≤ A.card) (j : ℕ)
    (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    ∃ d, (build I F hroot hA hB hC t ht).carrier.cell d = (A, j) := by
  obtain ⟨a, _⟩ := F.exists_rank_anchor (show 1 ≤ t + 2 by omega) (F.zero_admissible (t + 2))
  obtain ⟨d, hd, _⟩ := (build I F hroot hA hB hC t ht).ceiling_at le_rfl
    (state F a) (state_admissible F a) (state_proper F a)
    (G := ∅) (H := ⊤) (by simp) (by simp [SelfVis]) (fun _ => le_top) j hj hjt
  exact ⟨d, hd⟩

theorem complete_through (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ t + 2) :
    ∃ d, (build I F hroot hA hB hC t ht).carrier.cell d = J := by
  rcases J with ⟨T, j⟩
  by_cases hT : T = A
  · subst T
    exact full_occupied I F hroot hA hB hC t ht j (Plan.mem_gradedPlan.mp hJ).2.1 hj
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 hT)
    refine ⟨(build I F hroot hA hB hC t ht).baseMap
      (RelativeLadderLayer.old I.boundary (by omega) d), ?_⟩
    exact ((build I F hroot hA hB hC t ht).base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd)

/-- At the full available height every graded-plan index is occupied. This
packages completeness, not the still separate bountifulness assertion. -/
theorem complete (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.IsComplete := by
  intro J hJ
  have hp := build_plan I F hroot hA hB hC (A.card - 2) (by omega)
  have hJ' : J ∈ Plan.gradedPlan R := by rwa [hp] at hJ
  have hg := (Plan.mem_gradedPlan.mp hJ').2.2
  have hs := I.boundary.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hJ').1
  have hc := Finset.card_le_card hs
  exact complete_through I F hroot hA hB hC hcover (A.card - 2) (by omega) hJ' (by omega)

/-- The literal face transport also preserves the original bountiful clauses
for targets contained in either input, at all grades. -/
theorem inherited_lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (build I F hroot hA hB hC t ht).rows h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace I F hroot hA hB hC t ht).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I F hroot hA hB hC t ht).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.LowOnlyPaddedInstallation

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLiftingReady
section _Consolidated_013

/-! # Checked lower lifting and incoming rendering on the same padded carrier

The renderer is ported unchanged from integration commit
49f4d94eb2b5fca4a0232e3f96a80f629441b109. Both the lifting invariant and the
incoming semantic contract are now proved on its actual predecessor, not
fields of an assumed successor record. No grade-three layer is installed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLiftingReady
open Transform Value ExtOrd CappedDonor LowOnly AmalgamationPlan
open LowOnlyPaddedSuccessor LowOnlyPaddedRendering
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

include hcover

theorem through_two : TargetGradeLifting.Through (rows I F hroot hA hB hC) 2 :=
  fun hU hV h hj => LowOnlyPaddedPairLift.lift I F hroot hA hB hC hcover hU hV h hj

/-- Only the actual grade cut is bountiful. This neither fills nor asserts
completeness at higher indices of the full carrier. -/
theorem grade_two_bountiful :
    (GradeCutBoundary.rows (carrier I F hroot hA hB hC) 2
      (rows I F hroot hA hB hC)).IsBountiful :=
  TargetGradeLifting.gradeCut_bountiful _ (by decide)
    (through_two I F hroot hA hB hC hcover)

/-- Integration's selected incoming section and the complete lower lifting
invariant coexist on these exact rows. Properness is required only for the
selected source profile, not for arbitrary physical lifting prescriptions. -/
theorem incoming_ready {j : ℕ} (hj : 2 ≤ j) (S : State I.left I.right)
    (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H) (hHG : H ∈ G)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, j)
      (fun d => render I F hroot hA hB hC hj S hS hp G H d.1) ∧
    TargetGradeLifting.Through (rows I F hroot hA hB hC) 2 ∧
    (∀ d, render I F hroot hA hB hC hj S hS hp G H d ≤ H) ∧
    (∀ d, OrbitPrefixSupport.Supported j (G : Set ExtOrd) S.profile
      (render I F hroot hA hB hC hj S hS hp G H d)) ∧
    ∀ d : Cell I.boundary,
      render I F hroot hA hB hC hj S hS hp G H (original I F hroot hA hB hC d) =
        S.profile (LowOnlyOrderedLadder.field I d) :=
  ⟨render_lawful I F hroot hA hB hC hj S hS hp hG hH hb,
    through_two I F hroot hA hB hC hcover,
    render_bound I F hroot hA hB hC hj S hS hp hH hb,
    render_supported I F hroot hA hB hC hj S hS hp hj hHG,
    render_original I F hroot hA hB hC hj S hS hp hG hH⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedLiftingReady

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.LowOnlyPaddedEndpoints
section _Consolidated_014

/-! # Closed recursive LOW installation endpoints

The actual recursive outputs preserve KVC's checked grade-two lifting ledger.
They also admit native sections, including literal top, at every constructed
height. At full height this supplies a lawful whole display on the coded,
consistent, complete carrier, with both original faces literal. Higher lifting
and the separator readback remain separate; no legal probe is packaged here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedEndpoints
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedInstallation
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

section Step
variable {I F hroot hA hB hC} {k r : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The actual row identities discharge all generic transport premises. -/
theorem successor_through (hr : r ≤ k) (hl : TargetGradeLifting.Through P.rows r) :
    TargetGradeLifting.Through (successor P hk hnext).rows r :=
  TargetGradeLifting.through_separated P.rows (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    (LowOnlyPaddedStepRows.rows P hk hnext)
    (LowOnlyPaddedStepRows.inherited_row P hk hnext) (by omega) hl
end Step

theorem through_two (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) :
    TargetGradeLifting.Through (build I F hroot hA hB hC t ht).rows 2 := by
  induction t with
  | zero => exact LowOnlyPaddedLiftingReady.through_two I F hroot hA hB hC hcover
  | succ t ih =>
    exact successor_through (build I F hroot hA hB hC t (by omega))
      (by omega) ht (by omega) (ih (by omega))

theorem grade_two_bountiful (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) :
    (GradeCutBoundary.rows (build I F hroot hA hB hC t ht).carrier 2
      (build I F hroot hA hB hC t ht).rows).IsBountiful :=
  TargetGradeLifting.gradeCut_bountiful (build I F hroot hA hB hC t ht).rows (r := 2) (by decide)
    (through_two I F hroot hA hB hC hcover t ht)

def original (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell I.boundary) :
    Cell (build I F hroot hA hB hC t ht).carrier :=
  (build I F hroot hA hB hC t ht).baseMap
    (RelativeLadderLayer.old I.boundary (by omega) d)

theorem original_index (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell I.boundary) :
    (build I F hroot hA hB hC t ht).carrier.cell (original I F hroot hA hB hC t ht d) =
      I.boundary.cell d :=
  ((build I F hroot hA hB hC t ht).base_index _).trans
    (RelativeLadderLayer.old_index I.boundary (by omega) d)

theorem exists_native_section (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S) :
    ∃ w, RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) w ∧
      ∀ d : I.boundary.below (A, t + 2),
        w ⟨original I F hroot hA hB hC t ht d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (field I d.1) := by
  cases t with
  | zero => exact LowOnlyPaddedSupply.exists_section I F hroot hA hB hC hS
  | succ t =>
    exact LowOnlyPaddedStepSupply.exists_section
      (build I F hroot hA hB hC t (by omega)) (by omega) ht hS

/-- Literal whole displays on the full-height output. This is an existence
theorem for sections, not arbitrary-ambient cap lifting or a stage-bound claim. -/
theorem exists_whole_section {S : State I.left I.right} (hS : F.Admissible A.card S) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      ∀ d : Cell I.boundary,
        w (original I F hroot hA hB hC (A.card - 2) (by omega) d) = S.profile (field I d) := by
  have hn : A.card - 2 + 2 = A.card := by omega
  obtain ⟨w, hw, hread⟩ := exists_native_section I F hroot hA hB hC
    (A.card - 2) (by omega) (hn.symm ▸ hS)
  let D := (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier
  have hall (d : Cell D) : GradedLe (D.cell d) (A, A.card - 2 + 2) := by
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    exact ⟨hs, ((D.grade_le_card_scope d).trans (Finset.card_le_card hs)).trans_eq hn.symm⟩
  refine ⟨fun d => w ⟨d, hall d⟩, hw.toRespects hall, ?_⟩
  intro d
  have hd : GradedLe (I.boundary.cell d) (A, A.card - 2 + 2) := by
    have hs := I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d)
    exact ⟨hs, ((I.boundary.grade_le_card_scope d).trans
      (Finset.card_le_card hs)).trans_eq hn.symm⟩
  exact hread ⟨d, hd⟩

/-- Both actual ordered faces, not merely numerical readout functions, retain
the selected original labels in the whole display. -/
theorem exists_whole_faces {S : State I.left I.right} (hS : F.Admissible A.card S) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d, w ((donorFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.u d) ∧
      ∀ d, w ((privateFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.v d := by
  obtain ⟨w, hw, hread⟩ := exists_whole_section I F hroot hA hB hC hS
  refine ⟨w, hw, ?_, ?_⟩
  · intro d
    rw [donorFace, face_map]
    exact (hread (I.leftFace.map d)).trans
      ((field_read I S (I.leftFace.map d)).trans (I.paste_left S.u S.v d))
  · intro d
    rw [privateFace, face_map]
    exact (hread (I.rightFace.map d)).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d)

end
end VaughtConjecture.Knight.LowOnlyPaddedEndpoints

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.LowOnlyPaddedRestriction
section _Consolidated_015

/-! # Exact earlier lower sets inside every later recursive LOW layer

New full-scope owners have strictly larger grades. Thus every earlier lower
set is literally inherited, with a constructed occurrence equivalence and
lawfulness transport. These are row facts, independent of higher lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedRestriction
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card) (J : Finset ι × ℕ) (hJ : J.2 ≤ t + 2)

def belowEquiv : (r : ℕ) → (hr : t + r + 2 ≤ A.card) →
    (build I F hroot hA hB hC t ht).carrier.below J ≃
      (build I F hroot hA hB hC (t + r) hr).carrier.below J
  | 0, _ => Equiv.refl _
  | r + 1, hr =>
    (belowEquiv r (by omega)).trans
      (HighLayerBountiful.equiv (build I F hroot hA hB hC (t + r) (by omega)).carrier
        (F.Anchor (t + r + 2 + 1)) (t + r + 2 + 1) (by omega) (by omega) J
        (fun h => by have := h.2; omega))

theorem belowEquiv_index (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (d : (build I F hroot hA hB hC t ht).carrier.below J) :
    (build I F hroot hA hB hC (t + r) hr).carrier.cell
        (belowEquiv I F hroot hA hB hC t ht J hJ r hr d).1 =
      (build I F hroot hA hB hC t ht).carrier.cell d.1 := by
  induction r with
  | zero => rfl
  | succ r ih =>
    exact (HighLayerBountiful.equiv_cell
      (build I F hroot hA hB hC (t + r) (by omega)).carrier
      (F.Anchor (t + r + 2 + 1)) (t + r + 2 + 1) (by omega) (by omega)
      J (fun h => by have := h.2; omega) _).trans (ih (by omega))

/-- Pullback of an arbitrary lawful section along the actual occurrence map.
No agreement of independently selected renderings is used. -/
theorem pullback (r : ℕ) (hr : t + r + 2 ≤ A.card)
    {q : (build I F hroot hA hB hC (t + r) hr).carrier.below J → ExtOrd}
    (hq : RespectsSemanticsBelow (build I F hroot hA hB hC (t + r) hr).rows J q) :
    RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows J
      (q ∘ belowEquiv I F hroot hA hB hC t ht J hJ r hr) := by
  induction r with
  | zero => exact hq
  | succ r ih =>
    let P := build I F hroot hA hB hC (t + r) (by omega)
    have hnot : ¬ GradedLe (A, t + r + 2 + 1) J := fun h => by have := h.2; omega
    let e := HighLayerBountiful.equiv P.carrier (F.Anchor (t + r + 2 + 1))
      (t + r + 2 + 1) (by omega) (by omega) J hnot
    have hp : RespectsSemanticsBelow P.rows J (q ∘ e) := by
      apply (SeparatedLayerFace.respects_iff P.carrier (F.Anchor (t + r + 2 + 1))
        (t + r + 2 + 1) (by omega) (by omega)
        (P.separated I F hroot hA hB hC (by omega)) P.rows
        (LowOnlyPaddedStepRows.rows P (by omega) (by omega))
        (LowOnlyPaddedStepRows.inherited_row P (by omega) (by omega)) J hnot _).mpr
      change RespectsSemanticsBelow (LowOnlyPaddedStepRows.rows P (by omega) (by omega))
        J (fun x => q (e (e.symm x)))
      simp only [Equiv.apply_symm_apply]
      exact hq
    exact ih (by omega) hp

/-- A whole lawful section restricts lawfully to every earlier native target. -/
theorem whole_pullback (r : ℕ) (hr : t + r + 2 ≤ A.card)
    {q : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows q) :
    RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows J
      (fun d => q (belowEquiv I F hroot hA hB hC t ht J hJ r hr d).1) :=
  pullback I F hroot hA hB hC t ht J hJ r hr (hq.toBelow J)

variable {t ht J hJ}

/-- Earlier original occurrences remain the same original occurrences after
transport through all later layers. -/
theorem belowEquiv_original (t : ℕ) (ht : t + 2 ≤ A.card) (J : Finset ι × ℕ)
    (hJ : J.2 ≤ t + 2) (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (d : I.boundary.below J) :
    (belowEquiv I F hroot hA hB hC t ht J hJ r hr
      ⟨LowOnlyPaddedEndpoints.original I F hroot hA hB hC t ht d.1,
        by rw [LowOnlyPaddedEndpoints.original_index]; exact d.2⟩).1 =
      LowOnlyPaddedEndpoints.original I F hroot hA hB hC (t + r) hr d.1 := by
  induction r with
  | zero => rfl
  | succ r ih =>
    change LowOnlyPaddedStepRows.old (build I F hroot hA hB hC (t + r) (by omega))
      (by omega) (belowEquiv I F hroot hA hB hC t ht J hJ r (by omega)
        ⟨LowOnlyPaddedEndpoints.original I F hroot hA hB hC t ht d.1,
          by rw [LowOnlyPaddedEndpoints.original_index]; exact d.2⟩).1 = _
    exact congrArg (LowOnlyPaddedStepRows.old
      (build I F hroot hA hB hC (t + r) (by omega)) (by omega)) (ih (by omega))

/-- The retained long grade-one base of any constructed layer is lawful on
restriction. Availability is supplied by an actual full-scope base tip. -/
theorem base_pullback {k : ℕ} (P : Layer I F hroot hA hB hC k)
    {q : Cell P.carrier → ExtOrd} (hq : RespectsSemantics P.rows q) :
    RespectsSemanticsBelow (baseRows I F hroot hA hB hC) (A, 1)
      (fun d => q (P.baseMap d.1)) := by
  obtain ⟨a, _⟩ := F.exists_rank_anchor le_rfl (F.zero_admissible 1)
  let c : Cell (base I F hroot hA hB hC) :=
    RelativeLadderLayer.added I.boundary (by omega) (SupportLadderRows.leaf (Nat.succ_pos _) a)
  have hc : (base I F hroot hA hB hC).cell c = (A, 1) :=
    RelativeLadderLayer.added_index I.boundary (by omega) _
  have hp := (P.base_respects c q).mp (hq.toBelow _)
  exact GradeCutLayerRows.cast_respects (base I F hroot hA hB hC)
    (baseRows I F hroot hA hB hC) hc hp

end
end VaughtConjecture.Knight.LowOnlyPaddedRestriction

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.LowOnlyPaddedRenderChart
section _Consolidated_016

/-! # Native source charts through later selected LOW renderings

Later selected renderings need not restrict to independently selected earlier
renderings. They do restrict to a numerical image of one native source. The
composite map is proved bounded through that native grade; it is not asserted
to be a faithful witness on long rows. All complete fields and the reserved
ceiling are read through the same map.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedRenderChart
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedRestriction
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- The actual native source on the seed or a constructed successor. -/
def nativeSource : (t : ℕ) → (ht : t + 2 ≤ A.card) → F.Anchor (t + 2) →
    Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd
  | 0, _, a => LowOnlyPaddedSuccessor.source I F hroot hA hB hC a
  | t + 1, ht, a => LowOnlyPaddedStepRows.source
      (build I F hroot hA hB hC t (by omega)) (by omega) ht a

/-- At its own height, the renderer is the decoder of one admitted source. -/
theorem native_chart (t : ℕ) (ht : t + 2 ≤ A.card) {j : ℕ} (hj : t + 2 ≤ j)
    (S : State I.left I.right) (hS : F.Admissible j S) (hp : ∀ f, S.profile f ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + 2) z)
    (hH : SelfVis (t + 2) H) (hb : ∀ f, S.profile f ≤ H) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      BoundedMap (t + 2) σ ∧
      (∀ f, σ (a.val f) = S.profile f) ∧
      σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) = H ∧
      ∀ d, (build I F hroot hA hB hC t ht).render hj S hS hp G H d =
        σ (nativeSource I F hroot hA hB hC t ht a d) := by
  let a := LowOnlyRecursiveCoverage.normalizedAnchor F (by omega) hj hS hp
  let σ := PairedSlotDecoder.decode (t + 2) (PairedSlotEncoding.values S.profile) G H
  refine ⟨a, σ, boundedMap_of_witness (PairedSlotDecoder.decode_witness hG hH), ?_,
    decode_reserved_ceiling hH hb, ?_⟩
  · intro f
    have ha := LowOnlyRecursiveCoverage.normalizedAnchor_fields F (by omega) hj hS hp
    change σ (F.fields (t + 2) a f) = _
    rw [show F.fields (t + 2) a = PairedSlotEncoding.normalize (t + 2) S.profile from ha]
    exact PairedSlotDecoder.decode_normalize hG hH hp f
  · intro d
    cases t <;> rfl

/-- One native source chart survives any number of later rendering steps.
The field receipts include future fields, not only current physical reads. -/
theorem later_chart (t : ℕ) (ht : t + 2 ≤ A.card) (r : ℕ)
    (hr : t + r + 2 ≤ A.card) {j : ℕ} (hj : t + r + 2 ≤ j)
    (S : State I.left I.right) (hS : F.Admissible j S) (hp : ∀ f, S.profile f ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + r + 2) z)
    (hH : SelfVis (t + r + 2) H) (hb : ∀ f, S.profile f ≤ H) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      BoundedMap (t + 2) σ ∧
      (∀ f, σ (a.val f) = S.profile f) ∧
      σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) = H ∧
      ∀ d : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2),
        (build I F hroot hA hB hC (t + r) hr).render hj S hS hp G H
          (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr d).1 =
            σ (nativeSource I F hroot hA hB hC t ht a d.1) := by
  induction r generalizing j S G H with
  | zero =>
    obtain ⟨a, σ, hσ, hf, hc, hd⟩ := native_chart I F hroot hA hB hC t ht hj S hS hp hG hH hb
    exact ⟨a, σ, hσ, hf, hc, fun d => hd d.1⟩
  | succ r ih =>
    let P := build I F hroot hA hB hC (t + r) (by omega)
    let a₁ := LowOnlyPaddedStepRendering.normalized hj S hS hp
    let T := state F a₁
    have hT := state_admissible F a₁
    have hpT := state_proper F a₁
    have hG₁ : ∀ z ∈ LowOnlyPaddedStepRows.grid P, SelfVis (t + r + 2) z :=
      fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ _)
    have hH₁ : SelfVis (t + r + 2) (LowOnlyPaddedStepRows.ceiling P) :=
      (sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ _)
    have hb₁ : ∀ f, T.profile f ≤ LowOnlyPaddedStepRows.ceiling P := by
      intro f
      rw [show T.profile = F.fields (t + r + 2 + 1) a₁ from state_profile F a₁]
      exact LowOnlyRecursiveCharts.anchor_bound F a₁ f
    obtain ⟨a, τ, hτ, hf, hc, hd⟩ := ih (by omega) (Nat.le_succ _) T hT hpT hG₁ hH₁ hb₁
    let δ := PairedSlotDecoder.decode (t + r + 2 + 1)
      (PairedSlotEncoding.values S.profile) G H
    have hδ := PairedSlotDecoder.decode_witness
      (S := PairedSlotEncoding.values S.profile) hG hH
    have hδb : BoundedMap (t + r + 2 + 1) δ := boundedMap_of_witness hδ
    have hcomp : BoundedMap (t + 2) (δ ∘ τ) :=
      ⟨by simp only [Function.comp_apply, hτ.bot, hδb.bot], hδb.mono.comp hτ.mono,
        fun x k i hk hi => by
          simp only [Function.comp_apply]
          rw [hτ.comm x k i hk hi, hδb.comm _ k i (by omega) hi]⟩
    have hfields (f : Field I.left I.right) : δ (T.profile f) = S.profile f := by
      change δ ((state F a₁).profile f) = _
      rw [state_profile, LowOnlyPaddedStepRendering.normalized_fields]
      exact PairedSlotDecoder.decode_normalize hG hH hp f
    refine ⟨a, δ ∘ τ, hcomp, fun f => (congrArg δ (hf f)).trans (hfields f),
      (congrArg δ hc).trans (decode_reserved_ceiling hH hb), ?_⟩
    intro d
    change δ (LowOnlyPaddedStepRows.source P (by omega) (by omega) a₁
      (LowOnlyPaddedStepRows.old P (by omega)
        (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r (by omega) d).1)) = _
    rw [LowOnlyPaddedStepRows.source_old]
    exact congrArg δ (hd d)

/-- The same chart for a later raw source, before its final decoder. -/
theorem source_chart (t : ℕ) (ht : t + 2 ≤ A.card) (r : ℕ)
    (hr : t + r + 2 ≤ A.card) (b : F.Anchor (t + r + 2)) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      BoundedMap (t + 2) σ ∧
      (∀ f, σ (a.val f) = b.val f) ∧
      σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) =
        CanonicalFieldLayer.ceiling (t + r + 2) (Field I.left I.right) ∧
      ∀ d : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2),
        nativeSource I F hroot hA hB hC (t + r) hr b
          (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr d).1 =
            σ (nativeSource I F hroot hA hB hC t ht a d.1) := by
  cases r with
  | zero => exact ⟨b, id, ⟨rfl, monotone_id, fun _ _ _ _ _ => rfl⟩,
      fun _ => rfl, rfl, fun _ => rfl⟩
  | succ r =>
    let P := build I F hroot hA hB hC (t + r) (by omega)
    have hG : ∀ z ∈ LowOnlyPaddedStepRows.grid P, SelfVis (t + r + 2) z :=
      fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ _)
    have hH : SelfVis (t + r + 2) (LowOnlyPaddedStepRows.ceiling P) :=
      (sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ _)
    have hb : ∀ f, (state F b).profile f ≤ LowOnlyPaddedStepRows.ceiling P := by
      intro f
      rw [state_profile]
      exact LowOnlyRecursiveCharts.anchor_bound F b f
    obtain ⟨a, σ, hσ, hf, hc, hd⟩ := later_chart I F hroot hA hB hC t ht r
      (by omega) (Nat.le_succ _) (state F b) (state_admissible F b)
      (state_proper F b) hG hH hb
    refine ⟨a, σ, hσ, ?_, hc, ?_⟩
    · intro f
      exact (hf f).trans (congrFun (state_profile F b) f)
    · intro d
      change LowOnlyPaddedStepRows.source P (by omega) (by omega) b
        (LowOnlyPaddedStepRows.old P (by omega)
          (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r (by omega) d).1) = _
      rw [LowOnlyPaddedStepRows.source_old]
      exact hd d

end
end VaughtConjecture.Knight.LowOnlyPaddedRenderChart

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStage
section _Consolidated_017

/-! # Stage-bounded displays on the actual recursive LOW carrier

Supported terminal decoding controls every physical coordinate, not only the
two original faces. Literal top is permitted. Neither higher bountifulness nor
the model's realization of the separator is assumed or asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStage
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedInstallation
open LowOnlyPaddedEndpoints
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Native section supply with support at every installed coordinate. -/
theorem exists_native_supported (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S) :
    ∃ w, RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) w ∧
      (∀ d : I.boundary.below (A, t + 2),
        w ⟨original I F hroot hA hB hC t ht d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (field I d.1)) ∧
      ∀ d, OrbitPrefixSupport.Supported (t + 2) ({⊤} : Set ExtOrd) S.profile (w d) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, hsupp⟩ :=
    F.exists_supported_decoder (by omega : 1 ≤ t + 2) hS
  let a : F.Anchor (t + 2) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, t + 2)
      (fun d => δ (a.val (field I d.1))) := by
    simpa only [a, hread] using LowOnlyOrderedSources.boundary_lawful_at I F hroot (t + 2) S hS
  cases t with
  | zero =>
    refine ⟨_, LowOnlyPaddedSupply.decoded_lawful I F hroot hA hB hC a hδ
      hreflect horiginal, ?_, fun d => hsupp _⟩
    intro d
    change δ (LowOnlyPaddedSuccessor.source I F hroot hA hB hC a
      (LowOnlyPaddedSuccessor.original I F hroot hA hB hC d.1)) = _
    rw [LowOnlyPaddedSuccessor.original_readback]
    exact hread _
  | succ t =>
    let P := build I F hroot hA hB hC t (by omega)
    refine ⟨_, LowOnlyPaddedStepSupply.decoded_lawful P (by omega) ht a hδ
      hreflect horiginal, ?_, fun d => hsupp _⟩
    intro d
    change δ (LowOnlyPaddedStepRows.source P (by omega) ht a
      (LowOnlyPaddedStepDecode.original P ht d.1)) = _
    rw [LowOnlyPaddedStepDecode.source_original]
    exact hread _

/-- Full-height support, with every original label retained literally. -/
theorem exists_whole_supported {S : State I.left I.right} (hS : F.Admissible A.card S) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d : Cell I.boundary,
        w (original I F hroot hA hB hC (A.card - 2) (by omega) d) = S.profile (field I d)) ∧
      ∀ d, OrbitPrefixSupport.Supported A.card ({⊤} : Set ExtOrd) S.profile (w d) := by
  have hn : A.card - 2 + 2 = A.card := by omega
  obtain ⟨w, hw, hread, hsupp⟩ := exists_native_supported I F hroot hA hB hC
    (A.card - 2) (by omega) (hn.symm ▸ hS)
  let D := (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier
  have hall (d : Cell D) : GradedLe (D.cell d) (A, A.card - 2 + 2) := by
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    exact ⟨hs, ((D.grade_le_card_scope d).trans (Finset.card_le_card hs)).trans_eq hn.symm⟩
  refine ⟨fun d => w ⟨d, hall d⟩, hw.toRespects hall, ?_, ?_⟩
  · intro d
    have hd : GradedLe (I.boundary.cell d) (A, A.card - 2 + 2) := by
      have hs := I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d)
      exact ⟨hs, ((I.boundary.grade_le_card_scope d).trans
        (Finset.card_le_card hs)).trans_eq hn.symm⟩
    exact hread ⟨d, hd⟩
  · intro d
    simpa only [hn] using hsupp ⟨d, hall d⟩

/-- A whole lawful display bounded by the same limit as the proper original
fields. Auxiliary values cannot escape that limit through unused codes. -/
theorem exists_whole_lt_limit {S : State I.left I.right} (hS : F.Admissible A.card S)
    {l : Ordinal.{0}} (hl : limitPart l = l)
    (hbound : ∀ f, S.profile f ≠ ⊤ → S.profile f < ofOrd l) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d, w ((donorFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.u d) ∧
      (∀ d, w ((privateFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.v d) ∧
      ∀ d, w d ≠ ⊤ → w d < ofOrd l := by
  obtain ⟨w, hw, hread, hsupp⟩ := exists_whole_supported I F hroot hA hB hC hS
  refine ⟨w, hw, ?_, ?_, fun d hd =>
    CappedDonor.Ref.supported_top_lt_limit hl hbound (hsupp d) hd⟩
  · intro d
    rw [donorFace, face_map]
    exact (hread (I.leftFace.map d)).trans
      ((field_read I S (I.leftFace.map d)).trans (I.paste_left S.u S.v d))
  · intro d
    rw [privateFace, face_map]
    exact (hread (I.rightFace.map d)).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d)

end
end VaughtConjecture.Knight.LowOnlyPaddedStage

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.LowOnlyPaddedSelectedChart
section _Consolidated_018

/-! # A whole LOW display with a simultaneous native chart

Supported terminal decoding constructs the whole display. Descent through
the actual later rendering steps retains a single numerical native chart,
including all future fields and its ceiling. No exact cross-grade identity
of selected renderings and no lifting hypothesis is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedSelectedChart
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedInstallation
open LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedRenderChart SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem native_source_original (t : ℕ) (ht : t + 2 ≤ A.card)
    (a : F.Anchor (t + 2)) (d : Cell I.boundary) :
    nativeSource I F hroot hA hB hC t ht a (original I F hroot hA hB hC t ht d) =
      a.val (field I d) := by
  cases t with
  | zero => exact LowOnlyPaddedSuccessor.original_readback I F hroot hA hB hC a d
  | succ t => exact LowOnlyPaddedStepDecode.source_original _ _ _ a d

theorem native_decoded_lawful (t : ℕ) (ht : t + 2 ≤ A.card)
    (a : F.Anchor (t + 2)) {δ : ExtOrd → ExtOrd} (hδ : Witness (gTop (t + 2)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, t + 2)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2)
      (fun d => δ (nativeSource I F hroot hA hB hC t ht a d.1)) := by
  cases t with
  | zero => exact LowOnlyPaddedSupply.decoded_lawful I F hroot hA hB hC a hδ hreflect horiginal
  | succ t => exact LowOnlyPaddedStepSupply.decoded_lawful _ _ _ a hδ hreflect horiginal

/-- Every native source has the same complete padded-base rank table,
with a constructed admitted rank anchor. -/
theorem native_source_base (t : ℕ) (ht : t + 2 ≤ A.card) (a : F.Anchor (t + 2)) :
    ∃ b : F.Anchor 1,
      RelativeLadderLayer.ranks (F.fields 1) b = LadderScalarRendering.fieldRank a.val ∧
      ∀ d : Cell (base I F hroot hA hB hC),
        nativeSource I F hroot hA hB hC t ht a
          ((build I F hroot hA hB hC t ht).baseMap d) =
        RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (F.fields 1)
          b a.val (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) d := by
  cases t with
  | zero =>
    refine ⟨LowOnlyPaddedSuccessor.baseAnchor F a,
      funext (LowOnlyPaddedSuccessor.baseAnchor_ranks F a), ?_⟩
    intro d
    exact (LowOnlyPaddedSuccessor.input I F hroot hA hB hC).source_old a d
  | succ t =>
    let P := build I F hroot hA hB hC t (by omega)
    exact ⟨LowOnlyPaddedStepSupply.birth P a,
      funext (LowOnlyPaddedStepSupply.birth_ranks P a),
      LowOnlyPaddedStepSupply.source_base P (by omega) ht a⟩

/-- The native chart and the whole supported display are produced together.
One top complete field makes the chart's reserved ceiling top. -/
theorem exists_whole_chart (t : ℕ) (ht : t + 2 ≤ A.card) (r : ℕ)
    (hr : t + r + 2 ≤ A.card) (hfull : t + r + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + r + 2) S)
    (htop : ∃ f, S.profile f = ⊤) :
    ∃ w : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (t + r) hr d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + r + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
        BoundedMap (t + 2) σ ∧
        (∀ f, σ (a.val f) = S.profile f) ∧
        σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) = ⊤ ∧
        ∀ d : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2),
          w (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr d).1 =
            σ (nativeSource I F hroot hA hB hC t ht a d.1) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, hsupp⟩ :=
    F.exists_supported_decoder (by omega) hS
  let b : F.Anchor (t + r + 2) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, t + r + 2)
      (fun d => δ (b.val (field I d.1))) := by
    simpa only [b, hread] using
      LowOnlyOrderedSources.boundary_lawful_at I F hroot (t + r + 2) S hS
  have hw := native_decoded_lawful I F hroot hA hB hC (t + r) hr b hδ hreflect horiginal
  have hall (d : Cell (build I F hroot hA hB hC (t + r) hr).carrier) :
      GradedLe ((build I F hroot hA hB hC (t + r) hr).carrier.cell d) (A, t + r + 2) := by
    let D := (build I F hroot hA hB hC (t + r) hr).carrier
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    exact ⟨hs, ((D.grade_le_card_scope d).trans (Finset.card_le_card hs)).trans_eq hfull.symm⟩
  obtain ⟨a, τ, hτ, hf, hc, hd⟩ := source_chart I F hroot hA hB hC t ht r hr b
  have hcomp : BoundedMap (t + 2) (δ ∘ τ) :=
    ⟨by simp only [Function.comp_apply, hτ.bot, hδ.bot], hδ.mono.comp hτ.mono,
      fun x k i hk hi => by
        simp only [Function.comp_apply]
        rw [hτ.comm x k i hk hi,
          (boundedMap_of_witness hδ).comm _ k i (by omega) hi]⟩
  have hceiling : δ (CanonicalFieldLayer.ceiling (t + r + 2) (Field I.left I.right)) = ⊤ := by
    obtain ⟨f, hf⟩ := htop
    apply top_le_iff.mp
    exact (hf.symm.trans (hread f).symm).le.trans
      (hδ.mono (LowOnlyRecursiveCharts.anchor_bound F b f))
  refine ⟨fun d => δ (nativeSource I F hroot hA hB hC (t + r) hr b d),
    hw.toRespects hall, ?_, fun d => hsupp _, a, δ ∘ τ, hcomp, ?_,
    (congrArg δ hc).trans hceiling, ?_⟩
  · intro d
    exact (congrArg δ (native_source_original I F hroot hA hB hC (t + r) hr b d)).trans
      (hread _)
  · intro f
    exact (congrArg δ (hf f)).trans (hread f)
  · intro d
    exact congrArg δ (hd d)

end
end VaughtConjecture.Knight.LowOnlyPaddedSelectedChart

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepFaces
section _Consolidated_019

/-! # Literal original faces through the padded tower

Each original face retains its entire old domain and rows. Lower target-grade
lifting transports through the actual installation, without a global grade
bound on retained proper owners.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepFaces
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- Literal faces survive the entire installed tower, not just its field readings. -/
def layerFace {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows P.rows := by
  let L := SeparatedLayerFace.face I.boundary
    (RelativeLadderLayer.Point (X := Field I.left I.right) (Q := F.Anchor 1))
    1 Nat.one_pos (by omega) (RelativeLadderLayer.separated I.boundary
      (LowOnlyOrderedLadder.proper I hB hC)) I.rows (baseRows I F hroot hA hB hC)
    (RelativeLadderLayer.inherited_row I.boundary I.rows (by omega)
      (field I) (F.fields 1) (LowOnlyOrderedLadder.proper I hB hC)) G hT
  exact {
    map := L.map.trans ⟨P.baseMap, P.base_mono.injective⟩
    index := fun d => (P.base_index _).trans (L.index d)
    exhaustive := fun z hz => by
      rcases P.cases z with ⟨d, rfl⟩ | ⟨hs, _, _⟩
      · obtain ⟨c, rfl⟩ := L.exhaustive d (by
          change (P.carrier.cell (P.baseMap d)).1 ⊆ T at hz
          rwa [P.base_index] at hz)
        exact ⟨c, rfl⟩
      · exact False.elim (hT (hs ▸ hz))
    row := fun c d => (P.base_row (L.map c)
      ⟨L.map d.1, by rw [L.index, L.index]; exact d.2⟩).trans (L.row c d) }

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (rows P hk hnext) :=
  SeparatedLayerFace.face P.carrier (F.Anchor (k + 1)) (k + 1) (Nat.succ_pos k) hnext
    (P.separated I F hroot hA hB hC (by omega)) P.rows (rows P hk hnext)
    (inherited_row P hk hnext) (layerFace P G hT) hT

def privateFace : ExactSemanticFace I.rightRows (rows P hk hnext) :=
  face P hk hnext I.rightFace hC.not_ge

def donorFace : ExactSemanticFace I.leftRows (rows P hk hnext) :=
  face P hk hnext I.leftFace hB.not_ge

theorem private_map (d : Cell I.right.scheme) :
    (privateFace P hk hnext).map d =
      LowOnlyPaddedStepDecode.original P hnext (I.rightFace.map d) := rfl

theorem donor_map (d : Cell I.left.scheme) :
    (donorFace P hk hnext).map d =
      LowOnlyPaddedStepDecode.original P hnext (I.leftFace.map d) := rfl

/-- Every lower pair transfers through these actual installed rows. -/
theorem lower_lifting (hprev : TargetGradeLifting.Through P.rows k) :
    TargetGradeLifting.Through (rows P hk hnext) k :=
  TargetGradeLifting.through_separated P.rows (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    (rows P hk hnext) (inherited_row P hk hnext) (Nat.lt_succ_self k) hprev

end
end VaughtConjecture.Knight.LowOnlyPaddedStepFaces

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepDonorLift
section _Consolidated_020

/-! # Higher active donor lifting from the lower invariant

Donor source repair and independent lower lifting restore the entire donor
prescription, including distinct lower values above the owner and literal top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepDonorLift
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces LowOnlyPaddedStepDonorRepair
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem active_donor_lift
    (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = (k + 1) ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : (k + 1) ≤ n := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.left.complete (effC n (k + 1))
    (CappedDonor.effC_mem (by omega) (by omega))
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      by simpa only [effC, min_eq_left hn] using hc₀⟩
  have hg : I.left.scheme.grade c.1 = (k + 1) := congrArg Prod.snd hc
  have hci : I.left.scheme.cell c.1 = effC n (k + 1) := by
    simpa only [effC, min_eq_left hn] using hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) (e d) =
      donorAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (B, k + 1) p' := by
    apply (full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.left.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : B.card = n := by
    rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (B, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (B, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, by omega, by change k ≤ B.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := TargetGradeLifting.restore (rows P hk hnext)
    (lower_lifting P hk hnext hprev) hCmem hAmem hB.subset hp' hu hM hpc.le
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hread x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.left.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((donorFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hmax x hg')
    hcap
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

end
end VaughtConjecture.Knight.LowOnlyPaddedStepDonorLift

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepPrivateLift
section _Consolidated_021

/-! # Higher active private lifting from the lower invariant

The installed repair is composed with independently proved lower lifting.
The generic induction input is discharged in the concrete grade-three endpoint.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepPrivateLift
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces LowOnlyPaddedStepPrivateRepair
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem active_private_lift
    (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = (k + 1) ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : (k + 1) ≤ n := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.right.complete (effC n (k + 1))
    (CappedDonor.effC_mem (by omega) (by omega))
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      by simpa only [effC, min_eq_left hn] using hc₀⟩
  have hg : I.right.scheme.grade c.1 = (k + 1) := congrArg Prod.snd hc
  have hci : I.right.scheme.cell c.1 = effC n (k + 1) := by
    simpa only [effC, min_eq_left hn] using hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) (e d) =
      privateAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (C, k + 1) p' := by
    apply (full_respects_iff I.right I.placeRight I.imageRight
      (privateFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.right.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : C.card = n := by
    rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (C, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (C, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, by omega, by change k ≤ C.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := TargetGradeLifting.restore (rows P hk hnext)
    (lower_lifting P hk hnext hprev) hCmem hAmem hC.subset hp' hu hM hpc.le
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hread x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.right.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((privateFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hmax x hg')
    hcap
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

end
end VaughtConjecture.Knight.LowOnlyPaddedStepPrivateLift

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepOriginalLifts
section _Consolidated_022

/-! # Both all-cap original-face successor lifts

Independent bottom supply, asymmetric active repairs, and inactive pasting
cover all caps. The lower target-grade invariant is the induction input.
The face-height condition is derived from plan membership in the pair ledger.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepOriginalLifts
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

variable (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
include hplan hprev

theorem private_inactive (hface : k ≤ n)
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.right.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) (e d) =
      privateAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (C, k + 1) p' := by
    apply (full_respects_iff I.right I.placeRight I.imageRight
      (privateFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.right.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : C.card = n := by
    rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (C, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (C, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, by omega, by change k ≤ C.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := SingleFaceTailRestoration.exists_inactive
    (rows P hk hnext) hC.subset
    (lower_lifting P hk hnext hprev hCmem hAmem ⟨hC.subset, le_rfl⟩ le_rfl)
    hp' hq hγ
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hag x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.right.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((privateFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hinactive x hg')
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

theorem private_lift (hface : k ≤ n)
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := LowOnlyPaddedStepSupply.private_bottom_supply P hk hnext hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.right.scheme.grade d.1 = k + 1 ∧ γ < p d
  · exact LowOnlyPaddedStepPrivateLift.active_private_lift P hk hnext hplan hprev hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact private_inactive P hk hnext hplan hprev hface hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

theorem donor_inactive (hface : k ≤ n)
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) (e d) =
      donorAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (B, k + 1) p' := by
    apply (full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.left.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : B.card = n := by
    rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (B, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (B, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, by omega, by change k ≤ B.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := SingleFaceTailRestoration.exists_inactive
    (rows P hk hnext) hB.subset
    (lower_lifting P hk hnext hprev hCmem hAmem ⟨hB.subset, le_rfl⟩ le_rfl)
    hp' hq hγ
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hag x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.left.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((donorFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hinactive x hg')
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

theorem donor_lift (hface : k ≤ n)
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := LowOnlyPaddedStepSupply.donor_bottom_supply P hk hnext hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.left.scheme.grade d.1 = k + 1 ∧ γ < p d
  · exact LowOnlyPaddedStepDonorLift.active_donor_lift P hk hnext hplan hprev hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact donor_inactive P hk hnext hplan hprev hface hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

end
end VaughtConjecture.Knight.LowOnlyPaddedStepOriginalLifts

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepLedger
section _Consolidated_023

/-! # Exhaustive all-cap successor lifting ledger

The actual two-face scope cover reduces proper prescriptions through an
inherited original face. It is not a simultaneous two-history assertion or a
mixed-prescription lift on an arbitrary larger plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepLedger
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

variable (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
  (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

theorem inherited_lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (rows P hk hnext) h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace P hk hnext).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace P hk hnext).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

include hplan hprev in
theorem private_clause (hface : k ≤ n) : CappedLift (rows P hk hnext)
    (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P hk hnext) (k + 1)
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) (e d) =
      privateAt P hnext d := by apply Subtype.ext; rfl
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedStepOriginalLifts.private_lift
    P hk hnext hplan hprev hface
    ((full_respects_iff I.right I.placeRight I.imageRight
      (privateFace P hk hnext) (k + 1) p).mp hp) hq hγ
    (fun d => by
      change min (q (privateAt P hnext d)) γ = min (p (e d)) γ
      simpa only [hid] using hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

include hplan hprev in
theorem donor_clause (hface : k ≤ n) : CappedLift (rows P hk hnext)
    (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P hk hnext) (k + 1)
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) (e d) =
      donorAt P hnext d := by apply Subtype.ext; rfl
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedStepOriginalLifts.donor_lift
    P hk hnext hplan hprev hface
    ((full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace P hk hnext) (k + 1) p).mp hp) hq hγ
    (fun d => by
      change min (q (donorAt P hnext d)) γ = min (p (e d)) γ
      simpa only [hid] using hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

include hplan hprev hcover in
theorem same_grade {S T : Finset ι}
    (hS : (S, k + 1) ∈ Plan.gradedPlan R) (hT : (T, k + 1) ∈ Plan.gradedPlan R)
    (hST : S ⊆ T) :
    CappedLift (rows P hk hnext)
      (show GradedLe (S, k + 1) (T, k + 1) from ⟨hST, le_rfl⟩) := by
  by_cases ht : T = A
  · subst T
    by_cases hs : S = A
    · subst S; exact lift_refl
    have hjpos := (Plan.mem_gradedPlan.mp hS).2.1
    rcases hcover S (Plan.mem_gradedPlan.mp hS).1 hs with hb | hc
    · have hBj : (B, k + 1) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hb)⟩
      have hcard : B.card = n := by
        rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
        simp only [Finset.card_univ, Fintype.card_fin]
      have hface : k ≤ n := by
        have ht := (Plan.mem_gradedPlan.mp hBj).2.2
        change k + 1 ≤ B.card at ht
        omega
      exact (inherited_lift P hk hnext hS hBj
        (show GradedLe (S, k + 1) (B, k + 1) from ⟨hb, le_rfl⟩)
        (Or.inl (Finset.Subset.refl _))).comp (donor_clause P hk hnext hplan hprev hface)
    · have hCj : (C, k + 1) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hc)⟩
      have hcard : C.card = n := by
        rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
        simp only [Finset.card_univ, Fintype.card_fin]
      have hface : k ≤ n := by
        have ht := (Plan.mem_gradedPlan.mp hCj).2.2
        change k + 1 ≤ C.card at ht
        omega
      exact (inherited_lift P hk hnext hS hCj
        (show GradedLe (S, k + 1) (C, k + 1) from ⟨hc, le_rfl⟩)
        (Or.inr (Finset.Subset.refl _))).comp (private_clause P hk hnext hplan hprev hface)
  · exact inherited_lift P hk hnext hS hT ⟨hST, le_rfl⟩
      (hcover T (Plan.mem_gradedPlan.mp hT).1 ht)

include hplan hprev hcover in
/-- Unrestricted all-cap lifting through the next installed grade. -/
theorem through_successor : TargetGradeLifting.Through (rows P hk hnext) (k + 1) := by
  apply TargetGradeLifting.successor (rows P hk hnext) (lower_lifting P hk hnext hprev)
  intro S T hS hT hST
  apply same_grade P hk hnext hplan hprev hcover _ _ hST
  · change (S, k + 1) ∈ Plan.gradedPlan P.carrier.plan at hS
    rwa [hplan] at hS
  · change (T, k + 1) ∈ Plan.gradedPlan P.carrier.plan at hT
    rwa [hplan] at hT

end
end VaughtConjecture.Knight.LowOnlyPaddedStepLedger

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLiftingInduction
section _Consolidated_024

/-! # Closed all-cap lifting induction on the installed padded tower

The actual grade-two base initializes the uniform successor ledger. Every
predecessor lifting input is discharged by induction on integration's unchanged
build. Completeness is restricted to installed heights; the ambient-height
output is bountiful and complete.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLiftingInduction
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

open LowOnlyPaddedIteration TargetGradeLifting AmalgamationPlan CoatomBoundaryExtension
include hcover

/-- Closed induction on integration's actual installed recursion. -/
theorem build_lifting (t : ℕ) (ht : t + 2 ≤ A.card) :
    Through (build I F hroot hA hB hC t ht).rows (t + 2) := by
  induction t with
  | zero => exact LowOnlyPaddedLiftingReady.through_two I F hroot hA hB hC hcover
  | succ t ih =>
    exact LowOnlyPaddedStepLedger.through_successor
      (build I F hroot hA hB hC t (by omega)) (by omega) (by omega)
      (build_plan I F hroot hA hB hC t (by omega)) (ih (by omega)) hcover

/-- All permitted original caps on all pairs whose targets are installed. -/
theorem lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.2 ≤ t + 2) :
    CappedLift (build I F hroot hA hB hC t ht).rows h := by
  apply build_lifting I F hroot hA hB hC hcover t ht _ _ h hv
  · rwa [build_plan]
  · rwa [build_plan]

theorem gradeCut_bountiful (t : ℕ) (ht : t + 2 ≤ A.card) :
    (GradeCutBoundary.rows (build I F hroot hA hB hC t ht).carrier (t + 2)
      (build I F hroot hA hB hC t ht).rows).IsBountiful :=
  TargetGradeLifting.gradeCut_bountiful _ (by omega)
    (build_lifting I F hroot hA hB hC hcover t ht)

/-- Grade four is the same proved successor, not a separately designed test. -/
theorem grade_four (ht : 4 ≤ A.card) :
    Through (gradeFour I F hroot hA hB hC ht).rows 4 :=
  build_lifting I F hroot hA hB hC hcover 2 ht

theorem grade_three (ht : 3 ≤ A.card) :
    Through (gradeThree I F hroot hA hB hC ht).rows 3 :=
  build_lifting I F hroot hA hB hC hcover 1 ht

/-- Completeness is asserted only at filled grades. Proper original owners
above this height are retained but no missing full owners are postulated. -/
theorem complete_through (t : ℕ) (ht : t + 2 ≤ A.card) {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ t + 2) :
    ∃ d, (build I F hroot hA hB hC t ht).carrier.cell d = J := by
  let L := build I F hroot hA hB hC t ht
  rcases J with ⟨T, j⟩
  by_cases he : T = A
  · subst T
    obtain ⟨a, _⟩ := F.exists_rank_anchor (by omega : 1 ≤ t + 2)
      (F.zero_admissible (t + 2))
    obtain ⟨c, hc, _⟩ := L.ceiling_at le_rfl (state F a)
      (state_admissible F a) (state_proper F a)
      (G := PairedSlotComparison.sourceGrid (t + 2) (Fintype.card (Field I.left I.right)))
      (H := CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
      (fun _ hz => PairedSlotComparison.sourceGrid_visible hz)
      (PairedSlotComparison.sourceGrid_visible
        (PairedSlotComparison.sourceGrid_endpoint le_rfl))
      (fun f => by rw [state_profile]; exact LowOnlyRecursiveCharts.anchor_bound F a f)
      j (Plan.mem_gradedPlan.mp hJ).2.1 hj
    exact ⟨c, hc⟩
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 he)
    refine ⟨L.baseMap (RelativeLadderLayer.old I.boundary (by omega) d), ?_⟩
    exact (L.base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd)

/-- At the ambient height every permitted graded pair is covered. -/
theorem full_bountiful :
    (build I F hroot hA hB hC (A.card - 2) (by omega)).rows.IsBountiful := by
  intro U V hU hV h _
  have hv : V.2 ≤ A.card - 2 + 2 := by
    have hV' := Plan.mem_gradedPlan.mp hV
    have hscope :=
      (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.isPlan.subset_of_mem hV'.1
    have hb := hV'.2.2.trans (Finset.card_le_card hscope)
    omega
  exact build_lifting I F hroot hA hB hC hcover (A.card - 2) (by omega) hU hV h hv

theorem full_complete :
    (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.IsComplete := by
  intro J hJ
  have hJ' := Plan.mem_gradedPlan.mp hJ
  have hscope :=
    (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.isPlan.subset_of_mem hJ'.1
  have hb := hJ'.2.2.trans (Finset.card_le_card hscope)
  apply complete_through I F hroot hA hB hC hcover (A.card - 2) (by omega) _ (by omega)
  rwa [build_plan] at hJ

omit hcover in
/-- The intended two-coface plan discharges coverage, rather than assuming
that every proper mixed scope is an original face. -/
theorem build_lifting_two_cofaces (s : AmalgamatedBoundaryPlan.Step A)
    (hR : R = s.plan) (hleft : B = A.erase s.a) (hright : C = A.erase s.b)
    (t : ℕ) (ht : t + 2 ≤ A.card) :
    Through (build I F hroot hA hB hC t ht).rows (t + 2) :=
  build_lifting I F hroot hA hB hC
    (LowOnlyPaddedPairLift.cover_two_cofaces s hR hleft hright) t ht

end
end VaughtConjecture.Knight.LowOnlyPaddedLiftingInduction

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.LowOnlyPaddedTwoReadback
section _Consolidated_025

/-! # Paired-separator readback on the unchanged grade-two seed

The grade-two installer has weighted-source rows with an empty weighted-node
type. Its actual leaf equations supply the same paired readback as the higher
recursive steps. The strict physical separator remains an explicit premise.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedTwoReadback
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode LowOnlyPaddedContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right 2)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def leafAt (a : F.Anchor 2) : (carrier I F hroot hA hB hC).below (A, 2) :=
  ⟨leaf I F hroot hA hB hC a, by rw [leaf_index]; exact GradedLe.refl _⟩

theorem source_leaf (a b : F.Anchor 2) :
    source I F hroot hA hB hC a (leafAt I F hroot hA hB hC b).1 =
      SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) 2) a.val b.val := by
  let J := input I F hroot hA hB hC
  change WeightedSourcePrefixLayer.master J.data J.weight
    (J.controller (a, none)) (J.controller (b, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  simp only [LadderWeightedSuccessor.Input.data, LadderWeightedSuccessor.Input.weight,
    LadderWeightedSuccessor.Input.member_controller, LadderWeightedSuccessor.Input.nodeWeight]
  exact min_eq_left (SourcePrefixRows.cut_le
    (fun z hz => CanonicalFieldLayer.grid_bound 2 (Field I.left I.right) hz) _ _)

theorem exists_top_chart {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    (htop : ∃ d, (carrier I F hroot hA hB hC).grade d.1 = 2 ∧ q d = ⊤) :
    ∃ a : F.Anchor 2, ∃ σ : ExtOrd → ExtOrd,
      Witness (gTop 2) σ ∧ ∀ d, σ (source I F hroot hA hB hC a d.1) = q d := by
  obtain ⟨a, σ, M, hσ, hM, hread⟩ := LowOnlyPaddedCharts.exists_chart I F hroot hA hB hC hq
  obtain ⟨d, hd, htop⟩ := htop
  have hMt : M = ⊤ := top_le_iff.mp (htop ▸ hM d hd)
  exact ⟨a, σ, hσ, fun d => (hread d).trans (by rw [hMt, min_top_right])⟩

theorem source_private (a : F.Anchor 2) (d : I.right.scheme.below (effC n 2)) :
    source I F hroot hA hB hC a (privateAt I F hroot hA hB hC d).1 = (state F a).v d.1 :=
  (original_readback I F hroot hA hB hC a (I.rightFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by decide) (by decide)
          (state_admissible F a)) d.1))

theorem source_donor (a : F.Anchor 2) (d : I.left.scheme.below (effC n 2)) :
    source I F hroot hA hB hC a (donorAt I F hroot hA hB hC d).1 = (state F a).u d.1 :=
  (original_readback I F hroot hA hB hC a (I.leftFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      ((field_read I (state F a) (I.leftFace.map d.1)).trans
        (I.paste_left (state F a).u (state F a).v d.1)))

variable (S : State I.left I.right) (hS : F.Admissible 2 S)
  (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2)
  (hlt : LowSeparator.cutoffCut 2 (LowSeparator.donorField F) S.profile < S.b)

def selectedAnchor : F.Anchor 2 := ⟨S.profile, hcan, S, hS, rfl⟩
def partnerAnchor : F.Anchor 2 :=
  ⟨(LowSeparator.partnerState F S).profile, LowSeparator.partnerState_mem F hcan,
    LowSeparator.partnerState F S, LowSeparator.partnerState_admissible F hS hlt (by decide), rfl⟩

theorem selected_separates :
    source I F hroot hA hB hC (selectedAnchor I F S hS hcan)
        (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt)).1 <
      source I F hroot hA hB hC (selectedAnchor I F S hS hcan)
        (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan)).1 := by
  rw [source_leaf, source_leaf, SourcePrefixRows.cut_refl
    (PairedSlotComparison.sourceGrid_endpoint le_rfl)
    (fun z hz => CanonicalFieldLayer.grid_bound 2 (Field I.left I.right) hz)]
  change SourcePrefixRows.cut (LowSeparator.grid 2) S.profile
    (LowSeparator.partnerState F S).profile < LowSeparator.ceiling 2
  rw [LowSeparator.partnerState_profile, LowSeparator.cut_partner 2
    (LowSeparator.donorField F) LowSeparator.cutoffField hcan hlt]
  exact LowSeparator.cutoffCut_lt_ceiling 2 (LowSeparator.donorField F) hcan

/-- Arbitrary lawful grade-two sections supply their own admitted serving
source and chart. No synchronization or selected-ambient assumption is used. -/
theorem donor_top_of_separator
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    (hc : q (privateAt I F hroot hA hB hC (F.gap.cC le_rfl)) = ⊤)
    (hr : q (privateAt I F hroot hA hB hC (F.gap.rC le_rfl)) = ⊤)
    (hsep : q (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt)) <
      q (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan)))
    (d : I.left.scheme.below (effC n 2)) (hd : F.p d.1 = ⊤) :
    q (donorAt I F hroot hA hB hC d) = ⊤ := by
  have hg : (carrier I F hroot hA hB hC).grade
      (privateAt I F hroot hA hB hC (F.gap.cC le_rfl)).1 = 2 :=
    (congrArg Prod.snd ((original_index I F hroot hA hB hC _).trans
      (I.rightFace.index _))).trans F.gap.c_grade
  obtain ⟨a, σ, hσ, hread⟩ := exists_top_chart I F hroot hA hB hC hq ⟨_, hg, hc⟩
  have hc' : σ ((state F a).v F.gap.c) = ⊤ := by
    have he := hread (privateAt I F hroot hA hB hC (F.gap.cC le_rfl))
    rw [source_private] at he
    exact he.trans hc
  have hr' : σ ((state F a).v F.gap.r.1) = ⊤ := by
    have he := hread (privateAt I F hroot hA hB hC (F.gap.rC le_rfl))
    rw [source_private] at he
    exact he.trans hr
  have hs' := hread (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan))
  have ht' := hread (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt))
  rw [source_leaf] at hs' ht'
  have hsep' : σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) 2)
      (state F a).profile (LowSeparator.partnerState F S).profile) <
      σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) 2)
        (state F a).profile S.profile) := by
    simpa only [state_profile, Family.fields, selectedAnchor, partnerAnchor] using
      ht'.trans_lt (hsep.trans_eq hs'.symm)
  have htop := LowSeparator.serving_readback F (state_admissible F a) hcan hlt
    hσ hsep' hc' hr' d.1 hd
  exact (hread (donorAt I F hroot hA hB hC d)).symm.trans
    ((congrArg σ (source_donor I F hroot hA hB hC a d)).trans htop)

end
end VaughtConjecture.Knight.LowOnlyPaddedTwoReadback

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.LowOnlyPaddedReadbackTransport
section _Consolidated_026

/-! # Native LOW readback retained through later installed layers

Actual occurrence maps and literal inherited rows transfer the three native
readback cases to arbitrary whole lawful sections of later carriers. These
are not identities between renderings at different construction grades.
The physical separator and the two private top receipts remain explicit.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedReadbackTransport
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedRestriction
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n)

section Rank
variable (F : LowOnly.Family I.left I.right 1)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  {k : ℕ} (P : Layer I F hroot hA hB hC k)

theorem rank_readback {S : State I.left I.right}
    (hlt : LowSeparator.donorMax (LowSeparator.donorField F) S.profile < S.b)
    {qs qt : F.Anchor 1}
    (hqs : RelativeLadderLayer.ranks (F.fields 1) qs = LadderScalarRendering.fieldRank S.profile)
    (hqt : RelativeLadderLayer.ranks (F.fields 1) qt = LadderScalarRendering.fieldRank
      (LowSeparatorRank.rankPartner (LowSeparator.donorField F) LowSeparator.cutoffField S.profile))
    {q : Cell P.carrier → ExtOrd} (hq : RespectsSemantics P.rows q)
    (hsep : q (P.baseMap (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qt).1) <
      q (P.baseMap (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qs).1))
    (hc : q (P.baseMap (RelativeLadderLayer.old I.boundary (by omega)
      (I.rightFace.map F.gap.c))) = ⊤)
    (hr : q (P.baseMap (RelativeLadderLayer.old I.boundary (by omega)
      (I.rightFace.map F.gap.r.1))) = ⊤)
    (d : I.left.scheme.below (effC n 1)) (hd : F.p d.1 = ⊤) :
    q (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.leftFace.map d.1))) = ⊤ :=
  LowOnlyPaddedRankReadback.donor_top_of_separator I F hroot (by omega) hB hC
    hlt hqs hqt (base_pullback I F hroot hA hB hC P hq) hsep hc hr d hd
end Rank

section Two
variable (F : LowOnly.Family I.left I.right 2)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (r : ℕ) (hheight : 0 + r + 2 ≤ A.card)

abbrev twoAt := belowEquiv I F hroot hA hB hC 0 hA (A, 2) le_rfl r hheight

open LowOnlyPaddedTwoReadback in
theorem two_readback (S : State I.left I.right) (hS : F.Admissible 2 S)
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2)
    (hlt : LowSeparator.cutoffCut 2 (LowSeparator.donorField F) S.profile < S.b)
    {q : Cell (build I F hroot hA hB hC (0 + r) hheight).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC (0 + r) hheight).rows q)
    (hc : q (twoAt I F hroot hA hB hC r hheight
      (LowOnlyPaddedDecode.privateAt I F hroot hA hB hC (F.gap.cC le_rfl))).1 = ⊤)
    (hr : q (twoAt I F hroot hA hB hC r hheight
      (LowOnlyPaddedDecode.privateAt I F hroot hA hB hC (F.gap.rC le_rfl))).1 = ⊤)
    (hsep : q (twoAt I F hroot hA hB hC r hheight
        (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt))).1 <
      q (twoAt I F hroot hA hB hC r hheight
        (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan))).1)
    (d : I.left.scheme.below (effC n 2)) (hd : F.p d.1 = ⊤) :
    q (twoAt I F hroot hA hB hC r hheight
      (LowOnlyPaddedDecode.donorAt I F hroot hA hB hC d)).1 = ⊤ :=
  donor_top_of_separator I F hroot hA hB hC S hS hcan hlt
    (whole_pullback I F hroot hA hB hC 0 hA (A, 2) le_rfl r hheight hq) hc hr hsep d hd
end Two

section Higher
variable (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2 + 1))
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (ht : (t + 1) + 2 ≤ A.card) (r : ℕ) (hheight : (t + 1) + r + 2 ≤ A.card)

abbrev higherAt :=
  belowEquiv I F hroot hA hB hC (t + 1) ht (A, t + 2 + 1) le_rfl r hheight

open LowOnlyPaddedStepReadback LowOnlyPaddedStepChart in
theorem higher_readback (S : State I.left I.right) (hS : F.Admissible (t + 2 + 1) S)
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory
      (Field I.left I.right) (t + 2 + 1))
    (hlt : LowSeparator.cutoffCut (t + 2 + 1) (LowSeparator.donorField F) S.profile < S.b)
    {q : Cell (build I F hroot hA hB hC ((t + 1) + r) hheight).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC ((t + 1) + r) hheight).rows q)
    (hc : q (higherAt I t F hroot hA hB hC ht r hheight
      (LowOnlyPaddedStepDecode.privateAt (build I F hroot hA hB hC t (by omega)) ht
        (F.gap.cC le_rfl))).1 = ⊤)
    (hr : q (higherAt I t F hroot hA hB hC ht r hheight
      (LowOnlyPaddedStepDecode.privateAt (build I F hroot hA hB hC t (by omega)) ht
        (F.gap.rC le_rfl))).1 = ⊤)
    (hsep : q (higherAt I t F hroot hA hB hC ht r hheight
        (leafAt (build I F hroot hA hB hC t (by omega)) ht
          (partnerAnchor S hS hcan hlt))).1 <
      q (higherAt I t F hroot hA hB hC ht r hheight
        (leafAt (build I F hroot hA hB hC t (by omega)) ht
          (selectedAnchor S hS hcan))).1)
    (d : Cell I.left.scheme) (hd : F.p d = ⊤) :
    q (higherAt I t F hroot hA hB hC ht r hheight
      (donorTopAt (build I F hroot hA hB hC t (by omega)) ht d hd)).1 = ⊤ :=
  donor_top_of_separator (build I F hroot hA hB hC t (by omega)) (by omega) ht
    S hS hcan hlt
    (whole_pullback I F hroot hA hB hC (t + 1) ht (A, t + 2 + 1) le_rfl r hheight hq)
    hc hr hsep d hd
end Higher

end
end VaughtConjecture.Knight.LowOnlyPaddedReadbackTransport

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.LowOnlyPaddedSelectedPair
section _Consolidated_027

/-! # Simultaneous paired separators in whole LOW displays

The displayed negative leaf is the rounded non-top donor maximum and the
positive leaf is top. Both readings use the same composed numerical native
chart. This is a whole lawful, supported display, not a model occurrence.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedSelectedPair
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedRenderChart LowOnlyPaddedSelectedChart
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section

section Scalar
variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N]

theorem map_donorMax {k : ℕ} {σ : ExtOrd → ExtOrd} (hσ : BoundedMap k σ)
    {a s : X → ExtOrd} (hf : ∀ f, σ (a f) = s f) :
    σ (LowSeparator.donorMax N a) = LowSeparator.donorMax N s := by
  apply le_antisymm
  · rcases LowSeparator.donorMax_cases N a with hz | ⟨d, hd, he⟩
    · rw [hz, hσ.bot]
      exact bot_le
    · rw [← he, hf]
      exact LowSeparator.le_donorMax N s hd
  · apply LowSeparator.donorMax_le
    intro d hd
    rw [← hf]
    exact hσ.mono (LowSeparator.le_donorMax N a hd)

theorem map_cutoffCut {k : ℕ} {σ : ExtOrd → ExtOrd} (hσ : BoundedMap k σ)
    {a s : X → ExtOrd} (hf : ∀ f, σ (a f) = s f) :
    σ (LowSeparator.cutoffCut k N a) = LowSeparator.cutoffCut k N s := by
  unfold LowSeparator.cutoffCut
  rw [hσ.comm _ k k le_rfl le_rfl, map_donorMax N hσ hf]
end Scalar

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def leafAt : (t : ℕ) → (ht : t + 2 ≤ A.card) → F.Anchor (t + 2) →
    (build I F hroot hA hB hC t ht).carrier.below (A, t + 2)
  | 0, _, a => ⟨LowOnlyPaddedSuccessor.leaf I F hroot hA hB hC a,
      (LowOnlyPaddedSuccessor.leaf_index I F hroot hA hB hC a).symm ▸ GradedLe.refl _⟩
  | t + 1, ht, a => LowOnlyPaddedStepChart.leafAt
      (build I F hroot hA hB hC t (by omega)) ht a

theorem source_leaf (t : ℕ) (ht : t + 2 ≤ A.card) (a b : F.Anchor (t + 2)) :
    nativeSource I F hroot hA hB hC t ht a (leafAt I F hroot hA hB hC t ht b).1 =
      cut (LowSeparator.grid (X := Field I.left I.right) (t + 2)) a.val b.val := by
  cases t with
  | zero => exact LowOnlyPaddedSuccessor.source_leaf I F hroot hA hB hC a b
  | succ t => exact LowOnlyPaddedStepRows.source_new _ _ _ a b

theorem source_self (t : ℕ) (ht : t + 2 ≤ A.card) (a : F.Anchor (t + 2)) :
    nativeSource I F hroot hA hB hC t ht a (leafAt I F hroot hA hB hC t ht a).1 =
      CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right) := by
  rw [source_leaf]
  exact cut_refl (sourceGrid_endpoint le_rfl)
    (fun z hz => CanonicalFieldLayer.grid_bound (t + 2) (Field I.left I.right) hz) a.val

variable {I F}

def partner (t : ℕ) (ht : K = t + 2) (a : F.Anchor K)
    (hlt : LowSeparator.cutoffCut K (LowSeparator.donorField F) (state F a).profile <
      (state F a).b) : F.Anchor K :=
  ⟨(LowSeparator.partnerState F (state F a)).profile,
    LowSeparator.partnerState_mem F (by rw [state_profile]; exact a.property.1),
    LowSeparator.partnerState F (state F a),
    LowSeparator.partnerState_admissible F (state_admissible F a) hlt (by omega), rfl⟩

variable {hroot hA hB hC}

/-- Native grades at least two have a simultaneous selected pair on the
whole carrier, with all original fields and stage support retained. -/
theorem exists_whole_pair (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (hfull : t + r + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + r + 2) S)
    (htop : ∃ f, S.profile f = ⊤)
    (hactive : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (t + r) hr d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + r + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∃ a : F.Anchor (t + 2), ∃ hlt :
          LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) (state F a).profile <
            (state F a).b,
        w (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr
          (leafAt I F hroot hA hB hC t ht a)).1 = ⊤ ∧
        w (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr
          (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))).1 =
            LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile := by
  obtain ⟨w, hw, ho, hsupp, a, σ, hσ, hf, hc, hd⟩ :=
    exists_whole_chart I F hroot hA hB hC t ht r hr hfull hS htop
  have hf' (f) : σ ((state F a).profile f) = S.profile f := by
    rw [state_profile]
    exact hf f
  have hcut := map_cutoffCut (LowSeparator.donorField F) hσ hf'
  have hb := hf' LowSeparator.cutoffField
  have hlt : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F)
      (state F a).profile < (state F a).b := by
    apply lt_of_not_ge
    intro h
    exact (not_le_of_gt hactive) ((hb.symm.trans_le (hσ.mono h)).trans_eq hcut)
  refine ⟨w, hw, ho, hsupp, a, hlt, ?_, ?_⟩
  · exact (hd (leafAt I F hroot hA hB hC t ht a)).trans
      ((congrArg σ (source_self I F hroot hA hB hC t ht a)).trans hc)
  · refine (hd (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))).trans ?_
    rw [source_leaf]
    change σ (cut (LowSeparator.grid (t + 2)) a.val
      (LowSeparator.partnerState F (state F a)).profile) = _
    rw [← show (state F a).profile = a.val from state_profile F a,
      LowSeparator.partnerState_profile,
      LowSeparator.cut_partner (t + 2) (LowSeparator.donorField F) LowSeparator.cutoffField
        (by rw [state_profile]; exact a.property.1) hlt]
    exact hcut

/-- The separate grade-one mechanism survives terminal collapse and every
later layer as well: use rank partners, not paired-slot source cuts. -/
theorem exists_whole_rank_pair (F : LowOnly.Family I.left I.right 1)
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (t : ℕ) (ht : t + 2 ≤ A.card) (hfull : t + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S)
    (htop : ∃ f, S.profile f = ⊤)
    (hactive : LowSeparator.donorMax (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC t ht).rows w ∧
      (∀ d, w (original I F hroot hA hB hC t ht d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∃ T : State I.left I.right, F.Admissible 1 T ∧
        LowSeparator.donorMax (LowSeparator.donorField F) T.profile < T.b ∧
        ∃ qs qt : F.Anchor 1,
          RelativeLadderLayer.ranks (F.fields 1) qs = LadderScalarRendering.fieldRank T.profile ∧
          RelativeLadderLayer.ranks (F.fields 1) qt = LadderScalarRendering.fieldRank
            (LowSeparatorRank.rankPartner (LowSeparator.donorField F)
              LowSeparator.cutoffField T.profile) ∧
          w ((build I F hroot hA hB hC t ht).baseMap
            (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qs).1) = ⊤ ∧
          w ((build I F hroot hA hB hC t ht).baseMap
            (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qt).1) =
              LowSeparator.donorMax (LowSeparator.donorField F) S.profile := by
  obtain ⟨w, hw, ho, hsupp, a, σ, hσ, hf, hc, hd⟩ :=
    exists_whole_chart I F hroot hA hB hC t ht 0 ht hfull hS htop
  let T := state F a
  have hT : F.Admissible 1 T :=
    LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) (state_admissible F a)
  have hf' (f) : σ (T.profile f) = S.profile f := by
    change σ ((state F a).profile f) = _
    rw [state_profile]
    exact hf f
  have hm := map_donorMax (LowSeparator.donorField F) hσ hf'
  have hlt : LowSeparator.donorMax (LowSeparator.donorField F) T.profile < T.b := by
    apply lt_of_not_ge
    intro h
    exact (not_le_of_gt hactive)
      (((hf' LowSeparator.cutoffField).symm.trans_le (hσ.mono h)).trans_eq hm)
  obtain ⟨qs, hqs, hbase⟩ := native_source_base I F hroot hA hB hC t ht a
  have hqs' : RelativeLadderLayer.ranks (F.fields 1) qs =
      LadderScalarRendering.fieldRank T.profile := by
    exact hqs.trans (congrArg LadderScalarRendering.fieldRank (state_profile F a).symm)
  obtain ⟨_, qt, _, hqt⟩ := LowOnlyPaddedRankReadback.exists_anchors F hT
  have hread (b : F.Anchor 1) :
      w ((build I F hroot hA hB hC t ht).baseMap
        (RelativeLadderLayer.leafOccurrence I.boundary (by omega) b).1) =
      σ (LadderScalarRendering.render (RelativeLadderLayer.ranks (F.fields 1)) qs T.profile
        (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
        (SupportLadderRows.leaf (Nat.succ_pos (Fintype.card (Field I.left I.right))) b)) := by
    let d : Cell (base I F hroot hA hB hC) :=
      (RelativeLadderLayer.leafOccurrence I.boundary (by omega) b).1
    have hdb : (base I F hroot hA hB hC).cell d = (A, 1) :=
      RelativeLadderLayer.added_index I.boundary (by omega) _
    have hd' : GradedLe ((build I F hroot hA hB hC t ht).carrier.cell
        ((build I F hroot hA hB hC t ht).baseMap d)) (A, t + 2) := by
      rw [(build I F hroot hA hB hC t ht).base_index, hdb]
      exact ⟨Finset.Subset.refl _, by omega⟩
    refine (hd ⟨_, hd'⟩).trans ((congrArg σ (hbase d)).trans ?_)
    apply congrArg σ
    change LadderScalarRendering.level (LadderScalarRendering.values a.val)
      (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
      (RelativeLadderLayer.rankIndex I.boundary (by omega) (field I) (F.fields 1) qs
        (RelativeLadderLayer.added I.boundary (by omega)
          (SupportLadderRows.leaf (Nat.succ_pos _) b))) = _
    rw [RelativeLadderLayer.rankIndex_added]
    exact congrArg (fun s => LadderScalarRendering.render
      (RelativeLadderLayer.ranks (F.fields 1)) qs s
      (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right))
      (SupportLadderRows.leaf (Nat.succ_pos _) b)) (state_profile F a).symm
  refine ⟨w, hw, ho, hsupp, T, hT, hlt, qs, qt, hqs', hqt, ?_, ?_⟩
  · exact (hread qs).trans ((congrArg σ (LowSeparatorRank.render_tip_self
      (RelativeLadderLayer.ranks (F.fields 1)) (Nat.succ_pos _) T.profile
      (Nat.lt_succ_self _) qs _)).trans hc)
  · exact (hread qt).trans ((congrArg σ (LowSeparatorRank.render_tip_partner
      (LowSeparator.donorField F) LowSeparator.cutoffField
      (RelativeLadderLayer.ranks (F.fields 1)) (Nat.succ_pos _) hlt
      (Nat.le_succ _) hqs' hqt _)).trans hm)

end
end VaughtConjecture.Knight.LowOnlyPaddedSelectedPair

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.LowOnlyPaddedPairReadback
section _Consolidated_028

/-! # Arbitrary-section readback for the constructed whole paired display

All native grades at least two use the same actual occurrence interface.
Serving charts and admission follow from lawfulness; the two private top
receipts and strict leaf comparison remain the only readback inputs.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedPairReadback
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedRenderChart LowOnlyPaddedSelectedChart
open LowOnlyPaddedSelectedPair
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def originalAt (t : ℕ) (ht : t + 2 ≤ A.card) (d : I.boundary.below (A, t + 2)) :
    (build I F hroot hA hB hC t ht).carrier.below (A, t + 2) :=
  ⟨original I F hroot hA hB hC t ht d.1, by rw [original_index]; exact d.2⟩

def privateIncl {j : ℕ} (d : I.right.scheme.below (effC n j)) : I.boundary.below (A, j) :=
  ⟨I.rightFace.map d.1, I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.rightFace.index d.1)).le.trans (d.2.2.trans (min_le_left _ _))⟩

def donorIncl {j : ℕ} (d : I.left.scheme.below (effC n j)) : I.boundary.below (A, j) :=
  ⟨I.leftFace.map d.1, I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _),
    (congrArg Prod.snd (I.leftFace.index d.1)).le.trans (d.2.2.trans (min_le_left _ _))⟩

variable {F}

theorem native_top_chart (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card)
    {q : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) q)
    (htop : ∃ d, (build I F hroot hA hB hC t ht).carrier.grade d.1 = t + 2 ∧ q d = ⊤) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      Witness (gTop (t + 2)) σ ∧
      ∀ d, σ (nativeSource I F hroot hA hB hC t ht a d.1) = q d := by
  cases t with
  | zero => exact LowOnlyPaddedTwoReadback.exists_top_chart I F hroot hA hB hC hq htop
  | succ t => exact LowOnlyPaddedStepChart.exists_top_chart _ _ _ hq htop

theorem native_readback (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (a : F.Anchor (t + 2))
    (hlt : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) (state F a).profile <
      (state F a).b)
    {q : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) q)
    (hc : q (originalAt I F hroot hA hB hC t ht (privateIncl I (F.gap.cC le_rfl))) = ⊤)
    (hr : q (originalAt I F hroot hA hB hC t ht (privateIncl I (F.gap.rC le_rfl))) = ⊤)
    (hsep : q (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt)) <
      q (leafAt I F hroot hA hB hC t ht a))
    (d : I.left.scheme.below (effC n (t + 2))) (hd : F.p d.1 = ⊤) :
    q (originalAt I F hroot hA hB hC t ht (donorIncl I d)) = ⊤ := by
  have hg : (build I F hroot hA hB hC t ht).carrier.grade
      (originalAt I F hroot hA hB hC t ht (privateIncl I (F.gap.cC le_rfl))).1 = t + 2 :=
    (congrArg Prod.snd ((original_index I F hroot hA hB hC t ht _).trans
      (I.rightFace.index _))).trans F.gap.c_grade
  obtain ⟨b, σ, hσ, hread⟩ := native_top_chart I hA hB hC t F hroot ht hq ⟨_, hg, hc⟩
  have hv (e : I.right.scheme.below (effC n (t + 2))) :
      σ ((state F b).v e.1) = q (originalAt I F hroot hA hB hC t ht (privateIncl I e)) := by
    have he := hread (originalAt I F hroot hA hB hC t ht (privateIncl I e))
    have hs := (native_source_original I F hroot hA hB hC t ht b (I.rightFace.map e.1)).trans
      ((congrFun (state_profile F b).symm _).trans
        (field_private I F hroot
          (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega)
            (state_admissible F b)) e.1))
    exact (congrArg σ hs).symm.trans he
  have hs := hread (leafAt I F hroot hA hB hC t ht a)
  have hp := hread (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))
  rw [source_leaf] at hs hp
  have hcmp : σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (t + 2))
      (state F b).profile (LowSeparator.partnerState F (state F a)).profile) <
      σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (t + 2))
        (state F b).profile (state F a).profile) := by
    simpa only [state_profile, Family.fields, partner] using hp.trans_lt (hsep.trans_eq hs.symm)
  have htop := LowSeparator.serving_readback F (state_admissible F b)
    (by rw [state_profile]; exact a.property.1) hlt hσ hcmp
    ((hv (F.gap.cC le_rfl)).trans hc) ((hv (F.gap.rC le_rfl)).trans hr) d.1 hd
  have he := hread (originalAt I F hroot hA hB hC t ht (donorIncl I d))
  have hs := (native_source_original I F hroot hA hB hC t ht b (I.leftFace.map d.1)).trans
    ((congrFun (state_profile F b).symm _).trans (field_donor I (state F b) d.1))
  exact he.symm.trans ((congrArg σ hs).trans htop)

theorem whole_readback (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (r : ℕ) (hheight : t + r + 2 ≤ A.card)
    (a : F.Anchor (t + 2))
    (hlt : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) (state F a).profile <
      (state F a).b)
    {q : Cell (build I F hroot hA hB hC (t + r) hheight).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC (t + r) hheight).rows q)
    (hc : q (original I F hroot hA hB hC (t + r) hheight (I.rightFace.map F.gap.c)) = ⊤)
    (hr : q (original I F hroot hA hB hC (t + r) hheight (I.rightFace.map F.gap.r.1)) = ⊤)
    (hsep : q (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight
        (leafAt I F hroot hA hB hC t ht (partner t rfl a hlt))).1 <
      q (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight
        (leafAt I F hroot hA hB hC t ht a)).1)
    (d : Cell I.left.scheme) (hd : F.p d = ⊤) :
    q (original I F hroot hA hB hC (t + r) hheight (I.leftFace.map d)) = ⊤ := by
  have hm (e : I.boundary.below (A, t + 2)) :
      q (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight
        (originalAt I F hroot hA hB hC t ht e)).1 =
      q (original I F hroot hA hB hC (t + r) hheight e.1) :=
    congrArg q (belowEquiv_original I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight e)
  let d' : I.left.scheme.below (effC n (t + 2)) :=
    ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩
  exact (hm (donorIncl I d')).symm.trans
    (native_readback I hA hB hC t F hroot ht a hlt
      (whole_pullback I F hroot hA hB hC t ht (A, t + 2) le_rfl r hheight hq)
      ((hm (privateIncl I (F.gap.cC le_rfl))).trans hc)
      ((hm (privateIncl I (F.gap.rC le_rfl))).trans hr) hsep d' hd)

end
end VaughtConjecture.Knight.LowOnlyPaddedPairReadback

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.LowOnlyPaddedFiniteCertificate
section _Consolidated_029

/-! # Finite exact-readback certificates on the unchanged LOW carrier

A constructed whole display supplies the strict separator. Agreement at any
cap above its negative reading retains that separator, and the actual private
top receipts force all donor tops. Non-top donor values are pinned by the same
cap. This finite theorem does not assert a model occurrence of the display.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedFiniteCertificate
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedSelectedPair
noncomputable section

/-- A proper negative reading and a top positive reading remain strictly
ordered after receiving below a larger cutoff. -/
theorem separator_of_cap {D : Type*} {w q : D → ExtOrd} {lo hi : D} {a δ : ExtOrd}
    (hwlo : w lo = a) (hwhi : w hi = ⊤) (hδ : a < δ)
    (hcap : ∀ d, min (q d) δ = min (w d) δ) : q lo < q hi := by
  have hlo : q lo = a := (AmbientGradeCharts.eq_of_cap_below (hcap lo)
    (hwlo.trans_lt hδ)).trans hwlo
  have hhi : δ ≤ q hi := by
    have he := hcap hi
    rw [hwhi, min_top_left] at he
    exact min_eq_right_iff.mp he
  exact hlo.trans_lt (hδ.trans_le hhi)

/-- Proper donor values are recovered by ordinary cap cancellation. -/
theorem exact_of_cap_and_top {D X : Type*} {w q : D → ExtOrd} {p : X → ExtOrd}
    (f : X → D) {δ : ExtOrd} (hw : ∀ d, w (f d) = p d)
    (hcap : ∀ d, min (q d) δ = min (w d) δ)
    (hproper : ∀ d, p d ≠ ⊤ → p d < δ)
    (htop : ∀ d, p d = ⊤ → q (f d) = ⊤) : ∀ d, q (f d) = p d := by
  intro d
  by_cases hd : p d = ⊤
  · exact (htop d hd).trans hd.symm
  · exact (AmbientGradeCharts.eq_of_cap_below (hcap (f d))
      ((hw d).trans_lt (hproper d hd))).trans (hw d)

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- The paired mechanism gives a supported whole display and an arbitrary-
section exact readback certificate, at every native grade at least two. -/
theorem paired_certificate (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2))
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (ht : t + 2 ≤ A.card) (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (hfull : t + r + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + r + 2) S)
    (hdonor : S.u = F.p) (htop : S.v F.gap.c = ⊤)
    (hactive : LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (t + r) hr d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + r + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
        RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows q →
        q (original I F hroot hA hB hC (t + r) hr (I.rightFace.map F.gap.c)) = ⊤ →
        q (original I F hroot hA hB hC (t + r) hr (I.rightFace.map F.gap.r.1)) = ⊤ →
        ∀ δ, LowSeparator.cutoffCut (t + 2) (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q (original I F hroot hA hB hC (t + r) hr (I.leftFace.map d)) = F.p d := by
  obtain ⟨w, hw, ho, hsupp, a, hlt, hpos, hneg⟩ :=
    exists_whole_pair (I := I) (hA := hA) (hB := hB) (hC := hC) t F hroot ht r hr hfull
      hS ⟨Sum.inr (Sum.inl F.gap.c), htop⟩ hactive
  refine ⟨w, hw, ho, hsupp, ?_⟩
  intro q hq hc hr' δ hδ hcap
  have hsep := separator_of_cap hneg hpos hδ hcap
  refine exact_of_cap_and_top (fun d => original I F hroot hA hB hC (t + r) hr
    (I.leftFace.map d)) (p := F.p) (δ := δ) ?_ hcap ?_ ?_
  · intro d
    exact (ho (I.leftFace.map d)).trans ((field_donor I S d).trans (congrFun hdonor d))
  · intro d hd
    have hm := LowSeparator.le_donorMax (LowSeparator.donorField F) S.profile
      (d := Sum.inl d) hd
    change S.u d ≤ _ at hm
    rw [hdonor] at hm
    exact (hm.trans (LowSeparator.donorMax_le_cutoffCut (t + 2)
      (LowSeparator.donorField F) S.profile)).trans_lt hδ
  · exact LowOnlyPaddedPairReadback.whole_readback I hA hB hC t F hroot ht r hr
      a hlt hq hc hr' hsep

/-- Grade one has the same finite certificate, with the distinct rank-tip
separator and the unrounded donor maximum. -/
theorem rank_certificate (F : LowOnly.Family I.left I.right 1)
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    (t : ℕ) (ht : t + 2 ≤ A.card) (hfull : t + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S)
    (hdonor : S.u = F.p) (htop : S.v F.gap.c = ⊤)
    (hactive : LowSeparator.donorMax (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC t ht).rows w ∧
      (∀ d, w (original I F hroot hA hB hC t ht d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd,
        RespectsSemantics (build I F hroot hA hB hC t ht).rows q →
        q (original I F hroot hA hB hC t ht (I.rightFace.map F.gap.c)) = ⊤ →
        q (original I F hroot hA hB hC t ht (I.rightFace.map F.gap.r.1)) = ⊤ →
        ∀ δ, LowSeparator.donorMax (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q (original I F hroot hA hB hC t ht (I.leftFace.map d)) = F.p d := by
  obtain ⟨w, hw, ho, hsupp, T, _, hlt, qs, qt, hqs, hqt, hpos, hneg⟩ :=
    exists_whole_rank_pair (I := I) (hA := hA) (hB := hB) (hC := hC) F hroot t ht hfull
      hS ⟨Sum.inr (Sum.inl F.gap.c), htop⟩ hactive
  refine ⟨w, hw, ho, hsupp, ?_⟩
  intro q hq hc hr δ hδ hcap
  have hsep := separator_of_cap hneg hpos hδ hcap
  refine exact_of_cap_and_top (fun d => original I F hroot hA hB hC t ht
    (I.leftFace.map d)) (p := F.p) (δ := δ) ?_ hcap ?_ ?_
  · intro d
    exact (ho (I.leftFace.map d)).trans ((field_donor I S d).trans (congrFun hdonor d))
  · intro d hd
    have hm := LowSeparator.le_donorMax (LowSeparator.donorField F) S.profile
      (d := Sum.inl d) hd
    change S.u d ≤ _ at hm
    rw [hdonor] at hm
    exact hm.trans_lt hδ
  · intro d hd
    let d' : I.left.scheme.below (effC n 1) :=
      ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩
    exact LowOnlyPaddedReadbackTransport.rank_readback I F hroot hA hB hC
      (build I F hroot hA hB hC t ht) hlt hqs hqt hq hsep hc hr d' hd

include hC in
/-- The private original face supplies the native grade bound; it is not an
additional height assumption about the constructed carrier. -/
theorem family_height {K : ℕ} (F : LowOnly.Family I.left I.right K) : K ≤ A.card := by
  have hcard : C.card = n := by
    rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective,
      Finset.card_univ, Fintype.card_fin]
  exact F.gap.K_le.trans (hcard ▸ Finset.card_le_card hC.subset)

/-- Uniform finite certificate for every positive native grade, including
the separate grade-one base. Both branches use the unchanged full carrier. -/
theorem certificate {K : ℕ} (F : LowOnly.Family I.left I.right K)
    (hroot : ∀ i : Cell I.common.scheme,
      ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
        a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
    {S : State I.left I.right} (hS : F.Admissible A.card S)
    (hdonor : S.u = F.p) (htop : S.v F.gap.c = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (A.card - 2) (by omega) d) =
        S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported A.card ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
        RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows q →
        q (original I F hroot hA hB hC (A.card - 2) (by omega) (I.rightFace.map F.gap.c)) = ⊤ →
        q (original I F hroot hA hB hC (A.card - 2) (by omega) (I.rightFace.map F.gap.r.1)) = ⊤ →
        ∀ δ, LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q (original I F hroot hA hB hC (A.card - 2) (by omega)
            (I.leftFace.map d)) = F.p d := by
  have he : A.card - 2 + 2 = A.card := by omega
  by_cases hK : K = 1
  · subst K
    obtain ⟨w, hw, ho, hsupp, hr⟩ := rank_certificate I hA hB hC F hroot
      (A.card - 2) (by omega) he (he.symm ▸ hS) hdonor htop
      ((LowSeparator.donorMax_le_cutoffCut 1
        (LowSeparator.donorField F) S.profile).trans_lt hactive)
    refine ⟨w, hw, ho, ?_, ?_⟩
    · simpa only [he] using hsupp
    · intro q hq hc hrc δ hδ hcap
      exact hr q hq hc hrc δ
        ((LowSeparator.donorMax_le_cutoffCut 1
          (LowSeparator.donorField F) S.profile).trans_lt hδ) hcap
  · have hpos := F.gap.K_pos
    obtain ⟨t, rfl⟩ : ∃ t, K = t + 2 := ⟨K - 2, by omega⟩
    have hheight := family_height I hC F
    have hr : t + (A.card - (t + 2)) = A.card - 2 := by omega
    have hh : t + (A.card - (t + 2)) + 2 = A.card := by omega
    have hres := paired_certificate I hA hB hC t F hroot hheight
      (A.card - (t + 2)) (by omega) hh (hh.symm ▸ hS) hdonor htop hactive
    generalize_proofs hheight' at hres
    generalize hu : t + (A.card - (t + 2)) = u at hheight' hres
    have hueq : u = A.card - 2 := hu.symm.trans hr
    clear hu
    subst u
    simpa only [he] using hres

end
end VaughtConjecture.Knight.LowOnlyPaddedFiniteCertificate

end

end _Consolidated_029

-- Source: VaughtConjecture.Knight.OrderedFaceRestriction
section _Consolidated_030

/-! # Literal ordered restrictions of the inherited boundary

An occurrence-exact semantic face with a strictly increasing occurrence map
and the correct plan restricts literally to its input cell scheme. The
restricted occurrence map is the installed map, even when the input is not
an initial segment. Rows are recovered on every original lower-domain argument.

Both faces of `WholeDonorBoundary` satisfy these hypotheses. No legality of
the incomplete boundary, or of a future mixed completion, is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrderedFaceRestriction

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap)

variable {m n : ℕ} {B : Finset (Fin n)}
variable (D : SemScheme m) (K : CellScheme (ι := Fin n) Finset.univ)
  (sem : Semantics K) (f : Fin m ↪ Fin n) (hB : Finset.univ.image f = B)
  (F : ExactSemanticFace (PointImageSemantics.rows D.scheme f hB D.rows) sem)
  (hmono : StrictMono F.map)
  (hplan : Plan.restrictPlan K.plan B = D.scheme.plan.image (Finset.image f))

include hB hplan in
theorem visible : Finset.univ.image f ∈ K.plan := by
  have hh : B ∈ Plan.restrictPlan K.plan B := by
    rw [hplan, ← hB]
    exact Finset.mem_image.mpr ⟨_, D.scheme.isPlan.domain_mem, rfl⟩
  exact hB ▸ (Finset.mem_inter.mp hh).1

theorem scope_map (c : Cell D.scheme) : K.scope (F.map c) ⊆ Finset.univ.image f := by
  change (K.cell (F.map c)).1 ⊆ _
  rw [F.index c]
  exact Finset.image_subset_image (Finset.subset_univ _)

include F hmono in
theorem card_face :
    (K.restrictFace f (visible D K f hB hplan)).card = D.scheme.card :=
  CellScheme.restrictFace.card_restrictFace_of_emb K f (visible D K f hB hplan)
    hmono (scope_map D K sem f hB F)
    (fun d hd => F.exhaustive d (hB ▸ hd))

theorem toCell_eq (c : Cell D.scheme) :
    toCell K f (visible D K f hB hplan)
      (Fin.cast (card_face D K sem f hB F hmono hplan).symm c) = F.map c :=
  CellScheme.restrictFace.toCell_cast_eq_of_emb K f (visible D K f hB hplan)
    hmono (scope_map D K sem f hB F) (card_face D K sem f hB F hmono hplan) c

include F hmono in
/-- Literal cell-scheme equality, not just an equivalence of lawful sections. -/
theorem scheme_eq : K.restrictFace f (visible D K f hB hplan) = D.scheme := by
  refine CellScheme.ext_of_components ?_ (card_face D K sem f hB F hmono hplan) ?_
  · apply Finset.image_injective (Finset.image_injective f.injective)
    rw [image_restrictFace_plan, hB, hplan]
  · intro c
    rw [CellScheme.restrictFace.cell_eq, toCell_eq D K sem f hB F hmono hplan]
    apply Prod.ext
    · apply Finset.image_injective f.injective
      rw [CellScheme.image_pullCell_fst K f (scope_map D K sem f hB F c)]
      exact congrArg Prod.fst (F.index c)
    · change K.grade (F.map c) = D.scheme.grade c
      exact congrArg Prod.snd (F.index c)

private theorem E_congr {c c' : Cell K} (h : c = c') (x : K.below (K.cell c)) :
    sem.E c x = sem.E c' ⟨x.1, h ▸ x.2⟩ := by
  subst h
  rfl

/-- Every restricted row argument is exactly the corresponding original argument. -/
theorem row_eq (c : Cell D.scheme) (d : D.scheme.below (D.scheme.cell c)) :
    (sem.restrictFace f (visible D K f hB hplan)).E
      (Fin.cast (card_face D K sem f hB F hmono hplan).symm c)
      ⟨Fin.cast (card_face D K sem f hB F hmono hplan).symm d.1, by
        rw [CellScheme.cell_cast_of_eq (scheme_eq D K sem f hB F hmono hplan) d.1,
          CellScheme.cell_cast_of_eq (scheme_eq D K sem f hB F hmono hplan) c]
        exact d.2⟩ = D.rows.E c d := by
  refine (E_congr K sem (toCell_eq D K sem f hB F hmono hplan c) _).trans ?_
  have hr := F.row c (PointImageSemantics.belowEquiv D.scheme f hB c d)
  refine (congrArg (sem.E (F.map c)) (Subtype.ext ?_)).trans hr
  exact toCell_eq D K sem f hB F hmono hplan d.1

end VaughtConjecture.Knight.OrderedFaceRestriction

namespace VaughtConjecture.Knight.WholeDonorBoundary.Input

open AmalgamationPlan

variable {n m nL nR : ℕ} {B C : Finset (Fin n)}
  {R : Finset (Finset (Fin n))} (I : Input Finset.univ B C R m nL nR)

theorem left_visible : Finset.univ.image I.placeLeft ∈ I.boundary.plan :=
  OrderedFaceRestriction.visible I.left I.boundary I.placeLeft I.imageLeft I.planLeft

theorem right_visible : Finset.univ.image I.placeRight ∈ I.boundary.plan :=
  OrderedFaceRestriction.visible I.right I.boundary I.placeRight I.imageRight I.planRight

theorem restrict_left : I.boundary.restrictFace I.placeLeft I.left_visible = I.left.scheme :=
  OrderedFaceRestriction.scheme_eq I.left I.boundary I.rows I.placeLeft I.imageLeft
    I.leftFace I.left_order I.planLeft

theorem restrict_right : I.boundary.restrictFace I.placeRight I.right_visible = I.right.scheme :=
  OrderedFaceRestriction.scheme_eq I.right I.boundary I.rows I.placeRight I.imageRight
    I.rightFace I.right_order I.planRight

end VaughtConjecture.Knight.WholeDonorBoundary.Input

end

end _Consolidated_030

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLegal
section _Consolidated_031

/-! # The legal full-height padded LOW scheme

Integration's unchanged coding, ordered faces and whole displays compose with
the closed all-cap induction. Both inputs are literal semantic restrictions,
with their actual occurrence order and every row retained. Scope coverage is
derived for the intended two-coface plan, not asserted for extra mixed scopes.

This packages finite legality and admitted selected sections. It does not
assert stage bounds, separator realization or an exact receiving theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLegal
open Transform Value ExtOrd AmalgamationPlan LowOnly
open LowOnlyPaddedIteration LowOnlyPaddedInstallation
noncomputable section

/-- An ordered exact face of a legal output is the literal semantic restriction. -/
theorem restrict_eq_of_face {a b : ℕ} (D : SemScheme a) (E : SemScheme b)
    (f : Fin a ↪ Fin b) {T : Finset (Fin b)} (hf : Finset.univ.image f = T)
    (G : ExactSemanticFace (PointImageSemantics.rows D.scheme f hf D.rows) E.rows)
    (hm : StrictMono G.map)
    (hp : Plan.restrictPlan E.scheme.plan T = D.scheme.plan.image (Finset.image f)) :
    E.restrictFace f (OrderedFaceRestriction.visible D E.scheme f hf hp) = D := by
  have he := OrderedFaceRestriction.scheme_eq D E.scheme E.rows f hf G hm hp
  refine SemScheme.ext_of_components (congrArg CellScheme.plan he)
    (congrArg CellScheme.card he) (CellScheme.cell_cast_of_eq he) ?_
  exact OrderedFaceRestriction.row_eq D E.scheme E.rows f hf G hm hp

variable {l m n K : ℕ} {B C : Finset (Fin l)}
  {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m n n)
  (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hcover : ∀ S ∈ R, S ≠ Finset.univ → S ⊆ B ∨ S ⊆ C)

/-- The actual completed carrier, with no supplied output lifting premise. -/
def semScheme : SemScheme l where
  scheme := (build I F hroot hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)).carrier
  rows := (build I F hroot hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)).rows
  rows_coded := build_coded I F hroot hA hB hC _ _
  consistent := build_consistent I F hroot hA hB hC _ _
  bountiful := LowOnlyPaddedLiftingInduction.full_bountiful I F hroot hA hB hC hcover
  complete := LowOnlyPaddedLiftingInduction.full_complete I F hroot hA hB hC hcover

local notation "E" => semScheme I F hroot hA hB hC hcover

theorem plan : (E).scheme.plan = R := build_plan I F hroot hA hB hC _ _

def donor : ExactSemanticFace I.leftRows (E).rows :=
  donorFace I F hroot hA hB hC _ _

def privateFace : ExactSemanticFace I.rightRows (E).rows :=
  LowOnlyPaddedInstallation.privateFace I F hroot hA hB hC _ _

theorem donor_plan : Plan.restrictPlan (E).scheme.plan B =
    I.left.scheme.plan.image (Finset.image I.placeLeft) := by
  rw [plan]; exact I.planLeft

theorem private_plan : Plan.restrictPlan (E).scheme.plan C =
    I.right.scheme.plan.image (Finset.image I.placeRight) := by
  rw [plan]; exact I.planRight

theorem donor_visible : Finset.univ.image I.placeLeft ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.left (E).scheme I.placeLeft I.imageLeft
    (donor_plan I F hroot hA hB hC hcover)

theorem private_visible : Finset.univ.image I.placeRight ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.right (E).scheme I.placeRight I.imageRight
    (private_plan I F hroot hA hB hC hcover)

/-- Literal equality includes row data, not just a lower-domain equivalence. -/
theorem restrict_donor :
    (E).restrictFace I.placeLeft (donor_visible I F hroot hA hB hC hcover) = I.left :=
  restrict_eq_of_face I.left (E) I.placeLeft I.imageLeft
    (donor I F hroot hA hB hC hcover) (donor_order I F hroot hA hB hC _ _)
    (donor_plan I F hroot hA hB hC hcover)

theorem restrict_private :
    (E).restrictFace I.placeRight (private_visible I F hroot hA hB hC hcover) = I.right :=
  restrict_eq_of_face I.right (E) I.placeRight I.imageRight
    (privateFace I F hroot hA hB hC hcover) (private_order I F hroot hA hB hC _ _)
    (private_plan I F hroot hA hB hC hcover)

/-- The restriction's canonical enumeration is the installed donor map. -/
theorem donor_occurrence (d : Cell I.left.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeLeft
      (donor_visible I F hroot hA hB hC hcover)
      (Fin.cast (congrArg (fun D : SemScheme n => D.scheme.card)
        (restrict_donor I F hroot hA hB hC hcover)).symm d) =
      (donor I F hroot hA hB hC hcover).map d :=
  OrderedFaceRestriction.toCell_eq I.left (E).scheme (E).rows I.placeLeft I.imageLeft
    (donor I F hroot hA hB hC hcover) (donor_order I F hroot hA hB hC _ _)
    (donor_plan I F hroot hA hB hC hcover) d

theorem private_occurrence (d : Cell I.right.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeRight
      (private_visible I F hroot hA hB hC hcover)
      (Fin.cast (congrArg (fun D : SemScheme n => D.scheme.card)
        (restrict_private I F hroot hA hB hC hcover)).symm d) =
      (privateFace I F hroot hA hB hC hcover).map d :=
  OrderedFaceRestriction.toCell_eq I.right (E).scheme (E).rows I.placeRight I.imageRight
    (privateFace I F hroot hA hB hC hcover) (private_order I F hroot hA hB hC _ _)
    (private_plan I F hroot hA hB hC hcover) d

/-- Admitted native states, including literal top, have actual lawful displays
on the packaged legal scheme. This is not a stage-bound statement. -/
theorem exists_display {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S) :
    ∃ w : Cell (E).scheme → ExtOrd, RespectsSemantics (E).rows w ∧
      (∀ d, w ((donor I F hroot hA hB hC hcover).map d) = S.u d) ∧
      ∀ d, w ((privateFace I F hroot hA hB hC hcover).map d) = S.v d :=
  LowOnlyPaddedEndpoints.exists_whole_faces I F hroot hA hB hC hS

/-- Coverage is derived from the actual two-coface plan. Extra mixed scopes
cannot be inserted under this specialization without a new lifting argument. -/
def twoCofaces (s : AmalgamatedBoundaryPlan.Step (Finset.univ : Finset (Fin l)))
    (hR : R = s.plan) (hleft : B = Finset.univ.erase s.a)
    (hright : C = Finset.univ.erase s.b) : SemScheme l :=
  semScheme I F hroot hA hB hC
    (LowOnlyPaddedPairLift.cover_two_cofaces s hR hleft hright)

end
end VaughtConjecture.Knight.LowOnlyPaddedLegal

end

end _Consolidated_031

-- Source: VaughtConjecture.Knight.GrowthReplicatedLegal
section _Consolidated_032

/-! # The legal full-height replicated growth scheme

Coding, consistency and completeness of the installed rows compose with the
constructed all-grade bountifulness theorem. Both original inputs are literal
ordered semantic restrictions, including their rows and occurrence maps.
The generic ordered-face equality lemma is reused from `LowOnlyPaddedLegal`;
no LOW carrier or lifting theorem is used to supply growth bountifulness.

Stage-bounded selected displays and model receiving remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedLegal
open Transform Value ExtOrd AmalgamationPlan Growth
noncomputable section
variable {l m n J : ℕ} {B C : Finset (Fin l)}
  {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hsmall : n + 1 < X.req.N)

/-- The actual full-height replicated carrier, with no assumed output lift. -/
def semScheme : SemScheme l where
  scheme := GrowthHigherMixed.carrier I X T hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
  rows := GrowthHigherMixed.rows I X T hA hB hC
    ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
  rows_coded := GrowthReplicatedRows.build_coded I X T hA hB hC _ _
  consistent := GrowthReplicatedRows.build_consistent I X T hA hB hC _ _
  bountiful := GrowthReplicatedBountiful.bountiful I X T hA hB hC hsmall
  complete := GrowthReplicatedRows.complete

local notation "E" => semScheme I X T hA hB hC hsmall

theorem plan : (E).scheme.plan = R :=
  GrowthPaddedIteration.build_plan I X T hA hB hC _ _

def donor : ExactSemanticFace I.leftRows (E).rows :=
  GrowthReplicatedRows.donorFace I X T hA hB hC _ _

def privateFace : ExactSemanticFace I.rightRows (E).rows :=
  GrowthReplicatedRows.privateFace I X T hA hB hC _ _

theorem donor_plan : Plan.restrictPlan (E).scheme.plan B =
    I.left.scheme.plan.image (Finset.image I.placeLeft) := by
  rw [plan]; exact I.planLeft

theorem private_plan : Plan.restrictPlan (E).scheme.plan C =
    I.right.scheme.plan.image (Finset.image I.placeRight) := by
  rw [plan]; exact I.planRight

theorem donor_visible : Finset.univ.image I.placeLeft ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.left (E).scheme I.placeLeft I.imageLeft
    (donor_plan I X T hA hB hC hsmall)

theorem private_visible : Finset.univ.image I.placeRight ∈ (E).scheme.plan :=
  OrderedFaceRestriction.visible I.right (E).scheme I.placeRight I.imageRight
    (private_plan I X T hA hB hC hsmall)

/-- Literal donor equality, including its semantic rows and occurrence order. -/
theorem restrict_donor :
    (E).restrictFace I.placeLeft (donor_visible I X T hA hB hC hsmall) = I.left :=
  LowOnlyPaddedLegal.restrict_eq_of_face I.left (E) I.placeLeft I.imageLeft
    (donor I X T hA hB hC hsmall) (GrowthReplicatedRows.donor_order I X T hA hB hC _ _)
    (donor_plan I X T hA hB hC hsmall)

/-- Literal private equality; no merely semantic-equivalence substitute. -/
theorem restrict_private :
    (E).restrictFace I.placeRight (private_visible I X T hA hB hC hsmall) = I.right :=
  LowOnlyPaddedLegal.restrict_eq_of_face I.right (E) I.placeRight I.imageRight
    (privateFace I X T hA hB hC hsmall) (GrowthReplicatedRows.private_order I X T hA hB hC _ _)
    (private_plan I X T hA hB hC hsmall)

theorem donor_occurrence (d : Cell I.left.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeLeft
      (donor_visible I X T hA hB hC hsmall)
      (Fin.cast (congrArg (fun D : SemScheme (n + 1) => D.scheme.card)
        (restrict_donor I X T hA hB hC hsmall)).symm d) =
      (donor I X T hA hB hC hsmall).map d :=
  OrderedFaceRestriction.toCell_eq I.left (E).scheme (E).rows I.placeLeft I.imageLeft
    (donor I X T hA hB hC hsmall) (GrowthReplicatedRows.donor_order I X T hA hB hC _ _)
    (donor_plan I X T hA hB hC hsmall) d

theorem private_occurrence (d : Cell I.right.scheme) :
    CellScheme.restrictFace.toCell (E).scheme I.placeRight
      (private_visible I X T hA hB hC hsmall)
      (Fin.cast (congrArg (fun D : SemScheme J => D.scheme.card)
        (restrict_private I X T hA hB hC hsmall)).symm d) =
      (privateFace I X T hA hB hC hsmall).map d :=
  OrderedFaceRestriction.toCell_eq I.right (E).scheme (E).rows I.placeRight I.imageRight
    (privateFace I X T hA hB hC hsmall) (GrowthReplicatedRows.private_order I X T hA hB hC _ _)
    (private_plan I X T hA hB hC hsmall) d

end
end VaughtConjecture.Knight.GrowthReplicatedLegal

end

end _Consolidated_032

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLegalCertificate
section _Consolidated_033

/-! # Stage-bounded exact-readback data on the legal LOW scheme

The constructed legal carrier, literal ordered faces, bounded whole display,
and arbitrary-section certificate are composed here. A subsequent model
application must still produce the received tuple and its finite-cut receipts.
No realization of a selected display is inferred from bottom patterns alone.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLegalCertificate
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedIteration LowOnlyPaddedInstallation LowOnlyPaddedEndpoints
noncomputable section
variable {l m n K : ℕ} {B C : Finset (Fin l)} {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m n n)
  (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hcover : ∀ S ∈ R, S ≠ Finset.univ → S ⊆ B ∨ S ⊆ C)

local notation "E" => LowOnlyPaddedLegal.semScheme I F hroot hA hB hC hcover
local notation "donor" => LowOnlyPaddedLegal.donor I F hroot hA hB hC hcover
local notation "priv" => LowOnlyPaddedLegal.privateFace I F hroot hA hB hC hcover

/-- A raw supported display and exact readback certificate, before imposing a stage bound. -/
theorem exists_supported_certificate {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (E).scheme → ExtOrd,
      RespectsSemantics (E).rows w ∧
      (∀ d, w ((donor).map d) = F.p d) ∧
      (∀ d, w ((priv).map d) = S.v d) ∧
      (∀ d, OrbitPrefixSupport.Supported (Finset.univ : Finset (Fin l)).card
        ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (E).scheme → ExtOrd,
        RespectsSemantics (E).rows q →
        (∀ d, q ((priv).map d) = S.v d) →
        ∀ δ, LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q ((donor).map d) = F.p d := by
  obtain ⟨w, hw, ho, hsupp, hread⟩ :=
    LowOnlyPaddedFiniteCertificate.certificate I hA hB hC F hroot hS hdonor hc hactive
  have hdmap (d : Cell I.left.scheme) : (donor).map d =
      original I F hroot hA hB hC ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
        (I.leftFace.map d) :=
    face_map I F hroot hA hB hC I.leftFace hB.not_ge _ _ d
  have hcmap (d : Cell I.right.scheme) : (priv).map d =
      original I F hroot hA hB hC ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
        (I.rightFace.map d) :=
    face_map I F hroot hA hB hC I.rightFace hC.not_ge _ _ d
  refine ⟨w, hw, ?_, ?_, hsupp, ?_⟩
  · intro d
    exact (congrArg w (hdmap d)).trans ((ho (I.leftFace.map d)).trans
      ((field_donor I S d).trans (congrFun hdonor d)))
  · intro d
    exact (congrArg w (hcmap d)).trans ((ho (I.rightFace.map d)).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d))
  · intro q hq hp δ hδ hcap d
    exact (congrArg q (hdmap d)).trans (hread q hq
      (((congrArg q (hcmap F.gap.c)).symm.trans (hp F.gap.c)).trans hc)
      (((congrArg q (hcmap F.gap.r.1)).symm.trans (hp F.gap.r.1)).trans hr) δ hδ hcap d)

/-- Exact finite readback on the same legal scheme as the stage-bounded
display. All data on both ordered faces are literal. -/
theorem exists_bounded_certificate {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b)
    {α : Ordinal.{0}} (hα : limitPart α = α)
    (hbound : ∀ f, S.profile f ≠ ⊤ → S.profile f < ofOrd α) :
    ∃ w : Cell (E).scheme → ExtOrd,
      RespectsSemantics (E).rows w ∧
      (∀ d, w ((donor).map d) = F.p d) ∧
      (∀ d, w ((priv).map d) = S.v d) ∧
      (∀ d, w d ≠ ⊤ → w d < ofOrd α) ∧
      ∀ q : Cell (E).scheme → ExtOrd,
        RespectsSemantics (E).rows q →
        (∀ d, q ((priv).map d) = S.v d) →
        ∀ δ, LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q ((donor).map d) = F.p d := by
  obtain ⟨w, hw, hd, hp, hsupp, hread⟩ :=
    exists_supported_certificate I F hroot hA hB hC hcover hS hdonor hc hr hactive
  exact ⟨w, hw, hd, hp, fun d hd =>
    CappedDonor.Ref.supported_top_lt_limit hα hbound (hsupp d) hd, hread⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedLegalCertificate

end

end _Consolidated_033

-- Source: VaughtConjecture.Knight.LowOnlyPaddedReceivingCore
section _Consolidated_034

/-! # Cap-native exact receiving from the constructed LOW certificate

Finite-cover receiving installs an approximation to the lawful whole display
over an actual private tuple. The private labels stay literal by consistency;
the two physical separator readings then force the donor labels exactly.

The family, its ordered two-face attachment, and an active state with a cutoff
below the stage are explicit inputs. The finished display is truncated once;
its auxiliary labels need no stage bounds. The historical bounded-state API
is retained as a wrapper. No exact-receiving or physical-probe hypothesis is used.
The target supplies only exact consistency and finite-cut receiving, not realization covering.
Finite geometric coverage of the attachment remains explicit. The first-loss acquisition and
its rootwise attachment are separate adapters.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedModelReceiving
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor LowOnly
open CellScheme.restrictFace
noncomputable section
universe w
variable {l m n K : ℕ} {B C : Finset (Fin l)} {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m n n)
  (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hcover : ∀ S ∈ R, S ≠ Finset.univ → S ⊆ B ∨ S ⊆ C)

local notation "E" => LowOnlyPaddedLegal.semScheme I F hroot hA hB hC hcover
local notation "donor" => LowOnlyPaddedLegal.donor I F hroot hA hB hC hcover
local notation "priv" => LowOnlyPaddedLegal.privateFace I F hroot hA hB hC hcover

include hroot hA hB hC hcover in
/-- Receive from a raw certificate by truncating the finished lawful display.
Only the cutoff is bounded by the stage; the actual private face remains literal.
The separator certificate, not cap cancellation alone, recovers donor tops. -/
theorem receive_raw_of_receiving {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b)
    (hb : S.b < ofOrd α.1)
    (u : Fin n ↪ M) (pC : StageType α.1 n) (hu : W.eval u = some pC)
    (hCs : pC.scheme = I.right)
    (hCv : ∀ d, pC.label d = S.v (SemScheme.castCell hCs d)) :
    ∃ (v : Fin l ↪ M) (pD : StageType α.1 n),
      I.placeRight.trans v = u ∧ W.eval (I.placeLeft.trans v) = some pD ∧
      I.commonLeft.trans (I.placeLeft.trans v) = I.commonRight.trans u ∧
      ∃ h : pD.scheme = I.left,
        ∀ d, pD.label d = F.p (SemScheme.castCell h d) := by
  obtain ⟨w, hw, -, hwp, -, hread⟩ :=
    LowOnlyPaddedLegalCertificate.exists_supported_certificate I F hroot hA hB hC hcover
      hS hdonor hc hr hactive
  let Q : StageType α.1 l := ofRespects α.2 E w hw
  have hvC := LowOnlyPaddedLegal.private_visible I F hroot hA hB hC hcover
  have hsC := LowOnlyPaddedLegal.restrict_private I F hroot hA hB hC hcover
  have hoccC (d : Cell I.right.scheme) :
      toCell (E).scheme I.placeRight hvC (SemScheme.castCell hsC.symm d) = (priv).map d :=
    LowOnlyPaddedLegal.private_occurrence I F hroot hA hB hC hcover d
  have hp : typeMap I.placeRight Q = some pC := by
    apply (typeMap_eq_some_iff_labels I.placeRight Q pC hvC (hsC.trans hCs.symm)).mpr
    change ∀ i : Cell ((E).restrictFace I.placeRight hvC).scheme,
      truncExt α.1 (w (toCell (E).scheme I.placeRight hvC i)) =
        pC.label (SemScheme.castCell (hsC.trans hCs.symm) i)
    intro i
    have hi := hoccC (SemScheme.castCell hsC i)
    simp only [SemScheme.castCell_castCell_symm] at hi
    change truncExt α.1 (w (toCell (E).scheme I.placeRight hvC i)) = _
    rw [(congrArg w hi).trans ((hwp _).trans
      (hCv (SemScheme.castCell (hsC.trans hCs.symm) i)).symm)]
    exact truncExt_id_of_bound (pC.label_bound _)
  obtain ⟨v, Q', hv, hev, hq, hcap⟩ :=
    FiniteCoverReceiving.finiteCoverReceiving_of_receiving hcons hFC Q I.placeRight u pC hp hu S.b
      (lt_of_le_of_lt bot_le hactive) hb
  let q : Cell (E).scheme → ExtOrd := fun d => Q'.label (SemScheme.castCell hq.symm d)
  have hqLaw : RespectsSemantics (E).rows q := respects_castCell hq Q'.respects
  let T : StageType α.1 l := ⟨E, q, fun d => Q'.label_bound _, hqLaw⟩
  have hQT : Q' = T := StageType.eq_of_label hq (fun _ => rfl)
  rw [hQT] at hev
  have hprivate : typeMap I.placeRight T = some pC := by
    have h := hcons v T I.placeRight hev
    rw [hv, hu] at h
    exact h.symm
  have hretain : ∀ d, q ((priv).map d) = S.v d := by
    intro d
    have h := (typeMap_eq_some_iff_labels I.placeRight T pC hvC
      (hsC.trans hCs.symm)).mp hprivate (SemScheme.castCell hsC.symm d)
    rw [hoccC d, hCv] at h
    exact h
  have hcaps : ∀ d, min (q d) S.b = min (w d) S.b := by
    intro d
    have he := hcap (SemScheme.castCell hq.symm d)
    change min (q d) S.b = min (truncExt α.1 (w d)) S.b at he
    exact he.trans (FiniteCoverReceiving.min_truncExt_of_lt hb (w d))
  have hdon : ∀ d, q ((donor).map d) = F.p d := hread q hqLaw hretain S.b hactive hcaps
  have hvD := LowOnlyPaddedLegal.donor_visible I F hroot hA hB hC hcover
  have hsD := LowOnlyPaddedLegal.restrict_donor I F hroot hA hB hC hcover
  refine ⟨v, T.restrictFace I.placeLeft hvD, hv, ?_, ?_, hsD, ?_⟩
  · rw [hcons v T I.placeLeft hev]
    exact typeMap_eq_some I.placeLeft T hvD
  · rw [← Function.Embedding.trans_assoc, I.commute, Function.Embedding.trans_assoc, hv]
  · intro d
    have hocc := LowOnlyPaddedLegal.donor_occurrence I F hroot hA hB hC hcover
      (SemScheme.castCell hsD d)
    change q (toCell (E).scheme I.placeLeft hvD d) = _
    have hd := hdon (SemScheme.castCell hsD d)
    rw [← hocc] at hd
    exact hd

include hroot hA hB hC hcover in
/-- The actual donor tuple is on the exact input scheme and has every donor
label literally, including top. It shares the literal common root with the
given private tuple. -/
theorem receive_of_receiving {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b)
    (hb : S.b < ofOrd α.1)
    (hbound : ∀ f, S.profile f ≠ ⊤ → S.profile f < ofOrd α.1)
    (u : Fin n ↪ M) (pC : StageType α.1 n) (hu : W.eval u = some pC)
    (hCs : pC.scheme = I.right)
    (hCv : ∀ d, pC.label d = S.v (SemScheme.castCell hCs d)) :
    ∃ (v : Fin l ↪ M) (pD : StageType α.1 n),
      I.placeRight.trans v = u ∧ W.eval (I.placeLeft.trans v) = some pD ∧
      I.commonLeft.trans (I.placeLeft.trans v) = I.commonRight.trans u ∧
      ∃ h : pD.scheme = I.left,
        ∀ d, pD.label d = F.p (SemScheme.castCell h d) := by
  have _ := hbound -- Retained for compatibility; raw receiving does not need it.
  exact receive_raw_of_receiving I F hroot hA hB hC hcover hcons hFC
    hS hdonor hc hr hactive hb u pC hu hCs hCv

include hroot hA hB hC hcover in
/-- Exact receiving from the actual private tuple and a lawful donor sharing
its root. The active state and cutoff are constructed, not supplied. -/
theorem receive_of_shared_of_receiving {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) (u : Fin n ↪ M) (pC :
      StageType α.1 n)
    (hu : W.eval u = some pC) (hCs : pC.scheme = I.right)
    (hshared : F.root.Shared F.p (fun d => pC.label (SemScheme.castCell hCs.symm d)))
    (hc : pC.label (SemScheme.castCell hCs.symm F.gap.c) = ⊤)
    (hr : pC.label (SemScheme.castCell hCs.symm F.gap.r.1) = ⊤)
    (hpbound : ∀ d, F.p d ≠ ⊤ → F.p d < ofOrd α.1) :
    ∃ (v : Fin l ↪ M) (pD : StageType α.1 n),
      I.placeRight.trans v = u ∧ W.eval (I.placeLeft.trans v) = some pD ∧
      I.commonLeft.trans (I.placeLeft.trans v) = I.commonRight.trans u ∧
      ∃ h : pD.scheme = I.left,
        ∀ d, pD.label d = F.p (SemScheme.castCell h d) := by
  let v : Cell I.right.scheme → ExtOrd := fun d => pC.label (SemScheme.castCell hCs.symm d)
  have hv : RespectsSemantics I.right.rows v := respects_castCell hCs pC.respects
  obtain ⟨b, hb, hadm, hactive, _hbound⟩ := LowOnlyActualState.exists_active F v hv hshared
    hpbound (fun d hd => (pC.label_bound _).resolve_right hd)
  exact receive_raw_of_receiving I F hroot hA hB hC hcover hcons hFC
    (S := ⟨F.p, v, b⟩) (hadm _) rfl hc hr hactive hb u pC hu hCs (fun _ => rfl)

end
end VaughtConjecture.Knight.LowOnlyPaddedModelReceiving

end

end _Consolidated_034

-- Source: VaughtConjecture.Knight.LowOnlyCofaceAttachmentCore
section _Consolidated_035

/-! # Exact LOW receiving for two cofaces of a literal root

Construct the ordered boundary, two-coface plan, coverage, and common-root
occurrence receipt from the actual coface equations. The family uses the
literal common-root identification. No mixed scopes are added.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyCofaceAttachment
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor LowOnly
open CellScheme.restrictFace FirstLossLowFamily AmalgamationPlan
noncomputable section
universe w

/-- The scheme-equality cast in the generic face map is the canonical
restriction occurrence, with no re-enumeration. -/
theorem faceMap_eq {m n : ℕ} (D : SemScheme n) (Q : SemScheme m)
    (f : Fin m ↪ Fin n) (hv : Finset.univ.image f ∈ D.scheme.plan)
    (h : D.restrictFace f hv = Q) (d : Cell Q.scheme) :
    SemSchemeBoundaryInput.faceMap D Q f hv h d =
      toCell D.scheme f hv (SemScheme.castCell h.symm d) := by
  subst Q
  rfl

variable {α : LimitStage} {k K : ℕ} {p : StageType α.1 k}
  {P C : StageType α.1 (k + 1)} (hP : IsCoface p P) (hC : IsCoface p C)

def pair (k : ℕ) : CoatomPair k := CoatomPair.step Fin.castSuccEmb

def data : CoatomBoundaryPresentation.Data (pair k) where
  left := P.scheme
  right := C.scheme
  common := p.scheme
  visibleLeft := hP.extendsDomain.visible
  visibleRight := hC.extendsDomain.visible
  faceLeft := hP.extendsDomain.restrict
  faceRight := hC.extendsDomain.restrict

local notation "D" => data hP hC
local notation "s" => CoatomBoundaryPresentation.Data.step (data hP hC)

/-- The same ordered input in the general whole-boundary interface. -/
def input : WholeDonorBoundary.Input Finset.univ
    (Finset.univ.erase (s).a) (Finset.univ.erase (s).b) (s).plan k (k + 1) (k + 1) where
  isPlan := AmalgamatedBoundaryPlan.isPlan s
  left := P.scheme
  right := C.scheme
  common := p.scheme
  placeLeft := (pair k).f₁
  placeRight := (pair k).f₂
  imageLeft := (D).input.imageLeft
  imageRight := (D).input.imageRight
  commonLeft := Fin.castSuccEmb
  commonRight := Fin.castSuccEmb
  visibleLeft := hP.extendsDomain.visible
  visibleRight := hC.extendsDomain.visible
  faceLeft := hP.extendsDomain.restrict
  faceRight := hC.extendsDomain.restrict
  commute := (pair k).comm
  intersection := (D).input.intersection
  planLeft := (AmalgamatedBoundaryPlan.restrict_left s).trans (D).input.planLeft.symm
  planRight := (AmalgamatedBoundaryPlan.restrict_right s).trans (D).input.planRight.symm

local notation "I" => input hP hC

theorem root_receipt (F : LowOnly.Family P.scheme C.scheme K)
    (hF : F.root = commonRoot_of_cofaces hP hC) :
    ∀ i : Cell (I).common.scheme,
      ∃ a : (I).left.scheme.below (F.root.A, F.root.A.card),
        a.1 = (I).shared.f i ∧ (F.root.face a).1 = (I).shared.g i := by
  intro i
  have hrootcard : (rootFace k).card = k := by
    simp only [rootFace, Finset.card_image_of_injective _ Fin.castSuccEmb.injective,
      Finset.card_univ, Fintype.card_fin]
  have hleft := faceMap_eq P.scheme p.scheme Fin.castSuccEmb
    hP.extendsDomain.visible hP.extendsDomain.restrict i
  have hright := faceMap_eq C.scheme p.scheme Fin.castSuccEmb
    hC.extendsDomain.visible hC.extendsDomain.restrict i
  let a : P.scheme.scheme.below (rootFace k, (rootFace k).card) :=
    ⟨(I).shared.f i, by
      change GradedLe (P.scheme.scheme.cell
        (SemSchemeBoundaryInput.faceMap P.scheme p.scheme Fin.castSuccEmb
          hP.extendsDomain.visible hP.extendsDomain.restrict i)) _
      have hi := SemSchemeBoundaryInput.faceMap_index P.scheme p.scheme Fin.castSuccEmb
        hP.extendsDomain.visible hP.extendsDomain.restrict i
      have hg : GradedLe ((p.scheme.scheme.scope i).image Fin.castSuccEmb,
          p.scheme.scheme.grade i) (rootFace k, (rootFace k).card) :=
        ⟨Finset.image_subset_image (Finset.subset_univ _),
          (FiniteCoverReceiving.grade_le_points p.scheme i).trans_eq hrootcard.symm⟩
      exact hi.symm ▸ hg⟩
  have hi : FirstLossLowFamily.rootCell hP a = i := by
    have h := (toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible).injective
      ((toCell_rootCell hP a).trans hleft)
    exact congrArg (SemScheme.castCell hP.extendsDomain.restrict) h
  rw [hF]
  refine ⟨a, rfl, ?_⟩
  change (faceOf hP hC a).1 = (I).shared.g i
  rw [faceOf_val, hi]
  exact hright.symm

theorem left_proper : Finset.univ.erase (s).a ⊂ (Finset.univ : Finset (Fin (k + 2))) :=
  Finset.erase_ssubset (s).ha

theorem right_proper : Finset.univ.erase (s).b ⊂ (Finset.univ : Finset (Fin (k + 2))) :=
  Finset.erase_ssubset (s).hb

theorem coverage : ∀ T ∈ (s).plan, T ≠ Finset.univ →
    T ⊆ Finset.univ.erase (s).a ∨ T ⊆ Finset.univ.erase (s).b :=
  LowOnlyPaddedPairLift.cover_two_cofaces s rfl rfl rfl

/-- Reidentify the root with its literal coface map. The old family's actual
shared labels ensure that its strict gaps cover every actual private root
top, regardless of which occurrence identification it originally exported. -/
def rebase (F : LowOnly.Family P.scheme C.scheme K)
    (hB : F.root.B = rootFace k) (hp : F.p = P.label)
    (hshared : F.root.Shared F.p C.label) : LowOnly.Family P.scheme C.scheme K where
  root := commonRoot_of_cofaces hP hC
  gap := F.gap
  p := F.p
  p_lawful := F.p_lawful
  top_grade := F.top_grade
  root_sub := by
    change rootFace k ⊆ C.scheme.scheme.scope F.gap.c
    exact hB ▸ F.root_sub
  root_gap := by
    intro a ha
    have htop : C.label ((commonRoot_of_cofaces hP hC).face a).1 = ⊤ :=
      (shared_of_cofaces hP hC a).symm.trans ((congrFun hp a.1).symm.trans ha)
    let b : C.scheme.scheme.below (F.root.B, F.root.B.card) :=
      ⟨((commonRoot_of_cofaces hP hC).face a).1, by
        rw [hB]
        exact ((commonRoot_of_cofaces hP hC).face a).2⟩
    let a₀ := F.root.face.symm b
    have harg : (F.root.face a₀).1 = ((commonRoot_of_cofaces hP hC).face a).1 :=
      congrArg Subtype.val (F.root.face.apply_symm_apply b)
    have ht₀ : F.p a₀.1 = ⊤ :=
      (hshared a₀).trans ((congrArg C.label harg).trans htop)
    exact (F.root_gap a₀ ht₀).trans_eq
      (congrArg (C.scheme.rows.E F.gap.c) (Subtype.ext harg))

/-- A supplied LOW family over two cofaces yields an actual copy of the donor
over their common root. The cutoff, physical scheme, and readback are derived. -/
theorem receive_of_receiving {M : Type w} {W : KnightRealization α M} (hcons :
    W.IsExactParentConsistent)
    (hFC : FiniteCutReceiving W)
    (u : Fin (k + 1) ↪ M) (hu : W.eval u = some C)
    (F : LowOnly.Family P.scheme C.scheme K)
    (hF : F.root = commonRoot_of_cofaces hP hC) (hp : F.p = P.label)
    (hc : C.label F.gap.c = ⊤) (hr : C.label F.gap.r.1 = ⊤) :
    ∃ t : Fin (k + 1) ↪ M,
      W.eval t = some P ∧ Fin.castSuccEmb.trans t = Fin.castSuccEmb.trans u := by
  have hs : F.root.Shared F.p C.label := by
    rw [hF, hp]
    exact shared_of_cofaces hP hC
  obtain ⟨v, pD, -, heval, htuple, heq, hlabel⟩ :=
    LowOnlyPaddedModelReceiving.receive_of_shared_of_receiving (I) F (root_receipt hP hC F hF)
      (by simp) (left_proper hP hC) (right_proper hP hC) (coverage hP hC)
      hcons hFC u C hu rfl hs hc hr (fun d hd => by
        rw [hp] at hd ⊢
        exact (P.label_bound d).resolve_right hd)
  have htype : pD = P := by
    apply StageType.eq_of_label heq
    intro d
    exact ((hlabel (SemScheme.castCell heq.symm d)).trans (congrFun hp _)).trans
      (congrArg P.label (SemScheme.castCell_castCell_symm heq d))
  exact ⟨(I).placeLeft.trans v, htype ▸ heval, htuple⟩

include hP hC in
/-- The exported acquisition data suffice: only the private root scope and
actual shared labels are needed, not equality of the hidden face map. -/
theorem receive_of_shared_of_receiving {M : Type w} {W : KnightRealization α M} (hcons :
    W.IsExactParentConsistent)
    (hFC : FiniteCutReceiving W)
    (u : Fin (k + 1) ↪ M) (hu : W.eval u = some C)
    (F : LowOnly.Family P.scheme C.scheme K)
    (hB : F.root.B = rootFace k) (hp : F.p = P.label)
    (hshared : F.root.Shared F.p C.label)
    (hc : C.label F.gap.c = ⊤) (hr : C.label F.gap.r.1 = ⊤) :
    ∃ t : Fin (k + 1) ↪ M,
      W.eval t = some P ∧ Fin.castSuccEmb.trans t = Fin.castSuccEmb.trans u :=
  receive_of_receiving hP hC hcons hFC u hu (rebase hP hC F hB hp hshared) rfl hp hc hr

end
end VaughtConjecture.Knight.LowOnlyCofaceAttachment

end

end _Consolidated_035

-- Source: VaughtConjecture.Knight.LowOnlyResidualReceivingCore
section _Consolidated_036

/-! # Exact receiving in the finite-characteristic residual

V-C's first-loss acquisition supplies the actual private context and strict
source gaps. Reidentifying its common root with the literal coface map feeds
the constructed legal LOW receiver. Finite-cover receiving plus its selected
separator certificate returns the enlarged donor exactly; restriction then
returns the original donor over the original tuple with a genuinely fresh point.

No receiver interface, physical chart, selected display, or cutoff is assumed.
A positive constant top-grade tail, absence of a globally rigid core, and the
donor's top-grade bound remain explicit. The target supplies exact consistency and finite-cut
receiving; no realization covering or modelhood is needed. The growth branch is separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyResidualReceiving
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor LowOnly
noncomputable section
universe w

/-- In the residual finite-characteristic branch, every legal donor coface
whose tops have grade at most the characteristic occurs exactly over its root. -/
theorem receive_of_tail {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = K}) (hKpos : 0 <
      K)
    (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore W B)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q)
    (hqK : ∀ d, q.label d = ⊤ → q.scheme.scheme.grade d ≤ K) :
    ∃ (y : M) (hy : y ∉ Set.range t), W.eval (snoc t y hy) = some q := by
  obtain ⟨k, u, CT, e, pR, Q, hu, hut, hCT, hQ, hQe, F, hFp, -, hFB, hc, hr, hadm⟩ :=
    FirstLossLowFamily.exists_lowOnlyFamily_of_tail hcons hcoin hKpos hres t p hp q hq hqK
  have hshared : F.root.Shared F.p CT.label := by
    rw [hFp]
    exact (hadm 0 ⊥ (selfVis_bot _)).shared
  obtain ⟨v, hv, hroot⟩ := LowOnlyCofaceAttachment.receive_of_shared_of_receiving hQ hCT hcons hFC
    u hu
    F hFB hFp hshared hc hr
  let v₀ : Fin (n + 1) ↪ M := (FixedHeight.extendFace e).trans v
  have hval : W.eval v₀ = some q := (hcons v Q (FixedHeight.extendFace e) hv).trans hQe
  have hprefix : Fin.castSuccEmb.trans v₀ = t := by
    change Fin.castSuccEmb.trans ((FixedHeight.extendFace e).trans v) = t
    rw [← Function.Embedding.trans_assoc, FixedHeight.castSuccEmb_trans_extendFace,
      Function.Embedding.trans_assoc, hroot, ← Function.Embedding.trans_assoc, hut]
  have hy : v₀ (Fin.last n) ∉ Set.range t := by
    rintro ⟨i, hi⟩
    have he : v₀ i.castSucc = v₀ (Fin.last n) :=
      (congrArg (fun f : Fin n ↪ M => f i) hprefix).trans hi
    exact (Fin.castSucc_lt_last i).ne (v₀.injective he)
  have heq : snoc t (v₀ (Fin.last n)) hy = v₀ := by
    apply Function.Embedding.ext
    intro i
    induction i using Fin.lastCases with
    | last => exact snoc_apply_last _ _ _
    | cast j =>
      exact (snoc_apply_castSucc _ _ _ j).trans
        (congrArg (fun f : Fin n ↪ M => f j) hprefix).symm
  exact ⟨v₀ (Fin.last n), hy, heq.symm ▸ hval⟩

end
end VaughtConjecture.Knight.LowOnlyResidualReceiving

end

end _Consolidated_036

-- Source: VaughtConjecture.Knight.LowOnlyResidualCoverCore
section _Consolidated_037

/-! # Exact finite-cover receiving in the residual branch

Walk the donor's saturated visible-face chain using exact one-point receiving.
Unlike finite-cut receiving, every intermediate root stays exact, so the donor
needs no repair and the conclusion is literal equality of stage types.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyResidualReceiving
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {K : ℕ}
  (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = K}) (hKpos : 0 < K)
  (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore W B)

include hcons hFC hcoin hKpos hres

/-- Exact receiving along a specified finite number of one-point face steps. -/
theorem receive_cover_steps_of_tail (r : ℕ) :
    ∀ {n m : ℕ} (Q : S α.1 m),
      (∀ d, Q.label d = ⊤ → Q.scheme.scheme.grade d ≤ K) →
      ∀ (f : Fin n ↪ Fin m), n + r = m →
      ∀ (t : Fin n ↪ M) (p : S α.1 n), typeMap f Q = some p → W.eval t = some p →
        ∃ u : Fin m ↪ M, f.trans u = t ∧ W.eval u = some Q := by
  induction r with
  | zero =>
    intro n m Q _ f hcard t p hp ht
    subst hcard
    have hbij : Function.Bijective f := Finite.injective_iff_bijective.mp f.injective
    let e : Fin n ≃ Fin (n + 0) := Equiv.ofBijective f hbij
    let g : Fin (n + 0) ↪ Fin n := e.symm.toEmbedding
    have hfg : f.trans g = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.symm_apply_apply i
    have hgf : g.trans f = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.apply_symm_apply i
    refine ⟨g.trans t, ?_, ?_⟩
    · rw [← Function.Embedding.trans_assoc, hfg, Function.Embedding.refl_trans]
    · rw [hcons t p g ht]
      change typeMap g p = some Q
      rw [typeMap_trans g f Q p hp, hgf, typeMap_refl]
  | succ r ih =>
    intro n m Q hQK f hcard t p hp ht
    have hvis : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
      (typeMap_isSome_iff f Q).mp (by rw [hp]; rfl)
    have hcardF : (Finset.univ.image f).card = n := by
      rw [Finset.card_image_of_injective _ f.injective, Finset.card_univ, Fintype.card_fin]
    have hne : Finset.univ.image f ≠ (Finset.univ : Finset (Fin m)) := by
      intro heq
      rw [heq, Finset.card_univ, Fintype.card_fin] at hcardF
      omega
    obtain ⟨C, hC, hsub, hcardC⟩ :=
      Q.scheme.scheme.isPlan.exists_visible_card_succ_superface hvis hne
    obtain ⟨c, hcC, hcF⟩ := Finset.exists_of_ssubset hsub
    have hcf : c ∉ Set.range f := by
      rintro ⟨i, rfl⟩
      exact hcF (Finset.mem_image_of_mem f (Finset.mem_univ i))
    have himage : Finset.univ.image (snoc f c hcf) = C := by
      apply Finset.eq_of_subset_of_card_le
      · intro x hx
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
        induction i using Fin.lastCases with
        | last => rw [snoc_apply_last]; exact hcC
        | cast j => rw [snoc_apply_castSucc]; exact hsub.subset (Finset.mem_image_of_mem _
            (Finset.mem_univ j))
      · rw [hcardC, hcardF, Finset.card_image_of_injective _ (snoc f c hcf).injective,
          Finset.card_univ, Fintype.card_fin]
    let g : Fin (n + 1) ↪ Fin m := snoc f c hcf
    have hvg : Finset.univ.image g ∈ Q.scheme.scheme.plan := himage ▸ hC
    let p' : S α.1 (n + 1) := Q.restrictFace g hvg
    have hp' : typeMap g Q = some p' := typeMap_eq_some g Q hvg
    have hcof : IsCoface p p' := by
      change typeMap Fin.castSuccEmb p' = some p
      rw [typeMap_trans Fin.castSuccEmb g Q p' hp',
        show Fin.castSuccEmb.trans g = f from castSuccEmb_trans_snoc f c hcf]
      exact hp
    have hp'K : ∀ d, p'.label d = ⊤ → p'.scheme.scheme.grade d ≤ K := by
      intro d hd
      exact (congrArg Prod.snd
        (CellScheme.restrictFace.pushGraded_cell Q.scheme.scheme g hvg d)).trans_le (hQK _ hd)
    obtain ⟨y, hy, hq⟩ := receive_of_tail hcons hFC hcoin hKpos hres t p ht p' hcof hp'K
    obtain ⟨u, hgu, hu⟩ := ih Q hQK g (by omega) (snoc t y hy) p' hp' hq
    refine ⟨u, ?_, hu⟩
    have hf : f = Fin.castSuccEmb.trans g := (castSuccEmb_trans_snoc f c hcf).symm
    rw [hf, Function.Embedding.trans_assoc, hgu, castSuccEmb_trans_snoc]

/-- Every finite legal donor with top grades bounded by the characteristic is
received exactly over any literal realized face. -/
theorem receive_cover_of_tail {n m : ℕ} (Q : S α.1 m)
    (hQK : ∀ d, Q.label d = ⊤ → Q.scheme.scheme.grade d ≤ K)
    (f : Fin n ↪ Fin m) (t : Fin n ↪ M) (p : S α.1 n)
    (hp : typeMap f Q = some p) (ht : W.eval t = some p) :
    ∃ u : Fin m ↪ M, f.trans u = t ∧ W.eval u = some Q := by
  have hnm : n ≤ m := by
    have := Fintype.card_le_of_embedding f
    simpa only [Fintype.card_fin] using this
  exact receive_cover_steps_of_tail hcons hFC hcoin hKpos hres (m - n) Q hQK f (by omega) t p hp ht

end
end VaughtConjecture.Knight.LowOnlyResidualReceiving

end

end _Consolidated_037

-- Source: VaughtConjecture.Knight.OrdinaryFinalInstallation
section _Consolidated_038

/-! # Ordered ordinary receiving installation from the predecessor receipts

The final weighted layer is coded and completed by a mute apex. A stage-correct
physical selected display keeps both original types literally and its selected
marked gate top. Occurrence-exact ordered faces give literal `typeMap` equations,
not an isomorphism of restrictions.

The global scope predecessor is still an input. Its consistency, coding,
completeness-through-N ledger and selected-source contract are explicit; the
final-layer bountifulness theorem is consumed separately. No model receiving
or unconditional producer is asserted by this packaging.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryFinalInstallation
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref SharpWitnessComposition
open OrdinaryFinalCatalogue OrdinaryFinalReadback
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)
variable {D : CellScheme (ι := Fin (N + 1)) Finset.univ}
variable (F : FinalGateLayer.Input D N (Field P C) (OrdinaryFinalCatalogue.Member R))

abbrev card_eq : (Finset.univ : Finset (Fin (N + 1))).card = N + 1 := Finset.card_fin _
abbrev carrier := FinalGateApex.scheme F card_eq
abbrev original (d : Cell D) : Cell (carrier R F) := FinalGateApex.old F card_eq (F.old d)
abbrev marked (a : OrdinaryFinalCatalogue.Member R) : Cell (carrier R F) :=
  FinalGateApex.old F card_eq (F.added a true)

variable (hD : ∀ d : Cell D, D.grade d ≤ N)

/-- The concrete semantic package. The remaining final-layer pair theorem
is a visible input, not a renamed predecessor-completion assumption. -/
def semScheme (hcons : F.sem.IsConsistent) (hcode : F.sem.IsCoded)
    (hb : F.rows.IsBountiful)
    (hcomplete : ∀ J ∈ Plan.gradedPlan D.plan, J.2 ≤ N →
      J ≠ (Finset.univ, N) → ∃ d, D.cell d = J)
    (hfields : ∀ a f, F.fields a f = a.val f)
    (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d)) :
    SemScheme (N + 1) := by
  let seed := Classical.choose (exists_actual_member R)
  refine ⟨carrier R F, FinalGateApex.rows F hD card_eq, ?_,
    FinalGateApex.consistent F hD card_eq hcons, FinalGateApex.bountiful F hD card_eq hb,
    FinalGateApex.complete F card_eq seed hcomplete⟩
  apply FinalGateApex.coded F hD card_eq
  apply F.coded hcode (fun a f => hfields a f ▸ member_coded R a f) ?_ hsupport
  intro z hz
  exact CanonicalCodingSupport.grid N _ (hgrid ▸ hz)

/-- A lawful display on the complete inventory, without a stage-bound claim.
The bottom-pattern model clause consumes precisely this raw labelling. -/
theorem exists_installed_raw_display
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : ∀ z ∈ F.grid, Short N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (Finset.univ, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (req : Cell P.scheme ↪ Cell D) (priv : Cell C.scheme ↪ Cell D)
    (hreq : ∀ a d, F.lower a (req d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d)) :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (r : Cell (carrier R F) → ExtOrd),
      RespectsSemantics (FinalGateApex.rows F hD card_eq) r ∧
      (∀ d, r (original R F (req d)) = R.p d) ∧
      (∀ d, r (original R F (priv d)) = R.vact d) ∧
      r (marked R F a) = ⊤ ∧ r (FinalGateApex.apex F card_eq) = ⊥ := by
  obtain ⟨a, δ, -, hlaw, hp, hc, hg, -⟩ :=
    OrdinaryFinalDisplay.exists_actual_display R F hfields hgate hgrid hsupport howners
      req priv hreq hpriv
  let p := fun d : F.carrier.below (Finset.univ, N) => δ (F.source a d.1)
  refine ⟨a, FinalGateApex.display F card_eq p,
    FinalGateApex.display_lawful F hD card_eq hlaw, ?_, ?_, ?_,
    FinalGateApex.display_apex F card_eq p⟩
  · intro d
    exact (FinalGateApex.display_old F card_eq p (oldAt R F (req d) (hD _))).trans (hp d)
  · intro d
    exact (FinalGateApex.display_old F card_eq p (oldAt R F (priv d) (hD _))).trans (hc d)
  · exact (FinalGateApex.display_old F card_eq p (F.addedAt a true)).trans hg

/-- The selected physical display, now on the complete occurrence inventory
including the mute apex. Its original values and chosen gate remain literal. -/
theorem exists_installed_display (α : LimitStage)
    (hP : ∀ d, R.p d ≠ ⊤ → R.p d < ofOrd α.1)
    (hC : ∀ d, R.vact d ≠ ⊤ → R.vact d < ofOrd α.1)
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (hgrid : ∀ z ∈ F.grid, Short N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))
    (howners : ∀ a (c : D.below (Finset.univ, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (req : Cell P.scheme ↪ Cell D) (priv : Cell C.scheme ↪ Cell D)
    (hreq : ∀ a d, F.lower a (req d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d)) :
    ∃ (a : OrdinaryFinalCatalogue.Member R) (r : Cell (carrier R F) → ExtOrd),
      RespectsSemantics (FinalGateApex.rows F hD card_eq) r ∧
      (∀ d, r d < ofOrd α.1 ∨ r d = ⊤) ∧
      (∀ d, r (original R F (req d)) = R.p d) ∧
      (∀ d, r (original R F (priv d)) = R.vact d) ∧
      r (marked R F a) = ⊤ ∧ r (FinalGateApex.apex F card_eq) = ⊥ := by
  obtain ⟨a, δ, -, hlaw, hp, hc, hg, -, hbound⟩ :=
    OrdinaryFinalStage.exists_actual_display_at_stage R F α hP hC hfields hgate hgrid
      hsupport howners req priv hreq hpriv
  let p := fun d : F.carrier.below (Finset.univ, N) => δ (F.source a d.1)
  refine ⟨a, FinalGateApex.display F card_eq p,
    FinalGateApex.display_lawful F hD card_eq hlaw,
    FinalGateApex.display_bound F card_eq (fun d => hbound d.1), ?_, ?_, ?_,
    FinalGateApex.display_apex F card_eq p⟩
  · intro d
    exact (FinalGateApex.display_old F card_eq p (oldAt R F (req d) (hD _))).trans (hp d)
  · intro d
    exact (FinalGateApex.display_old F card_eq p (oldAt R F (priv d) (hD _))).trans (hc d)
  · exact (FinalGateApex.display_old F card_eq p (F.addedAt a true)).trans hg

/-- The original exact face survives both installations, in the same order. -/
def originalFace {m : ℕ} (T : SemScheme m) (f : Fin m ↪ Fin (N + 1))
    {B : Finset (Fin (N + 1))} (hB : Finset.univ.image f = B) (hne : B ≠ Finset.univ)
    (E : ExactSemanticFace (PointImageSemantics.rows T.scheme f hB T.rows) F.sem) :
    ExactSemanticFace (PointImageSemantics.rows T.scheme f hB T.rows)
      (FinalGateApex.rows F hD card_eq) :=
  FinalGateApex.properFace F hD card_eq
    (fun h => hne (Finset.Subset.antisymm (Finset.subset_univ _) h))
    (F.inheritedFace (Finset.subset_univ _) hne E)

theorem originalFace_order {m : ℕ} (T : SemScheme m) (f : Fin m ↪ Fin (N + 1))
    {B : Finset (Fin (N + 1))} (hB : Finset.univ.image f = B) (hne : B ≠ Finset.univ)
    (E : ExactSemanticFace (PointImageSemantics.rows T.scheme f hB T.rows) F.sem)
    (hE : StrictMono E.map) : StrictMono (originalFace R F hD T f hB hne E).map :=
  (FinalGateApex.old_order F card_eq).comp (F.old_strictMono.comp hE)

/-- Arbitrary lawful sections of the completed occurrence inventory retain
the capped readback theorem. The apex creates no additional chart hypothesis. -/
theorem capped_readback
    (hfields : ∀ a f, F.fields a f = a.val f) (hgate : F.gate = .gate)
    (req : Cell P.scheme ↪ Cell D) (priv : Cell C.scheme ↪ Cell D)
    (hreqGrade : ∀ d, D.grade (req d) = P.scheme.grade d)
    (hprivGrade : ∀ d, D.grade (priv d) = C.scheme.grade d)
    (hreq : ∀ a d, F.lower a (req d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (priv d) = a.val (.priv d))
    {q : Cell (carrier R F) → ExtOrd}
    (hq : RespectsSemantics (FinalGateApex.rows F hD card_eq) q)
    (hretain : ∀ d, q (original R F (priv d)) = R.vact d)
    (b : OrdinaryFinalCatalogue.Member R) (hpositive : q (marked R F b) ≠ ⊥)
    (d : Cell P.scheme) :
    min (q (original R F (req d))) (R.cut R.vactL) = min (R.p d) (R.cut R.vactL) :=
  OrdinaryFinalReadback.capped_readback R F req priv hreqGrade hprivGrade hfields hgate hreq hpriv
    (FinalGateApex.restrict_lawful F hD card_eq hq) hretain b hpositive d

section Packaging

variable (hcons : F.sem.IsConsistent) (hcode : F.sem.IsCoded) (hb : F.rows.IsBountiful)
variable (hcomplete : ∀ J ∈ Plan.gradedPlan D.plan, J.2 ≤ N →
  J ≠ (Finset.univ, N) → ∃ d, D.cell d = J)
variable (hfields : ∀ a f, F.fields a f = a.val f)
variable (hgrid : F.grid = PairedSlotComparison.sourceGrid N (Fintype.card (Field P C)))
variable (hsupport : ∀ a d, D.grade d ≤ N →
  OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d))

def stageType (α : Ordinal.{0}) (r : Cell (carrier R F) → ExtOrd)
    (hr : RespectsSemantics (FinalGateApex.rows F hD card_eq) r)
    (hbound : ∀ d, r d < ofOrd α ∨ r d = ⊤) : S α (N + 1) where
  scheme := semScheme R F hD hcons hcode hb hcomplete hfields hgrid hsupport
  label := r
  label_bound := hbound
  respects := hr

/-- The complete installed type restricts literally along an arbitrary
ordered original face, not just an initial-segment embedding. -/
theorem typeMap_original {α : Ordinal.{0}} {r : Cell (carrier R F) → ExtOrd}
    (hr : RespectsSemantics (FinalGateApex.rows F hD card_eq) r)
    (hbound : ∀ d, r d < ofOrd α ∨ r d = ⊤)
    {m : ℕ} (t : S α m) (f : Fin m ↪ Fin (N + 1))
    {B : Finset (Fin (N + 1))} (hB : Finset.univ.image f = B) (hne : B ≠ Finset.univ)
    (E : ExactSemanticFace (PointImageSemantics.rows t.scheme.scheme f hB t.scheme.rows) F.sem)
    (hE : StrictMono E.map)
    (hplan : Plan.restrictPlan D.plan B = t.scheme.scheme.plan.image (Finset.image f))
    (hlabel : ∀ d, r (original R F (E.map d)) = t.label d) :
    typeMap f (stageType R F hD hcons hcode hb hcomplete hfields hgrid hsupport α r hr hbound) =
      some t := by
  apply typeMap_of_pointImage_face _ t f hB
    (originalFace R F hD t.scheme f hB hne E)
    (originalFace_order R F hD t.scheme f hB hne E hE)
  · exact hplan
  · exact hlabel

/-- Conditional assembly of the complete selected type. Both ordered input
types are literal restrictions and a designated grade-N gate remains top.
The global predecessor and the final pair theorem have not been inferred. -/
theorem exists_selected_type (α : LimitStage)
    (hP : ∀ d, R.p d < ofOrd α.1 ∨ R.p d = ⊤)
    (hC : ∀ d, R.vact d < ofOrd α.1 ∨ R.vact d = ⊤)
    (hgate : F.gate = .gate)
    (howners : ∀ a (c : D.below (Finset.univ, N)),
      (∀ d : D.below (D.cell c.1), Short (D.grade c.1) (F.sem.E c.1 d)) ∨
      (∀ d : D.below (D.cell c.1), ∃ f : Field P C, F.lower a d.1 = a.val f))
    (fP : Fin (nP + 1) ↪ Fin (N + 1)) (fC : Fin N ↪ Fin (N + 1))
    {BP BC : Finset (Fin (N + 1))}
    (hBP : Finset.univ.image fP = BP) (hBC : Finset.univ.image fC = BC)
    (hneP : BP ≠ Finset.univ) (hneC : BC ≠ Finset.univ)
    (EP : ExactSemanticFace (PointImageSemantics.rows P.scheme fP hBP P.rows) F.sem)
    (EC : ExactSemanticFace (PointImageSemantics.rows C.scheme fC hBC C.rows) F.sem)
    (hEP : StrictMono EP.map) (hEC : StrictMono EC.map)
    (hplanP : Plan.restrictPlan D.plan BP = P.scheme.plan.image (Finset.image fP))
    (hplanC : Plan.restrictPlan D.plan BC = C.scheme.plan.image (Finset.image fC))
    (hreq : ∀ a d, F.lower a (EP.map d) = a.val (.req d))
    (hpriv : ∀ a d, F.lower a (EC.map d) = a.val (.priv d)) :
    ∃ t : S α.1 (N + 1),
      t.scheme = semScheme R F hD hcons hcode hb hcomplete hfields hgrid hsupport ∧
      typeMap fP t = some (⟨P, R.p, hP, R.p_respects⟩ : S α.1 (nP + 1)) ∧
      typeMap fC t = some (⟨C, R.vact, hC, R.vact_respects⟩ : S α.1 N) ∧
      ∃ g : Cell t.scheme.scheme, t.scheme.scheme.grade g = N ∧ t.label g = ⊤ := by
  have hshort : ∀ z ∈ F.grid, Short N z := by
    rw [hgrid]
    exact fun _ hz => CanonicalFieldLayer.grid_short N (Field P C) hz
  obtain ⟨a, r, hr, hbound, hPr, hCr, hgr, -⟩ := exists_installed_display R F hD α
    (fun d hd => (hP d).resolve_right hd) (fun d hd => (hC d).resolve_right hd)
    hfields hgate hshort hsupport howners EP.map EC.map hreq hpriv
  let t := stageType R F hD hcons hcode hb hcomplete hfields hgrid hsupport α.1 r hr hbound
  refine ⟨t, rfl, ?_, ?_, marked R F a, ?_, hgr⟩
  · exact typeMap_original R F hD hcons hcode hb hcomplete hfields hgrid hsupport hr hbound
      ⟨P, R.p, hP, R.p_respects⟩ fP hBP hneP EP hEP hplanP hPr
  · exact typeMap_original R F hD hcons hcode hb hcomplete hfields hgrid hsupport hr hbound
      ⟨C, R.vact, hC, R.vact_respects⟩ fC hBC hneC EC hEC hplanC hCr
  · change ((carrier R F).cell (marked R F a)).2 = N
    rw [marked, FinalGateApex.old_index, F.added_index]

end Packaging

end
end VaughtConjecture.Knight.OrdinaryFinalInstallation

end

end _Consolidated_038
