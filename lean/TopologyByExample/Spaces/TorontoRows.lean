/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SingularToronto
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A Toronto space without the fourth α-property

Proper closed sets meet each row in a finite set. Schröder–Bernstein
gives a bijection onto each full-sized subspace such that each row
maps into at most two rows, in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.TorontoRows

/-- Countably many rows with increasing infinite cardinalities. -/
def Space := Σ n, SingularToronto.Layer n

/-- Index of a point's row. -/
def row : Space → ℕ := Sigma.fst

/-- The rows together have cardinality aleph omega. -/
theorem size : #Space = SingularToronto.κ := SingularToronto.size

instance : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size]
  exact aleph0_lt_aleph.mpr Ordinal.omega0_pos

/-- A small set meets every row in a finite set. -/
def Small (S : Set Space) := ∀ n, (S ∩ {x | row x = n}).Finite

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → Small Uᶜ
  isOpen_univ := fun _ n ↦ by simp
  isOpen_inter U V hu hv h n := by
    rw [compl_inter, union_inter_distrib_right]
    exact (hu (h.mono inter_subset_left) _).union (hv (h.mono inter_subset_right) _)
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩ n
    exact (hs U hu ⟨x, hx⟩ n).subset (inter_subset_inter_left _
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))

private theorem closed {S : Set Space} (h : Small S) : IsClosed S := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [compl_compl]

