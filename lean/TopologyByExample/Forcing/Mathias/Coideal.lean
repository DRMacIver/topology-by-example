/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Poset.Inclusion
public import TopologyByExample.Forcing.Mathias.Nodes
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Mathias forcing relative to a selective coideal

A selective coideal is an upward closed family of infinite sets of natural numbers such that, if
a member is divided into two parts, one of them belongs to the family, and every decreasing
sequence of members has a diagonal intersection in the family. The infinite sets and the members
of a Ramsey ultrafilter are examples. The conditions of Mathias forcing whose infinite part belongs
to the coideal form a poset, for which fusion arguments are possible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

/-- A selective coideal of a transitive model. -/
structure Coideal (N : Set ZFSet.{u}) (H : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : H ∈ N
  /-- Its members are infinite sets of natural numbers. -/
  inf : ∀ A ∈ H, IsInfiniteSubOmega A
  /-- The set of all natural numbers is a member. -/
  top : ZFSet.omega ∈ H
  /-- The family is upward closed. -/
  up : ∀ A ∈ H, ∀ B ∈ N, A ⊆ B → B ⊆ ZFSet.omega → B ∈ H
  /-- One of two parts of a member is a member. -/
  split : ∀ A ∈ H, ∀ B ∈ N, A ∩ B ∈ H ∨ A \ B ∈ H
  /-- A decreasing sequence of members has a diagonal intersection. -/
  diag : ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega H f →
    (∀ n : ℕ, apply f (zfNat (n + 1)) ⊆ apply f (zfNat n)) →
      ∃ B ∈ H, B ⊆ apply f ∅ ∧ ∀ n : ℕ, zfNat n ∈ B → ∀ k ∈ B, zfNat n ∈ k →
        k ∈ apply f (zfNat (n + 1))

variable {N : Set ZFSet.{u}} [TransitiveModel N] {H s t v A B X Y f p q k m : ZFSet.{u}}

/-- The members of `X` larger than `m`. -/
def beyond (m X : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun k ↦ m ∈ k) X

/-- The members of `beyond m X`. -/
theorem mem_beyond : k ∈ beyond m X ↔ k ∈ X ∧ m ∈ k := ZFSet.mem_sep

/-- Large members of a set are members. -/
theorem beyond_subset : beyond m X ⊆ X := ZFSet.sep_subset

/-- Above a one-term extension lie the numbers beyond its last term. -/
theorem tail_snoc (hB : B ⊆ ZFSet.omega) (ha : Above t k) :
    tail (snoc t k) B = beyond k B := by
  ext l
  rw [mem_tail, mem_beyond, above_snoc_iff]
  exact and_congr_right fun hl ↦ ⟨And.right, fun h ↦ ⟨ha.mono h (hB hl), h⟩⟩

namespace Coideal

variable (hH : Coideal N H)

include hH

/-- Members belong to the model. -/
theorem trans_mem (hA : A ∈ H) : A ∈ N := trans hH.mem hA

omit [TransitiveModel N] in
/-- A set containing almost all elements of a member is a member. -/
theorem of_beyond (hA : A ∈ H) (hB : B ∈ N) (hBo : B ⊆ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (h : ∀ k ∈ A, m ∈ k → k ∈ B) : B ∈ H := by
  rcases hH.split A hA B hB with h' | h'
  · exact hH.up _ h' B hB (fun _ hk ↦ (ZFSet.mem_inter.mp hk).2) hBo
  · obtain ⟨k, hk, hmk⟩ := (hH.inf _ h').2 m hm
    obtain ⟨hk, hkB⟩ := ZFSet.mem_sdiff.mp hk
    exact (hkB (h k hk hmk)).elim

/-- The members of `X` larger than `m` form a member of the family. -/
theorem beyond_mem (hX : X ∈ H) (hm : m ∈ ZFSet.omega) : beyond m X ∈ H := by
  have hmN := trans omega_mem hm (M := N)
  have hXN := hH.trans_mem hX
  exact hH.of_beyond hX (sep_mem_of_definable (by zfdef) hXN)
    (fun _ h ↦ (hH.inf X hX).1 (beyond_subset h)) hm fun k hk hmk ↦ mem_beyond.mpr ⟨hk, hmk⟩

/-- The part of a member above a stem is a member. -/
theorem tail_mem (hs : s ∈ finSeqs ZFSet.omega) (hi : Node ∅ ZFSet.omega s) (hA : A ∈ H) :
    tail s A ∈ H := by
  obtain ⟨m, hm, h⟩ := exists_above hs hi
  have ho := (hH.inf A hA).1
  exact hH.of_beyond hA (Mathias.tail_mem (trans (finSeqs_mem_of_mem omega_mem) hs)
    (hH.trans_mem hA)) (fun _ h ↦ ho (tail_subset _ _ h)) hm fun k hk hmk ↦
      mem_tail.mpr ⟨hk, h.mono hmk (ho hk)⟩

end Coideal

/-- A Mathias condition whose infinite part belongs to `H`. -/
structure HCond (N : Set ZFSet.{u}) (H s A : ZFSet.{u}) : Prop extends Cond N s A where
  /-- The infinite part belongs to the coideal. -/
  part : A ∈ H

variable (hH : Coideal N H)

include hH in
/-- Shrinking the infinite part of a condition inside the coideal. -/
theorem HCond.shrink (h : HCond N H s A) (hX : X ∈ H) (hXA : X ⊆ A) : HCond N H s X :=
  ⟨h.toCond.shrink (hH.trans_mem hX) (hH.inf X hX) hXA, hX⟩

include hH in
/-- The part of a condition above a node. -/
theorem HCond.node (h : HCond N H s A) (ht : Node s A t) : HCond N H t (tail t A) :=
  ⟨h.toCond.node ht, hH.tail_mem (ht.seq h.seq h.inf.1) (h.incr.trans ht h.inf.1) h.part⟩

/-- One step of a fusion: from the number `n` on, the requirements at the nodes with terms at most
`n` are met. -/
def HStep (s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) (n X Y : ZFSet.{u}) : Prop :=
  Y ⊆ X ∧ (∀ k ∈ Y, n ∈ k) ∧ ∀ t ∈ nodes s A, (∀ v ∈ ran t, v = n ∨ v ∈ n) → R t Y

/-- The relation `HStep` is definable for a definable family of relations. -/
theorem definable_hStep (h : Cond N s A) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 N R) : Definable3 N (fun n X Y ↦ HStep s A (R n) n X Y) := by
  have hT : IsTransitiveClass N := trans
  refine ((PureDelta0.subset 2 1).toDefinablePred.and
    ((PureDelta0.ball 2 (PureDelta0.mem 1 0)).toDefinablePred.and
      (DefinablePred.ball_const hT (nodes_mem h) ((PureDelta0.ball_ran 0
        ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).toDefinablePred.imp
          (hR.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)))))).of_iff fun _ _ ↦ Iff.rfl

/-- A property of conditions is hereditary if it passes to smaller infinite parts. -/
def HHereditary (N : Set ZFSet.{u}) (H s A : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X Y, Node s A t → HCond N H t X → HCond N H t Y → X ⊆ A → Y ⊆ X → R t X → R t Y

omit [TransitiveModel N] in
/-- The condition above a node whose terms are at most `n`. -/
theorem HCond.of_low (h : HCond N H s A) (ht : Node s A t) {n : ZFSet.{u}}
    (hn : ∀ v ∈ ran t, v = n ∨ v ∈ n) (hX : HCond N H s X) (hXn : ∀ k ∈ X, n ∈ k) :
    HCond N H t X := by
  refine ⟨⟨ht.seq h.seq h.inf.1, h.incr.trans ht h.inf.1, hX.mem, hX.inf, fun k hk v hv ↦ ?_⟩,
    hX.part⟩
  rcases hn v hv with rfl | hv
  · exact hXn k hk
  · exact mem_trans_of_mem_omega (hX.inf.1 hk) hv (hXn k hk)

section Fusion

include hH

/-- Finitely many requirements are met at once, for increasing values of a parameter, by members
of a family `S` in which single requirements can be met. -/
theorem exists_hStep {ι : Type*} [Preorder ι] {S : ZFSet.{u}} (hSH : S ⊆ H) (h : HCond N H s A)
    {R : ι → ZFSet.{u} → ZFSet.{u} → Prop}
    (hm : ∀ i j t X, i ≤ j → Node s A t → R i t X → R j t X)
    (hs : ∀ i, HHereditary N H s A (R i)) (n : ℕ)
    (hb : ∀ X ∈ S, ∃ Y ∈ S, Y ⊆ X ∧ ∀ k ∈ Y, zfNat n ∈ k)
    (hd : ∀ i t X, Node s A t → (∀ v ∈ ran t, v = zfNat n ∨ v ∈ zfNat n) → HCond N H t X →
      X ∈ S → X ⊆ A → ∃ j ≥ i, ∃ Y ∈ S, Y ⊆ X ∧ R j t Y)
    (i : ι) (hX : X ∈ S) (hXA : X ⊆ A) :
    ∃ j ≥ i, ∃ Y ∈ S, HStep s A (R j) (zfNat n) X Y := by
  obtain ⟨Y₀, hY₀, hYX₀, hb₀⟩ := hb X hX
  have hlow {t} (ht : ∀ v ∈ ran t, v = zfNat n ∨ v ∈ zfNat n) : Above t (zfNat (n + 1)) :=
    fun v hv ↦ ZFSet.mem_insert_iff.mpr (ht v hv)
  have hcond {t Y} (ht : Node s A t) (ha : Above t (zfNat (n + 1))) (hY : Y ∈ S)
      (hs : Y ⊆ Y₀) : HCond N H t Y :=
    h.of_low ht (fun v hv ↦ ZFSet.mem_insert_iff.mp (ha v hv))
      (h.shrink hH (hSH hY) fun _ h ↦ hXA (hYX₀ (hs h))) fun k hk ↦ hb₀ k (hs hk)
  have key : ∀ U ⊆ {t | Node s A t ∧ Above t (zfNat (n + 1))}, U.Finite →
      ∃ j ≥ i, ∃ Y ∈ S, Y ⊆ Y₀ ∧ ∀ t ∈ U, R j t Y := by
    intro U hU hfin
    induction U, hfin using Set.Finite.induction_on with
    | empty => exact ⟨i, le_refl i, Y₀, hY₀, fun _ h ↦ h, by simp⟩
    | @insert t U _ _ ih =>
      obtain ⟨j, hj, Y, hY, hYs, hYR⟩ := ih fun _ h ↦ hU (.inr h)
      obtain ⟨ht, hta⟩ := hU (.inl rfl)
      have hYA : Y ⊆ A := fun _ h ↦ hXA (hYX₀ (hYs h))
      obtain ⟨j', hj', Z, hZ, hZY, hZR⟩ := hd j t Y ht
        (fun v hv ↦ ZFSet.mem_insert_iff.mp (hta v hv)) (hcond ht hta hY hYs) hY hYA
      refine ⟨j', hj.trans hj', Z, hZ, fun _ h ↦ hYs (hZY h), ?_⟩
      rintro w (rfl | hw)
      · exact hZR
      obtain ⟨hw', hwa⟩ := hU (.inr hw)
      exact hs _ _ _ _ hw' (hcond hw' hwa hY hYs)
        (hcond hw' hwa hZ fun _ h ↦ hYs (hZY h)) hYA hZY (hm _ _ _ _ hj' hw' (hYR w hw))
  obtain ⟨j, hj, Y, hY, hYs, hYR⟩ := key _ subset_rfl (finite_nodes s A (n + 1))
  exact ⟨j, hj, Y, hY, fun _ h ↦ hYX₀ (hYs h), fun k hk ↦ hb₀ k (hYs hk), fun t ht hv ↦
    hYR t ⟨(mem_nodes h.seq h.inf.1).mp ht, hlow hv⟩⟩

/-- The result of a fusion: the requirement with index `n` is met at all nodes with terms at most
`n`, beyond any member of `B` which is at least `n`. -/
def Fused (s B : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ n : ℕ, ∀ t, Node s B t → (∀ v ∈ ran t, v = zfNat n ∨ v ∈ zfNat n) →
    ∀ l ∈ B, zfNat n = l ∨ zfNat n ∈ l → R (zfNat n) t (beyond l B)

omit [TransitiveModel N] hH in
/-- At a node with last term `k` the requirement with index `k` is met. -/
theorem Fused.last {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (h : Fused s B R)
    (hB : B ⊆ ZFSet.omega) (ht : Node s B t) (hk : k ∈ B) (ha : Above t k) :
    R k (snoc t k) (tail (snoc t k) B) := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hB hk)
  rw [tail_snoc hB ha]
  refine h n _ (.step ht hk ha) (fun v hv ↦ ?_) _ hk (.inl rfl)
  obtain ⟨i, hi⟩ := mem_ran.mp hv
  rcases mem_snoc.mp hi with he | hi
  · exact .inl (ZFSet.pair_inj.mp he).2
  · exact .inr (ha v (mem_ran.mpr ⟨i, hi⟩))

/-- The diagonal intersection of a fusion sequence. -/
theorem fusion_of_hChain (h : HCond N H s A) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hs : ∀ n, HHereditary N H s A (R n)) {S : ZFSet.{u}} (hS : ∀ X ∈ S, X ∈ H ∧ X ⊆ A)
    {f : ZFSet.{u}} (hf : f ∈ N) (hff : ZFSet.IsFunc ZFSet.omega S f)
    (hstep : ∀ n : ℕ, HStep s A (R (zfNat n)) (zfNat n) (apply f (zfNat n))
      (apply f (zfNat (n + 1)))) :
    ∃ B, HCond N H s B ∧ B ⊆ apply f ∅ ∧ Fused s B R := by
  have hfn (n : ℕ) : apply f (zfNat n) ∈ H ∧ apply f (zfNat n) ⊆ A :=
    hS _ (apply_mem_codomain hff (zfNat_mem_omega n))
  obtain ⟨B, hB, hB0, hBd⟩ := hH.diag f hf
    ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (hS b hb).1⟩, hff.2⟩ fun n ↦ (hstep n).1
  have hBA : B ⊆ A := fun _ hk ↦ (hfn 0).2 (hB0 hk)
  have hBc := h.shrink hH hB hBA
  have hmono {i j : ℕ} (hij : i ≤ j) : apply f (zfNat j) ⊆ apply f (zfNat i) := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih ((hstep j).1 h)
  refine ⟨B, hBc, hB0, fun n t ht hlow l hl hnl ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hBc.inf.1 hl)
  have hnm : n ≤ m := hnl.elim (fun h ↦ (zfNat_injective h).le) fun h ↦ (zfNat_mem_iff.mp h).le
  have hnA := ht.mono hBA
  have hsub : beyond (zfNat m) B ⊆ apply f (zfNat (n + 1)) := fun k hk ↦ by
    obtain ⟨hk, hmk⟩ := mem_beyond.mp hk
    exact hmono (Nat.succ_le_succ hnm) (hBd m hl k hk hmk)
  have hcf := h.shrink hH (hfn (n + 1)).1 (hfn (n + 1)).2
  exact hs _ _ _ _ hnA (h.of_low hnA hlow hcf (hstep n).2.1)
    (h.of_low hnA hlow (h.shrink hH (hH.beyond_mem hB (zfNat_mem_omega m)) fun _ hk ↦
      hBA (beyond_subset hk)) fun k hk ↦ (hstep n).2.1 k (hsub hk)) (hfn (n + 1)).2 hsub
    ((hstep n).2.2 _ ((mem_nodes h.seq h.inf.1).mpr hnA) hlow)

/-- Fusion of open dense requirements on all sequences built from a condition. The requirement at
a node depends on its last term, and the requirements need only be met by members of a set `S`,
for conditions with infinite part in `S`. -/
theorem hFusion_within (h : HCond N H s A) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 N R) (hs : ∀ n, HHereditary N H s A (R n)) {S : ZFSet.{u}} (hSN : S ∈ N)
    (hSH : S ⊆ H) (hAS : A ∈ S)
    (hSb : ∀ X ∈ S, ∀ n ∈ ZFSet.omega, ∃ Y ∈ S, Y ⊆ X ∧ ∀ k ∈ Y, n ∈ k)
    (hd : ∀ n : ℕ, ∀ t X, Node s A t → HCond N H t X → X ∈ S → X ⊆ A →
      ∃ Y ∈ S, Y ⊆ X ∧ R (zfNat n) t Y) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧ Fused s B R := by
  have hAN := h.mem
  let S' := ZFSet.sep (· ⊆ A) S
  have hS' : S' ∈ N := sep_mem_of_definable (by zfdef) hSN
  have hS X : X ∈ S' ↔ X ∈ S ∧ X ⊆ A := ZFSet.mem_sep
  obtain ⟨f, hf, hf0, hstep⟩ := exists_omega_chain_of_step hS' ((hS A).mpr ⟨hAS, fun _ h ↦ h⟩)
    (definable_hStep h.toCond hR) fun n hn X hX ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨-, -, Y, hY, hstep⟩ := exists_hStep hH (ι := Unit) (S := S')
        (fun X hX ↦ hSH ((hS X).mp hX).1) h
        (R := fun _ ↦ R (zfNat n)) (fun _ _ _ _ _ _ h ↦ h) (fun _ ↦ hs _) n
        (fun X hX ↦ by
          obtain ⟨hXS, hXA⟩ := (hS X).mp hX
          obtain ⟨Y, hY, hYX, h⟩ := hSb X hXS _ (zfNat_mem_omega n)
          exact ⟨Y, (hS _).mpr ⟨hY, fun _ h ↦ hXA (hYX h)⟩, hYX, h⟩)
        (fun _ t X ht _ hX hXS hXA ↦ by
          obtain ⟨Y, hY, hYX, hYR⟩ := hd n t X ht hX ((hS X).mp hXS).1 hXA
          exact ⟨(), le_refl _, Y, (hS Y).mpr ⟨hY, fun _ h ↦ hXA (hYX h)⟩, hYX, hYR⟩)
        () hX ((hS X).mp hX).2
      exact ⟨Y, hY, hstep⟩
  obtain ⟨hfN, hff⟩ := (mem_funsIn omega_mem hS').mp hf
  obtain ⟨B, hB, hB0, hBR⟩ := fusion_of_hChain hH h hs
    (fun X hX ↦ ⟨hSH ((hS X).mp hX).1, ((hS X).mp hX).2⟩) hfN hff hstep
  exact ⟨B, hB, hf0 ▸ hB0, hBR⟩

/-- Fusion of open dense requirements on all sequences built from a condition. The requirements
need only be met by members of a set `S`, for conditions with infinite part in `S`. -/
theorem hFusion_in (h : HCond N H s A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : HHereditary N H s A R) {S : ZFSet.{u}} (hSN : S ∈ N) (hSH : S ⊆ H) (hAS : A ∈ S)
    (hSb : ∀ X ∈ S, ∀ n ∈ ZFSet.omega, ∃ Y ∈ S, Y ⊆ X ∧ ∀ k ∈ Y, n ∈ k)
    (hd : ∀ t, ∀ X ∈ S, Node s A t → HCond N H t X → X ⊆ A → ∃ Y ∈ S, Y ⊆ X ∧ R t Y) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧ ∀ t, Node s B t → R t (tail t B) := by
  obtain ⟨X, hXS, hXA, h0⟩ := hd s A hAS .base h fun _ h ↦ h
  have hX := h.shrink hH (hSH hXS) hXA
  obtain ⟨B, hB, hBX, hBR⟩ := hFusion_within hH hX (R := fun _ ↦ R)
    ((hR.reindex (· + 1)).of_iff fun _ _ ↦ Iff.rfl)
    (fun _ t Y Z ht hY hZ hYX ↦ hs t Y Z (ht.mono hXA) hY hZ fun _ h ↦ hXA (hYX h))
    hSN hSH hXS hSb fun _ t Y ht hY hYS hYX ↦ hd t Y hYS (ht.mono hXA) hY fun _ h ↦ hXA (hYX h)
  refine ⟨B, hB, fun _ h ↦ hXA (hBX h), fun t ht ↦ ?_⟩
  cases ht with
  | base =>
    rw [hB.toCond.tail_eq]
    exact hs s X B .base hX hB hXA hBX h0
  | step ht hk ha => exact hBR.last hB.inf.1 ht hk ha

/-- Large members of a member of the coideal form a member of the coideal. -/
theorem exists_mem_beyond (hX : X ∈ H) (hm : m ∈ ZFSet.omega) :
    ∃ Y ∈ H, Y ⊆ X ∧ ∀ k ∈ Y, m ∈ k :=
  ⟨_, hH.beyond_mem hX hm, beyond_subset, fun _ hk ↦ (mem_beyond.mp hk).2⟩

/-- Fusion of open dense requirements on all sequences built from a condition. The requirement at
a node depends on its last term. -/
theorem hFusion_indexed (h : HCond N H s A) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 N R) (hs : ∀ n, HHereditary N H s A (R n))
    (hd : ∀ n : ℕ, ∀ t X, Node s A t → HCond N H t X → X ⊆ A →
      ∃ Y, HCond N H t Y ∧ Y ⊆ X ∧ R (zfNat n) t Y) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧ Fused s B R :=
  hFusion_within hH h hR hs hH.mem (fun _ h ↦ h) h.part (fun _ hX _ hm ↦ exists_mem_beyond hH hX hm)
    fun n t X ht hX _ hXA ↦ let ⟨Y, hY, h⟩ := hd n t X ht hX hXA; ⟨Y, hY.part, h⟩

/-- Fusion of open dense requirements on all sequences built from a condition. -/
theorem hFusion (h : HCond N H s A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : HHereditary N H s A R)
    (hd : ∀ t X, Node s A t → HCond N H t X → X ⊆ A → ∃ Y, HCond N H t Y ∧ Y ⊆ X ∧ R t Y) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧ ∀ t, Node s B t → R t (tail t B) :=
  hFusion_in hH h hR hs hH.mem (fun _ h ↦ h) h.part (fun _ hX _ hm ↦ exists_mem_beyond hH hX hm)
    fun t X _ ht hX hXA ↦ let ⟨Y, hY, h⟩ := hd t X ht hX hXA; ⟨Y, hY.part, h⟩

end Fusion

/-! ### The poset -/

/-- A bounded description of the conditions with infinite part in `H`. -/
def HCodeOn (H p F w : ZFSet.{u}) : Prop :=
  ∃ s ∈ F, CodeOn p s w ∧ ∃ A ∈ H, (∀ k ∈ A, snoc s k ∈ p) ∧ ∀ k ∈ w, snoc s k ∈ p → k ∈ A

/-- The relation `HCodeOn` is given by a bounded formula. -/
theorem delta0_hCodeOn (H p F w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    HCodeOn (ρ H) (ρ p) (ρ F) (ρ w)) :=
  .bex F ((delta0_codeOn (p + 1) 0 (w + 1)).and (.bex (H + 1)
    ((PureDelta0.ball 0 (PureDelta0.snoc_mem (p + 3) 2 0)).and
      (PureDelta0.ball (w + 2) ((PureDelta0.snoc_mem (p + 3) 2 0).imp (PureDelta0.mem 0 1))))))

/-- The bounded formula describes the conditions with infinite part in `H`. -/
theorem hCodeOn_iff (hHo : ∀ A ∈ H, A ⊆ ZFSet.omega) (hp : p ∈ N) :
    HCodeOn H p (finSeqs ZFSet.omega) ZFSet.omega ↔ ∃ s A, HCond N H s A ∧ p = code s A := by
  constructor
  · rintro ⟨s, hs, hc, B, hB, h1, h2⟩
    obtain ⟨A, hA, rfl⟩ := (codeOn_iff hp hs).mp hc
    have hAB : A = B := ZFSet.ext fun k ↦
      ⟨fun hk ↦ h2 k (hA.inf.1 hk) ((snoc_mem_code hs hA.inf.1 (hA.inf.1 hk)).mpr hk),
        fun hk ↦ (snoc_mem_code hs hA.inf.1 (hHo B hB hk)).mp (h1 k hk)⟩
    exact ⟨s, A, ⟨hA, hAB ▸ hB⟩, rfl⟩
  · rintro ⟨s, A, h, rfl⟩
    exact ⟨s, h.seq, (codeOn_iff hp h.seq).mpr ⟨A, h.toCond, rfl⟩, A, h.part,
      fun k hk ↦ (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk,
      fun k hk h' ↦ (snoc_mem_code h.seq h.inf.1 hk).mp h'⟩

/-- The conditions of the poset. -/
noncomputable def coidealP (N : Set ZFSet.{u}) [TransitiveModel N] (H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ HCodeOn H p (finSeqs ZFSet.omega) ZFSet.omega) (mathiasP N)

include hH in
/-- The conditions are the codes of pairs of a stem and a member of the coideal. -/
theorem mem_coidealP : p ∈ coidealP N H ↔ ∃ s A, HCond N H s A ∧ p = code s A := by
  have ho A (hA : A ∈ H) := (hH.inf A hA).1
  refine ZFSet.mem_sep.trans ⟨fun ⟨hp, h⟩ ↦ (hCodeOn_iff ho (trans mathiasP_mem hp)).mp h, ?_⟩
  rintro ⟨s, A, h, rfl⟩
  have hp := code_mem_P h.toCond
  exact ⟨hp, (hCodeOn_iff ho (trans mathiasP_mem hp)).mpr ⟨s, A, h, rfl⟩⟩

/-- The set of conditions belongs to the model. -/
theorem coidealP_mem (hH : H ∈ N) : coidealP N H ∈ N :=
  sep_mem_of_definable ((((delta0_hCodeOn 0 3 1 2).toDefinablePred.spec hH).spec
    (finSeqs_mem_of_mem omega_mem)).spec omega_mem |>.of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]) mathiasP_mem

/-- Mathias forcing relative to a selective coideal. -/
noncomputable def coidealPoset (hH : Coideal N H) : ForcingPoset N :=
  (mathiasPoset N).restrictTo (coidealP N H) (coidealP_mem hH.mem) ZFSet.sep_subset
    ((mem_coidealP hH).mpr ⟨_, _, ⟨cond_top, hH.top⟩, rfl⟩)

/-- The order is that of Mathias forcing. -/
theorem coidealPoset_le : (coidealPoset hH).Le q p ↔
    q ∈ (coidealPoset hH).P ∧ p ∈ (coidealPoset hH).P ∧ (mathiasPoset N).Le q p :=
  ForcingPoset.restrictTo_le_iff

/-- The code of a condition belongs to the poset. -/
theorem HCond.mem_P (h : HCond N H s A) : code s A ∈ (coidealPoset hH).P :=
  (mem_coidealP hH).mpr ⟨s, A, h, rfl⟩

/-- A node with a smaller infinite set gives a stronger condition. -/
theorem HCond.le (h : HCond N H s A) (h' : HCond N H t X) (hn : Node s A t) (hs : X ⊆ A) :
    (coidealPoset hH).Le (code t X) (code s A) :=
  (coidealPoset_le hH).mpr ⟨h'.mem_P hH, h.mem_P hH, code_le_code h.toCond h'.toCond hn hs⟩

/-- The conditions below a given condition. -/
theorem HCond.of_le (h : HCond N H s A) (hq : (coidealPoset hH).Le q (code s A)) :
    ∃ t X, HCond N H t X ∧ q = code t X ∧ Node s A t ∧ X ⊆ A := by
  obtain ⟨hqP, -, hle⟩ := (coidealPoset_le hH).mp hq
  obtain ⟨t, X, hX, rfl⟩ := (mem_coidealP hH).mp hqP
  exact ⟨t, X, hX, rfl, (code_le_code_iff h.toCond hX.toCond).mp hle⟩

omit [TransitiveModel N] in
include hH in
/-- The code of a condition determines its stem and its infinite part. -/
theorem HCond.eq_of_code (h : HCond N H s A) (ht : t ∈ finSeqs ZFSet.omega) (hB : B ∈ H)
    (he : code t B = code s A) : s = t ∧ A = B := by
  have hBo := (hH.inf B hB).1
  have hA {k} (hk : k ∈ A) := (snoc_mem_code h.seq h.inf.1 (h.inf.1 hk)).mpr hk
  obtain ⟨k, hk⟩ := nonempty_of_inf h.inf
  obtain ⟨l, hl, hkl⟩ := (mem_code ht hBo).mp (he ▸ hA hk)
  obtain rfl := snoc_stem_inj h.seq ht (h.inf.1 hk) (hBo hl) hkl
  exact ⟨rfl, ZFSet.ext fun k ↦ ⟨fun hk ↦ (snoc_mem_code ht hBo (h.inf.1 hk)).mp (he ▸ hA hk),
    fun hk ↦ (snoc_mem_code ht h.inf.1 (hBo hk)).mp
      (he ▸ (snoc_mem_code ht hBo (hBo hk)).mpr hk)⟩⟩

/-- Shrinking the infinite set gives a stronger condition. -/
theorem HCond.le_shrink (h : HCond N H s A) (hB : HCond N H s B) (hs : B ⊆ A) :
    (coidealPoset hH).Le (code s B) (code s A) := h.le hH hB .base hs

end TopologyByExample.Forcing.Mathias
