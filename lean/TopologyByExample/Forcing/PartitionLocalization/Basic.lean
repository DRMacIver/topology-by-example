/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Thin
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Fat trees

We use the numbers and the big sets of labels of the creature posets, but drop the condition that
almost all sets of labels contain right labels. A tree is *fat* if for each exponent `n`, the labels
at almost all levels contain a big set with the exponent `n`. The intersections of fusion sequences
of fat trees are fat, whatever the sequence is.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {s t v S T U : ZFSet.{u}} {j k m n : ℕ}

/-- The labels of the immediate successors of `t` in `T` contain a big set with exponent `n`. -/
def Spl (D : Params M) (n : ℕ) (T t : ZFSet.{u}) : Prop := D.HasBig (lh t) n (nums (lab T t))

/-- Fat trees: for each exponent, the sets of labels are big at almost all levels. -/
structure IsFat (D : Params M) (V : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop where
  mem : T ∈ V
  tree : D.IsTree T
  big : ∀ n : ℕ, ∃ k : ℕ, ∀ t ∈ T, k ≤ lh t → Spl D n T t

omit [TransitiveModel V] in
/-- The nodes of a fat tree are finite sequences. -/
theorem IsFat.seq (h : IsFat D V T) (ht : t ∈ T) : t ∈ natSeqs.{u} := h.tree.seq ht

/-- The exponent may be decreased, and the set may be enlarged. -/
theorem hasBig_mono {O O' : Set ℕ} (h : D.HasBig j n O) (hk : k ≤ n) (hO : O ⊆ O') :
    D.HasBig j k O' :=
  let ⟨A, hA, h⟩ := h
  ⟨A, hA.trans hO, h.mono hk⟩

/-- Sets which contain a big set are nonempty. -/
theorem hasBig_nonempty {O : Set ℕ} (h : D.HasBig j n O) : O.Nonempty :=
  let ⟨_, hA, h⟩ := h
  h.nonempty.mono hA

/-- If a set which contains a big set is covered by two sets, then one of them contains a big set
with an exponent smaller by one. -/
theorem hasBig_union {O A B : Set ℕ} (h : D.HasBig j (n + 1) O) (hO : O ⊆ A ∪ B) :
    D.HasBig j n A ∨ D.HasBig j n B := by
  obtain ⟨O', hO', h⟩ := h
  have hC := Num.add_two_le_C j
  obtain ⟨i, -, O₁, hO₁, h₁⟩ := h.colour (fun i ↦ if i = 0 then A else B) fun d hd ↦ by
    rcases hO (hO' hd) with h | h
    exacts [⟨0, by omega, by simpa using h⟩, ⟨1, by omega, by simpa using h⟩]
  by_cases hi : i = 0
  · exact .inl ⟨O₁, fun d hd ↦ by simpa [hi] using (hO₁ hd).2, h₁⟩
  · exact .inr ⟨O₁, fun d hd ↦ by simpa [hi] using (hO₁ hd).2, h₁⟩

/-- Splitting with a larger exponent implies splitting with a smaller one. -/
theorem Spl.mono (h : Spl D n T t) (hk : k ≤ n) : Spl D k T t := hasBig_mono h hk subset_rfl

/-- Labels in larger trees. -/
theorem nums_lab_mono (h : S ⊆ T) : nums (lab S t) ⊆ nums (lab T t) := fun _ hd ↦
  mem_nums_lab.mpr (h (mem_nums_lab.mp hd))

/-- Splitting passes to larger trees. -/
theorem Spl.enlarge (h : Spl D n S t) (hS : S ⊆ T) : Spl D n T t :=
  hasBig_mono h le_rfl (nums_lab_mono hS)

/-- Splitting in terms of the parameters of the model. -/
theorem spl_iff (hMV : M ⊆ V) (hT : D.IsTree T) (ht : t ∈ T) : Spl D n T t ↔ ∃ O ∈ V,
    ZFSet.pair (dom t) (ZFSet.pair (zfNat n) O) ∈ D.β ∧ ∀ d ∈ O, snoc t d ∈ T := by
  rw [dom_eq (hT.seq ht)]
  constructor
  · rintro ⟨A, hA, hb⟩
    let O : ZFSet.{u} := ZFSet.sep (fun d ↦ ∃ i ∈ A, d = zfNat i) (zfNat (D.N (lh t)))
    have hO : nums O = A := Set.ext fun d ↦ by
      refine ZFSet.mem_sep.trans ⟨fun ⟨_, i, hi, he⟩ ↦ zfNat_injective he ▸ hi, fun hd ↦
        ⟨zfNat_mem_iff.mpr (lt_of_lab hT.sub ht (hA hd)), d, hd, rfl⟩⟩
    have h : ZFSet.pair (zfNat (lh t)) (ZFSet.pair (zfNat n) O) ∈ D.β :=
      (D.mem_β _ _ _).mpr ⟨ZFSet.sep_subset, by rw [hO]; exact hb⟩
    refine ⟨O, ?_, h, fun d hd ↦ ?_⟩
    · exact oca_snd_mem_of_pair_mem (oca_snd_mem_of_pair_mem (hMV (trans D.β_mem h)))
    · obtain ⟨-, i, hi, rfl⟩ := ZFSet.mem_sep.mp hd
      exact mem_nums_lab.mp (hA hi)
  · rintro ⟨O, -, h, hO⟩
    exact ⟨nums O, fun d hd ↦ mem_nums_lab.mpr (hO _ hd), ((D.mem_β _ _ _).mp h).2⟩

/-- A form of the definition of fat trees for the model. -/
theorem isFat_iff (hMV : M ⊆ V) (hT : T ∈ V) : IsFat D V T ↔ T ⊆ D.full ∧ ∅ ∈ T ∧
    (∀ t ∈ T, ∀ s ∈ natSeqs.{u}, s ⊆ t → s ∈ T) ∧ (∀ t ∈ T, ∃ d ∈ ZFSet.omega.{u}, snoc t d ∈ T) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∀ t ∈ T, k ⊆ dom t →
        ∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair n O) ∈ D.β ∧ ∀ d ∈ O, snoc t d ∈ T := by
  constructor
  · intro h
    refine ⟨h.tree.sub, h.tree.ne, h.tree.down, fun t ht ↦ exists_mem_omega.mpr (h.tree.next t ht),
      fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, hk⟩ := h.big n
    exact ⟨_, zfNat_mem_omega k, fun t ht hl ↦
      (spl_iff hMV h.tree ht).mp (hk t ht ((le_lh (h.seq ht)).mp hl))⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have ht : D.IsTree T := ⟨h1, h2, h3, fun t ht ↦ exists_mem_omega.mp (h4 t ht)⟩
    refine ⟨hT, ht, fun n ↦ ?_⟩
    obtain ⟨k, hk, h⟩ := h5 _ (zfNat_mem_omega n)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, fun t htT hl ↦ (spl_iff hMV ht htT).mpr (h t htT ((le_lh (ht.seq htT)).mpr hl))⟩

/-- Being a fat tree is definable. -/
theorem definable_isFat (hMV : M ⊆ V) : Definable1 V (IsFat D V) := by
  have hF := hMV D.full_mem
  have hβ := hMV D.β_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hS : natSeqs.{u} ∈ V := finSeqs_mem_of_mem hω
  have h : Definable1 V fun T ↦ T ⊆ D.full ∧ ∅ ∈ T ∧
      (∀ t ∈ T, ∀ s ∈ natSeqs.{u}, s ⊆ t → s ∈ T) ∧
      (∀ t ∈ T, ∃ d ∈ ZFSet.omega.{u}, snoc t d ∈ T) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∀ t ∈ T, k ⊆ dom t →
        ∃ O ∈ V, ZFSet.pair (dom t) (ZFSet.pair n O) ∈ D.β ∧ ∀ d ∈ O, snoc t d ∈ T := by
    zfdef [definable_snoc]
    all_goals exact snoc_mem_model
  exact h.of_iff fun ρ hρ ↦ (isFat_iff hMV (hρ 0)).symm

omit [TransitiveModel V] in
/-- The set of all nodes is a fat tree. -/
theorem isFat_full (hMV : M ⊆ V) : IsFat D V D.full where
  mem := hMV D.full_mem
  tree := (isCond_full (T := ∅) (Y := ∅)).tree
  big := fun n ↦ ⟨n, fun _ ht hn ↦ ⟨_, subset_rfl, nums_lab_full ht ▸ bigAt_all hn⟩⟩

/-- Splitting in a cone. -/
theorem spl_cone (h : s ⊆ t) : Spl D n (subtreeAt T s) t ↔ Spl D n T t := by
  rw [Spl, Spl, lab_cone h]

/-- The nodes comparable with a node of a fat tree form a fat tree. -/
theorem IsFat.cone (h : IsFat D V T) (ht : t ∈ T) : IsFat D V (subtreeAt T t) := by
  refine ⟨subtreeAt_mem h.mem (trans h.mem ht), h.tree.isTree_cone ht, fun n ↦ ?_⟩
  obtain ⟨k, hk⟩ := h.big n
  exact ⟨max k (lh t), fun s hs hl ↦ (spl_cone (h.tree.sub_of_cone ht hs (by omega))).mpr
    (hk s (subtreeAt_subset hs) (by omega))⟩

end TopologyByExample.Forcing.PartitionLocalization