private theorem small {S : Set Space} (h : IsClosed S) (hne : S ≠ univ) : Small S := by
  have ht : Small Sᶜᶜ := h.isOpen_compl (by
    by_contra h'
    exact hne (eq_univ_of_forall fun z ↦ by_contra fun hz ↦ h' ⟨z, hz⟩))
  rwa [compl_compl] at ht

instance : T1Space Space :=
  ⟨fun x ↦ closed fun _ ↦ (finite_singleton x).subset inter_subset_left⟩

private theorem row_size (n : ℕ) : #{x | row x = n} = aleph n := by
  let inc : SingularToronto.Layer n → Space := Sigma.mk n
  have he : {x | row x = n} = range (inc) := by
    ext ⟨i, x⟩
    change i = n ↔ _
    constructor
    · rintro rfl
      exact ⟨x, rfl⟩
    rintro ⟨y, he⟩
    exact (congrArg row he).symm
  rw [he, mk_range_eq inc (show Function.Injective (inc)
    from sigma_mk_injective), SingularToronto.Layer, mk_ord_toType]

private theorem target {Y : Set Space} (e : Space ≃ Y) (k : ℕ) :
    ∃ j : ℕ, k < j ∧ aleph k < #{y : Y | row y.val = j} := by
  have he : ∃ j : ℕ, aleph k < #{y : Y | row y.val = j} := by
    by_contra! h
    have hu : ⋃ j, {y : Y | row y.val = j} = univ :=
      eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨row y.val, rfl⟩
    have hl := aleph0_le_aleph (k : Ordinal)
    have hle : #(⋃ j, {y : Y | row y.val = j}) ≤ aleph k := by
      refine (mk_iUnion_le _).trans ?_
      rw [mk_nat]
      exact (mul_le_mul' hl (ciSup_le' h)).trans_eq (mul_eq_self hl)
    rw [hu, mk_univ, ← mk_congr e, size] at hle
    exact (aleph.strictMono (Ordinal.lt_omega0.mpr ⟨k, rfl⟩)).not_ge hle
  obtain ⟨j, hj⟩ := he
  refine ⟨j, ?_, hj⟩
  have hlt : aleph.{0} k < aleph j := by
    rw [← row_size j]
    exact hj.trans_le (mk_preimage_of_injective _ _ Subtype.val_injective)
  simpa using aleph.strictMono.lt_iff_lt.mp hlt

private theorem matching {Y : Set Space} (e : Space ≃ Y) :
    ∃ (j : ℕ → ℕ) (b : Space ≃ Y), Function.Injective j ∧
      ∀ x, row (b x).val = row x ∨ row (b x).val = j (row x) := by
  choose J hJ using target e
  let a : ℕ → ℕ := fun n ↦ J^[n] 0
  have ha : StrictMono a := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    change a n < J^[n.succ] 0
    rw [Function.iterate_succ_apply']
    exact (hJ (a n)).1
  let j := J ∘ a
  have hij : Function.Injective j := by
    have heq : j = fun n ↦ a n.succ := funext fun n ↦
      (Function.iterate_succ_apply' J n 0).symm
    rw [heq]
    exact fun _ _ he ↦ Nat.succ.inj (ha.injective he)
  have hle (n : ℕ) : #{x | row x = n} ≤ #{y : Y | row y.val = j n} := by
    rw [row_size]
    exact (aleph.monotone (Nat.cast_le.mpr (ha.id_le n))).trans (hJ (a n)).2.le
  let F := fun n ↦ Classical.choice ((Cardinal.le_def _ _).mp (hle n))
  let f : Space → Y := fun x ↦ (F (row x) ⟨x, rfl⟩).val
  have hf (x : Space) : row (f x).val = j (row x) := (F (row x) ⟨x, rfl⟩).property
  have hi : Function.Injective f := by
    rintro ⟨k, x⟩ ⟨l, y⟩ h
    have he : k = l := hij ((hf _).symm.trans
      ((congrArg (fun y : Y ↦ row y.val) h).trans (hf _)))
    subst l
    exact congrArg Subtype.val ((F k).injective (Subtype.ext h))
  obtain ⟨b, hb, hr⟩ := Function.Embedding.schroeder_bernstein_of_rel hi
    (Subtype.val_injective (p := fun y ↦ y ∈ Y))
    (fun x y ↦ row y.val = row x ∨ row y.val = j (row x))
    (fun x ↦ Or.inr (hf x)) (fun _ ↦ Or.inl rfl)
  exact ⟨j, Equiv.ofBijective b hb, hij, hr⟩

/-- Each full-sized subset is a homeomorphic copy of the whole space. -/
theorem toronto : TorontoSpace Space := by
  constructor
  rintro Y ⟨b⟩
  obtain ⟨j, e, hj, he⟩ := matching b
  let g : Space → Space := Subtype.val ∘ e
  have hg : Function.Injective g := Subtype.val_injective.comp e.injective
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    by_cases hu' : U = univ
    · simp [hu']
    have h := small hu hu'
    apply closed
    intro n
    refine ((h n).union (h (j n)) |>.preimage hg.injOn).subset ?_
    rintro x ⟨hx, rfl⟩
    exact (he x).elim (fun h ↦ Or.inl ⟨hx, h⟩) (fun h ↦ Or.inr ⟨hx, h⟩)
  intro U hu
  by_cases hu' : U = univ
  · simp [hu']
  have h := small hu hu'
  refine isClosed_induced_iff.mpr ⟨Subtype.val '' (e.symm ⁻¹' U), closed ?_,
    preimage_image_eq _ Subtype.val_injective⟩
  intro n
  let m := Function.invFun j n
  refine (((h n).union (h m)).image g).subset ?_
  rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
  obtain ⟨x, rfl⟩ := e.surjective y
  have hx : x ∈ U := by simpa using hy
  refine ⟨x, ?_, rfl⟩
  rcases he x with heq | heq
  · exact Or.inl ⟨hx, heq.symm.trans hn⟩
  have hn' := heq.symm.trans (show row (e x).val = n from hn)
  refine Or.inr ⟨hx, ?_⟩
  change row x = Function.invFun j n
  rw [← hn', Function.leftInverse_invFun hj _]

/-- A set converges to a point exactly when it meets only finitely many rows. -/
theorem converges_iff (x : Space) (A : Set Space) :
    Alpha.Converges x A ↔ (row '' A).Finite := by
  constructor
  · intro h
    have hh (i : row '' A) : ∃ y ∈ A, row y = i.val := i.property
    choose f hf hr using hh
    have hi : Function.Injective f := fun i j he ↦ Subtype.ext
      ((hr i).symm.trans ((congrArg row he).trans (hr j)))
    have hs : Small (range f) := by
      intro n
      apply Set.Subsingleton.finite
      rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
      exact congrArg f (Subtype.ext ((hr i).symm.trans
        ((show row (f i) = n from hi).trans ((show row (f j) = n from hj).symm.trans (hr j)))))
    have hc : IsClosed (range f \ {x}) :=
      closed fun n ↦ (hs n).subset (inter_subset_inter_left _ sdiff_subset)
    have ht := h _ (hc.isOpen_compl.mem_nhds (by simp))
    refine finite_coe_iff.mp ((finite_range_iff hi).mp (.of_sdiff ?_ (finite_singleton x)))
    exact ht.subset fun y hy ↦ ⟨range_subset_iff.mpr hf hy.1, not_not.mpr hy⟩
  intro h U hu
  obtain ⟨V, hvu, ho, hx⟩ := mem_nhds_iff.mp hu
  have hs : Small Vᶜ := ho ⟨x, hx⟩
  refine (h.biUnion (fun i _ ↦ hs i)).subset ?_
  rintro y ⟨hy, hn⟩
  exact mem_iUnion₂.mpr ⟨row y, ⟨y, hy, rfl⟩, fun h ↦ hn (hvu h), rfl⟩

/-- Take one countably infinite set in each row. -/
theorem not_alpha_four : ¬Alpha.Space .four Space := by
  intro h
  let x : Space := Classical.arbitrary _
  have hinf (n : ℕ) : {y | row y = n}.Infinite := by
    rw [← infinite_coe_iff, ← aleph0_le_mk_iff, row_size]
    exact aleph0_le_aleph _
  choose s hs hc hi using fun n ↦ (hinf n).exists_subset_countable_infinite
  have ht (n : ℕ) : Alpha.Converges x (s n) := by
    rw [converges_iff]
    apply (finite_singleton n).subset
    rintro _ ⟨y, hy, rfl⟩
    exact hs n hy
  obtain ⟨A, _, _, _, hA, hh⟩ := h.out x s (fun n ↦ ⟨hc n, hi n, ht n⟩) (by simp)
  apply hh
  refine ((converges_iff x A).mp hA).subset ?_
  rintro n ⟨y, hy, hy'⟩
  exact ⟨y, hy', hs n hy⟩

end TopologyByExample.TorontoRows
