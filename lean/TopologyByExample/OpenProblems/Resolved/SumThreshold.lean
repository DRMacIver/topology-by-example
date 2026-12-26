/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.AttachCut
import TopologyByExample.OpenProblems.Resolved.CubeSeparators
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
public import TopologyByExample.OpenProblems.Resolved.ThresholdBlock
import TopologyByExample.OpenProblems.Resolved.ThresholdSet
import Mathlib.Tactic

/-!
# The threshold of the finite sum theorem for inductive dimensions

Under the continuum hypothesis, for each `m ≥ 2` there is a compact Hausdorff space in which the
union of two closed sets of inductive dimension at most `k` has inductive dimension at most `k` for
all `k < m`, but which is itself the union of two closed subsets of dimension at most `m` and is not
of dimension at most `m`. This holds for the small and for the large inductive dimension.

The space consists of the cube `K = [0, 1]ᵐ` and of blocks. A block is an `m`-dimensional cube with
isolated points, attached to `K` along a sequence converging to a point of a set `N`. The set `N`
meets all closed sets which separate `K`, so each partition of the space contains a cube. On the
other hand closed subsets of `K` of smaller dimension have small partitions which do not meet `N`.

This is one direction of a question of Chatyrko: it is not decided here whether such spaces exist
without additional axioms.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.SumThreshold

open ClosedUnions GeneralPosition Attach ThresholdBlock

/-- The dimension of the preimage of a closed set in a compact metrizable space. -/
theorem cut_preimage {T X : Type} [TopologicalSpace T] [CompactSpace T] [MetrizableSpace T]
    [TopologicalSpace X] {f : T → X} (hf : IsClosedEmbedding f) {A : Set X} (hA : IsClosed A)
    {k : ℕ} (h : SmallInductiveDimLe k A) : Cut (k + 1) (f ⁻¹' A) := by
  refine (cut_iff_small (hA.preimage hf.continuous)).2 (small_of_isInducing
    (f := fun x : f ⁻¹' A ↦ (⟨f x.val, x.property⟩ : A)) ?_ h)
  exact IsInducing.of_comp ((hf.continuous.comp continuous_subtypeVal).subtype_mk _)
    continuous_subtypeVal (hf.isInducing.comp IsInducing.subtypeVal)

section Space

variable {n : ℕ}

/-- The cube. -/
abbrev Cube (n : ℕ) : Type := Fin (n + 2) → unitInterval

/-- The indices of the blocks: sequences converging to points of `N`, each repeated uncountably
often. -/
abbrev Index (N : Set (Cube n)) : Type :=
  {t : ((ℕ → Cube n) × Cube n) × ℝ // t.1.2 ∈ N ∧ Tendsto t.1.1 atTop (𝓝 t.1.2)}

/-- The attaching maps. -/
def att (q : ℕ → Cube n) (N : Set (Cube n)) (i : Index N) : Block q → Cube n :=
  toBase q i.val.1.1 i.val.1.2

variable {q : ℕ → Cube n} {N : Set (Cube n)}

theorem continuous_att (i : Index N) : Continuous (att q N i) := continuous_toBase q i.property.2

instance : CompactSpace (Block q) := ThresholdBlock.compactSpace q

instance : MetrizableSpace (Block q) := ThresholdBlock.metrizableSpace q

/-- The part of the space over the complement of a set. -/
def part (q : ℕ → Cube n) (N D : Set (Cube n)) : Set (Space (att q N)) :=
  (⋃ i ∈ {i : Index N | i.val.1.2 ∈ D}, range (block (att q N) i))ᶜ

theorem isClosed_part (D : Set (Cube n)) : IsClosed (part q N D) :=
  (isOpen_biUnion fun i _ ↦ (isClopen_range_block continuous_att i).2).isClosed_compl

theorem notMem_of_block_mem {D : Set (Cube n)} {i : Index N} {p : Block q}
    (h : block (att q N) i p ∈ part q N D) : i.val.1.2 ∉ D :=
  fun hi ↦ h (mem_biUnion (x := i) hi ⟨p, rfl⟩)

/-- The parts of the space have the same dimension as the cube. -/
theorem cut_part {D : ℕ → Set (Cube n)} (hD : ∀ i, Cut (n + 2) (D i))
    (hDP : ∀ A C : Set (Cube n), IsClosed A → IsClosed C → Disjoint A C →
      ∃ (P Q : Set (Cube n)) (i : ℕ), IsClosed P ∧ IsClosed Q ∧ P ∪ Q = univ ∧ Disjoint P C ∧
        Disjoint Q A ∧ P ∩ Q ⊆ D i) :
    Cut (n + 3) (part q N (⋃ i, D i)) := by
  refine cut_of_base continuous_att (c := fun i ↦ i.val.1.2)
    (fun i M hM ↦ isClopen_preimage q i.property.2 hM) (isClosed_part _)
    (fun i ↦ (cut_univ q).mono (subset_univ _)) fun A C hA hC hAC ↦ ?_
  obtain ⟨P, Q, i, hP, hQ, hPQ, hPC, hQA, hsub⟩ := hDP A C hA hC hAC
  exact ⟨P, Q, hP, hQ, hPQ, hPC, hQA, (hD i).mono (inter_subset_right.trans hsub),
    fun j p hp hj _ ↦ notMem_of_block_mem hp (mem_iUnion.2 ⟨i, hsub hj⟩)⟩

/-- The sum theorem holds in small dimensions. -/
theorem cut_union_space {k : ℕ} (hN : ∀ L : Set (Cube n), IsClosed L → Cut (k + 1) L →
      ∀ A C : Set (Cube n), IsClosed A → IsClosed C → Disjoint A C → ∃ P Q : Set (Cube n),
        IsClosed P ∧ IsClosed Q ∧ P ∪ Q = univ ∧ Disjoint P C ∧ Disjoint Q A ∧
          Cut k (L ∩ (P ∩ Q)) ∧ Disjoint N (L ∩ (P ∩ Q)))
    {A B : Set (Space (att q N))} (hA : IsClosed A) (hB : IsClosed B)
    (hAk : SmallInductiveDimLe k A) (hBk : SmallInductiveDimLe k B) : Cut (k + 1) (A ∪ B) := by
  have hbase := isClosedEmbedding_base (g := att q N)
  have hblock := fun i ↦ isClosedEmbedding_block (g := att q N) continuous_att i
  refine cut_of_base continuous_att (c := fun i ↦ i.val.1.2)
    (fun i M hM ↦ isClopen_preimage q i.property.2 hM) (hA.union hB) (fun i ↦ ?_)
    fun C C' hC hC' hCC ↦ ?_
  · rw [preimage_union]
    exact cut_union (hA.preimage (hblock i).continuous) (hB.preimage (hblock i).continuous)
      (cut_preimage (hblock i) hA hAk) (cut_preimage (hblock i) hB hBk)
  · obtain ⟨P, Q, hP, hQ, hPQ, hPC, hQA, hk, hNd⟩ := hN (base (att q N) ⁻¹' (A ∪ B))
      ((hA.union hB).preimage hbase.continuous) (by
        rw [preimage_union]
        exact cut_union (hA.preimage hbase.continuous) (hB.preimage hbase.continuous)
          (cut_preimage hbase hA hAk) (cut_preimage hbase hB hBk)) C C' hC hC' hCC
    exact ⟨P, Q, hP, hQ, hPQ, hPC, hQA, hk,
      fun i p _ hi h ↦ disjoint_left.1 hNd i.property.1 ⟨h, hi⟩⟩

/-- An open set whose closure has a complement near a point of `N` contains a cube in its
frontier. -/
theorem exists_cube {col : ℕ → Bool}
    (hq : ∀ b, ∀ O : Set (Cube n), IsOpen O → O.Nonempty → ∀ M, ∃ j ≥ M, col j = b ∧ q j ∈ O)
    {G₁ G₂ : Set (Space (att q N))} (h₁ : IsOpen G₁) (h₂ : IsOpen G₂) {d : Cube n} (hd : d ∈ N)
    (hd₁ : d ∈ closure (base (att q N) ⁻¹' G₁)) (hd₂ : d ∈ closure (base (att q N) ⁻¹' G₂)) :
    ∃ i, ∀ s, block (att q N) i (inf q s) ∈ closure G₁ ∩ closure G₂ := by
  classical
  obtain ⟨z₁, hz₁, hz₁d⟩ := mem_closure_iff_seq_limit.1 hd₁
  obtain ⟨z₂, hz₂, hz₂d⟩ := mem_closure_iff_seq_limit.1 hd₂
  let z : ℕ → Cube n := fun j ↦ if col j then z₁ j else z₂ j
  have hz : Tendsto z atTop (𝓝 d) := fun O hO ↦ by
    have e₁ : ∀ᶠ j in atTop, z₁ j ∈ O := hz₁d hO
    have e₂ : ∀ᶠ j in atTop, z₂ j ∈ O := hz₂d hO
    change ∀ᶠ j in atTop, z j ∈ O
    filter_upwards [e₁, e₂] with j h h'
    change (if col j then z₁ j else z₂ j) ∈ O
    split_ifs <;> assumption
  let ix : ℝ → Index N := fun ξ ↦ ⟨((z, d), ξ), hd, hz⟩
  have hix : Function.Injective ix := fun ξ η h ↦
    congrArg (fun i : Index N ↦ i.val.2) h
  let G : Bool → Set (Space (att q N)) := fun b ↦ if b then G₁ else G₂
  have hG : ∀ b, IsOpen (G b) := by
    rintro (_ | _) <;> simpa [G]
  have hzG : ∀ j, base (att q N) (z j) ∈ G (col j) := fun j ↦ by
    rcases h : col j with _ | _
    · simpa [z, G, h] using hz₂ j
    · simpa [z, G, h] using hz₁ j
  choose O E _ hzO _ hE using fun j ↦ exists_nhds (hG (col j)) (hzG j)
  have hbad : (⋃ j, ix ⁻¹' (E j : Set (Index N))).Countable :=
    countable_iUnion fun j ↦ ((E j).finite_toSet.preimage hix.injOn).countable
  obtain ⟨ξ, hξ⟩ : ∃ ξ, ξ ∉ ⋃ j, ix ⁻¹' (E j : Set (Index N)) := by
    by_contra! hcon
    exact not_countable_univ_iff.2 (inferInstance : Uncountable ℝ)
      (hbad.mono fun x _ ↦ hcon x)
  refine ⟨ix ξ, fun s ↦ ?_⟩
  have hmem : ∀ j, block (att q N) (ix ξ) (pt q j) ∈ G (col j) := fun j ↦
    hE j _ (fun h ↦ hξ (mem_iUnion.2 ⟨j, h⟩)) _ (hzO j)
  have hcl : ∀ b, block (att q N) (ix ξ) (inf q s) ∈ closure (G b) := fun b ↦
    (continuous_block continuous_att (ix ξ)).closure_preimage_subset _
      (inf_mem_closure q (hq b) (G := block (att q N) (ix ξ) ⁻¹' G b)
        (fun j hj ↦ hj ▸ hmem j) s)
  exact ⟨by simpa [G] using hcl true, by simpa [G] using hcl false⟩

theorem not_cut_univ : ¬ Cut (n + 2) (univ : Set (Cube n)) :=
  CubeSeparators.not_cut_of_box (l := fun _ ↦ 0) (r := fun _ ↦ 1) (fun _ ↦ zero_lt_one)
    isClosed_univ fun _ _ ↦ mem_univ _

/-- The space has larger dimension than the cube. -/
theorem not_small {col : ℕ → Bool}
    (hq : ∀ b, ∀ O : Set (Cube n), IsOpen O → O.Nonempty → ∀ M, ∃ j ≥ M, col j = b ∧ q j ∈ O)
    (hN : ∀ C : Set (Cube n), IsClosed C → ¬ Cut (n + 1) C → (C ∩ N).Nonempty) :
    ¬ SmallInductiveDimLe (n + 2) (Space (att q N)) := by
  intro h
  have hbase := isClosedEmbedding_base (g := att q N)
  have hO : IsOpen {x : Cube n | (x 0 : ℝ) < 1 / 2} := isOpen_lt (by fun_prop) continuous_const
  have hO' : IsClosed {x : Cube n | (x 0 : ℝ) ≤ 1 / 2} := isClosed_le (by fun_prop) continuous_const
  obtain ⟨V, hV, h0, hVO, hfr⟩ := h (base (att q N) fun _ ↦ 0) (proj (att q N) ⁻¹' _)
    (hO.preimage (continuous_proj _)) (by simp)
  have hVc : closure V ⊆ proj (att q N) ⁻¹' {x : Cube n | (x 0 : ℝ) ≤ 1 / 2} :=
    closure_minimal (hVO.trans fun x (hx : (_ : ℝ) < 1 / 2) ↦ hx.le)
      (hO'.preimage (continuous_proj _))
  let G₁ : Set (Cube n) := base (att q N) ⁻¹' V
  let G₂ : Set (Cube n) := base (att q N) ⁻¹' (closure V)ᶜ
  have h₁ : IsOpen G₁ := hV.preimage hbase.continuous
  have h₂ : IsOpen G₂ := isClosed_closure.isOpen_compl.preimage hbase.continuous
  have hn₂ : G₂.Nonempty := ⟨fun _ ↦ 1, fun hx ↦ by
    have h1 : ((1 : unitInterval) : ℝ) ≤ 1 / 2 := hVc hx
    norm_num at h1⟩
  have hd : Disjoint G₁ G₂ := disjoint_left.2 fun x hx hx' ↦ hx' (subset_closure hx)
  let F : Set (Cube n) := base (att q N) ⁻¹' frontier V
  have hF : IsClosed F := isClosed_frontier.preimage hbase.continuous
  have hFc : Cut (n + 2) F := cut_preimage hbase isClosed_frontier hfr
  have hint : interior F = ∅ := by
    by_contra hne
    obtain ⟨p, hp⟩ := ne_empty_iff_nonempty.1 hne
    obtain ⟨l, r, hlr, -, hbox⟩ := CubeSeparators.exists_box isOpen_interior hp
    exact CubeSeparators.not_cut_of_box hlr hF
      (fun x hx ↦ interior_subset (hbox x fun i ↦ ⟨(hx i).1.le, (hx i).2.le⟩)) hFc
  have hcover : closure G₁ ∪ closure G₂ = univ := by
    rw [← closure_union]
    refine eq_univ_of_subset (closure_mono fun x hx ↦ ?_)
      (interior_eq_empty_iff_dense_compl.1 hint).closure_eq
    by_cases hxV : base (att q N) x ∈ V
    · exact Or.inl hxV
    · exact Or.inr fun hxc ↦ hx ⟨hxc, by rwa [hV.interior_eq]⟩
  obtain ⟨d, ⟨hd₁, hd₂⟩, hdN⟩ := hN _ (isClosed_closure.inter isClosed_closure)
    (CubeSeparators.not_cut_closure_inter h₁ h₂ hd ⟨_, h0⟩ hn₂ hcover)
  obtain ⟨i, hi⟩ := exists_cube hq hV isClosed_closure.isOpen_compl hdN hd₁ hd₂
  have hemb : IsClosedEmbedding fun s ↦ block (att q N) i (inf q s) :=
    (isClosedEmbedding_block continuous_att i).comp
      ((continuous_inf q).isClosedEmbedding (inf_injective q))
  refine not_cut_univ (n := n) ((cut_preimage hemb isClosed_frontier hfr).mono fun s _ ↦ ?_)
  refine ⟨(hi s).1, fun hs ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.1 (hi s).2 _ isOpen_interior hs
  exact hx' (subset_closure (interior_subset hx))

end Space

/-- Under the continuum hypothesis there is a compact Hausdorff space in which the sum theorem holds
below the dimension `n + 2` and fails in this dimension, for both inductive dimensions. -/
theorem exists_space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (n : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      (∀ k < n + 2, ∀ A B : Set X, IsClosed A → IsClosed B → SmallInductiveDimLe k A →
        SmallInductiveDimLe k B → LargeInductiveDimLe k ↥(A ∪ B)) ∧
      ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ LargeInductiveDimLe (n + 2) A ∧
        LargeInductiveDimLe (n + 2) B ∧ ¬ SmallInductiveDimLe (n + 2) ↥(A ∪ B) := by
  classical
  obtain ⟨q, col, hq⟩ := exists_seq (Cube n)
  obtain ⟨D₁, hD₁, hD₁c, hD₁P⟩ := exists_family (Z := fun _ : Unit ↦ (univ : Set (Cube n)))
    (fun _ ↦ isClosed_univ) (n := fun _ ↦ n + 2) fun _ ↦ cut_cube (n + 2)
  have hD₁c' : ∀ i, Cut (n + 2) (D₁ i) := fun i ↦ by simpa using hD₁c i ()
  obtain ⟨D₂, hD₂, hD₂c, hD₂P⟩ := exists_family
    (Z := fun j : Option ℕ ↦ (j.elim univ D₁ : Set (Cube n)))
    (by rintro (_ | i) <;> [exact isClosed_univ; exact hD₁ i])
    (n := fun j ↦ j.elim (n + 2) fun _ ↦ n + 1)
    (by rintro (_ | i) <;> [exact cut_cube (n + 2); exact hD₁c' i])
  have hD₂c' : ∀ i, Cut (n + 2) (D₂ i) := fun i ↦ by simpa using hD₂c i none
  obtain ⟨N, hNR, hN1, hN2⟩ := ThresholdSet.exists_set hCH (n := n)
    (R := range fun p : ℕ × ℕ ↦ D₁ p.1 ∩ D₂ p.2) (countable_range _) (by
      rintro _ ⟨p, rfl⟩
      exact ⟨(hD₁ _).inter (hD₂ _), hD₂c p.2 (some p.1)⟩)
  have hcomp : CompactSpace (Space (att q N)) := Attach.compactSpace continuous_att
  have hLID : ∀ {k : ℕ} {A : Set (Space (att q N))}, IsClosed A → Cut (k + 1) A →
      LargeInductiveDimLe k A := fun hA h ↦ (cut_succ_iff hA).1 h
  refine ⟨Space (att q N), inferInstance, hcomp, inferInstance, fun k hk A B hA hB hAk hBk ↦ ?_,
    part q N (⋃ i, D₁ i), part q N (⋃ i, D₂ i), isClosed_part _, isClosed_part _,
    hLID (isClosed_part _) (cut_part hD₁c' hD₁P), hLID (isClosed_part _) (cut_part hD₂c' hD₂P),
    fun h ↦ ?_⟩
  · exact hLID (hA.union hB) (cut_union_space (fun L hL hkL ↦ hN2 L hL k (by omega) hkL) hA hB
      hAk hBk)
  · have hu : ∀ z : Space (att q N), z ∈ part q N (⋃ i, D₁ i) ∪ part q N (⋃ i, D₂ i) := fun z ↦ by
      by_contra hz
      rw [mem_union, not_or, part, part, notMem_compl_iff, notMem_compl_iff] at hz
      obtain ⟨i, hi, p, rfl⟩ := mem_iUnion₂.1 hz.1
      obtain ⟨j, hj, p', hp⟩ := mem_iUnion₂.1 hz.2
      cases block_index _ hp
      obtain ⟨a, ha⟩ := mem_iUnion.1 hi
      obtain ⟨b, hb⟩ := mem_iUnion.1 hj
      exact disjoint_left.1 (hNR _ ⟨(a, b), rfl⟩) i.property.1 ⟨ha, hb⟩
    refine not_small hq hN1 (small_of_isInducing (f := fun z ↦ ⟨z, hu z⟩) ?_ h)
    exact IsInducing.of_comp (by fun_prop) continuous_subtypeVal IsInducing.id

/-- TBE-OP-4458, one direction: under the continuum hypothesis, for each `m ≥ 2` there is a compact
Hausdorff space in which the finite sum theorem for the large inductive dimension holds below `m`
and fails at `m`. -/
theorem op4458 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit2Ch57To70.ChatyrkoFiniteSumTheoremThresholdLargeInd := by
  intro m hm
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hm
  obtain ⟨X, _, _, _, h1, A, B, hA, hB, hAm, hBm, h2⟩ := exists_space hCH n
  have hs : ∀ {k : ℕ} {C : Set X}, LargeInductiveDimLe k C → SmallInductiveDimLe k C := fun h ↦
    Solutions.TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe h
  exact ⟨X, inferInstance, inferInstance, inferInstance,
    fun k hk A B hA hB hAk hBk ↦ h1 k hk A B hA hB (hs hAk) (hs hBk),
    A, B, hA, hB, hAm, hBm, fun h ↦ h2 (hs h)⟩

/-- TBE-OP-4459, one direction: under the continuum hypothesis, for each `m ≥ 2` there is a compact
Hausdorff space in which the finite sum theorem for the small inductive dimension holds below `m`
and fails at `m`. -/
theorem op4459 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit2Ch57To70.ChatyrkoFiniteSumTheoremThresholdSmallInd := by
  intro m hm
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hm
  obtain ⟨X, _, _, _, h1, A, B, hA, hB, hAm, hBm, h2⟩ := exists_space hCH n
  have hs : ∀ {k : ℕ} {C : Set X}, LargeInductiveDimLe k C → SmallInductiveDimLe k C := fun h ↦
    Solutions.TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe h
  exact ⟨X, inferInstance, inferInstance, inferInstance,
    fun k hk A B hA hB hAk hBk ↦ hs (h1 k hk A B hA hB hAk hBk),
    A, B, hA, hB, hs hAm, hs hBm, h2⟩

end TopologyByExample.OpenProblems.Resolved.SumThreshold
