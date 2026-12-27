/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallExceptions
public import TopologyByExample.OpenProblems.Resolved.Modification
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic

/-!
# One step in a tower of modifications

The tower is realized by closed subsets of the product of a space `D` and a sequence of compacta
`P n`. The points of the `n`-th stage have fixed coordinates from the index `n` on. The next stage
is the modification of a given stage along a closed zero-dimensional set, for a map to `P n` which
extends a prescribed partial map.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Modification

open Cocycle NbhdExtensor

variable {D : Type} {P : ℕ → Type}

variable (D P) in
/-- The space which contains the tower. -/
abbrev Amb : Type := D × ((n : ℕ) → P n)

/-- Replace the coordinates from the index `n` on by fixed points. -/
def cut (o : ∀ n, P n) (n : ℕ) (h : Amb D P) : Amb D P :=
  (h.1, fun k ↦ if k < n then h.2 k else o k)

theorem cut_cut (o : ∀ n, P n) {m n : ℕ} (hmn : m ≤ n) (h : Amb D P) :
    cut o m (cut o n h) = cut o m h := by
  refine Prod.ext rfl (funext fun k ↦ ?_)
  by_cases hk : k < m
  · simp [cut, hk, hk.trans_le hmn]
  · simp [cut, hk]

variable [TopologicalSpace D] [∀ n, TopologicalSpace (P n)]

theorem continuous_cut (o : ∀ n, P n) (n : ℕ) : Continuous (cut (D := D) o n) := by
  refine continuous_fst.prodMk (continuous_pi fun k ↦ ?_)
  by_cases hk : k < n
  · simp only [hk, ite_true]
    exact (continuous_apply k).comp continuous_snd
  · simp only [hk, ite_false]
    exact continuous_const

/-- A stage of the tower. -/
structure IsStage (o : ∀ n, P n) (n : ℕ) (S : Set (Amb D P)) : Prop where
  isClosed : IsClosed S
  small : SmallInductiveDimLe 2 S
  cut_eq : ∀ h ∈ S, cut o n h = h

/-- The conditions on the compacta which are inserted. -/
structure IsFibre (L : Type) [TopologicalSpace L] : Prop where
  nbhdExt : NbhdExt L
  curveExt : CurveExt L
  small : SmallInductiveDimLe 2 L
  connected : ConnectedSpace L

/-- The graph of a map outside an exceptional set, with the full fibres over this set. -/
theorem isClosed_modification {X L : Type} [TopologicalSpace X] [TopologicalSpace L] [T2Space L]
    {C : Set X} (hC : IsClosed C) {g : X → L} (hg : ContinuousOn g Cᶜ) :
    IsClosed {p : X × L | p.1 ∈ C ∨ p.2 = g p.1} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨x, l⟩ hx
  obtain ⟨hxC, hl⟩ := not_or.1 hx
  have h1 : Tendsto (fun p : X × L ↦ g p.1) (𝓝 (x, l)) (𝓝 (g x)) :=
    (hg.continuousAt (hC.isOpen_compl.mem_nhds hxC)).tendsto.comp continuousAt_fst
  have h2 : Tendsto (fun p : X × L ↦ p.2) (𝓝 (x, l)) (𝓝 l) := continuousAt_snd
  have h3 : ∀ᶠ p : X × L in 𝓝 (x, l), (p.2, g p.1) ∈ (diagonal L)ᶜ :=
    (h2.prodMk_nhds h1).eventually (isClosed_diagonal.isOpen_compl.mem_nhds hl)
  filter_upwards [h3,
    continuousAt_fst (hC.isOpen_compl.mem_nhds hxC)] with p hp hp'
  exact not_or.2 ⟨hp', hp⟩

variable [CompactSpace D] [MetrizableSpace D] [∀ n, CompactSpace (P n)]
  [∀ n, MetrizableSpace (P n)]

/-- The next stage. -/
theorem exists_next {o : ∀ n, P n} {n : ℕ} (hP : IsFibre (P n)) {S : Set (Amb D P)}
    (hS : IsStage o n S) {B : Set (Amb D P)} (hB : IsClosed B) {f : Amb D P → P n}
    (hf : ContinuousOn f B) :
    ∃ S' : Set (Amb D P), IsStage o (n + 1) S' ∧ (∀ h ∈ S', cut o n h ∈ S) ∧
      (∀ h ∈ S', cut o n h ∈ B → h.2 n = f (cut o n h)) ∧
      (∀ x ∈ S, IsConnected {h | h ∈ S' ∧ cut o n h = x}) ∧
      ∀ (A : Type) [AddCommGroup A], Acyclic A S → Acyclic A (P n) → Acyclic A S' := by
  classical
  have := hP.connected
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isClosed.isCompact
  let _ : MetricSpace S := metrizableSpaceMetric S
  have hfB : ContinuousOn (fun x : S ↦ f x.val) ((↑) ⁻¹' B) :=
    hf.comp continuous_subtypeVal.continuousOn fun _ hx ↦ hx
  obtain ⟨C, g, hC, hC0, hCB, hg, hgf⟩ := exists_small_exception hS.small hP.nbhdExt hP.curveExt
    (hB.preimage continuous_subtypeVal) hfB
  let M : Set (S × P n) := {p | p.1 ∈ C ∨ p.2 = g p.1}
  have hM : IsClosed M := isClosed_modification hC hg
  let e : S × P n → Amb D P := fun p ↦ (p.1.val.1, Function.update p.1.val.2 n p.2)
  have he : Continuous e := by
    refine (continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)).prodMk ?_
    exact (continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)).update n
      continuous_snd
  have hcute : ∀ p, cut o n (e p) = p.1.val := by
    intro p
    have h : cut o n (e p) = cut o n p.1.val := ?_
    · exact h.trans (hS.cut_eq _ p.1.property)
    refine Prod.ext rfl (funext fun k ↦ ?_)
    by_cases hk : k < n
    · simp [cut, e, hk, hk.ne]
    · simp [cut, hk]
  have hcute' : ∀ p, cut o (n + 1) (e p) = e p := by
    intro p
    refine Prod.ext rfl (funext fun k ↦ ?_)
    by_cases hk : k < n + 1
    · simp only [cut, hk, ite_true]
    · have h1 := congrFun (congrArg Prod.snd (hS.cut_eq _ p.1.property)) k
      have hk' : ¬ k < n := by omega
      have hk'' : k ≠ n := by omega
      simp only [cut, hk', ite_false] at h1
      simp [cut, e, hk'', h1]
  have heq : ∀ p, (e p).2 n = p.2 := fun p ↦ by simp [e]
  let S' : Set (Amb D P) := e '' M
  have hS'c : IsClosed S' := (hM.isCompact.image he).isClosed
  have hS'S : ∀ h ∈ S', cut o n h ∈ S := by
    rintro _ ⟨p, -, rfl⟩
    rw [hcute]
    exact p.1.property
  have hS'M : ∀ h (hh : h ∈ S'), (⟨cut o n h, hS'S h hh⟩, h.2 n) ∈ M ∧
      e (⟨cut o n h, hS'S h hh⟩, h.2 n) = h := by
    rintro _ ⟨p, hp, rfl⟩
    have h1 : ((⟨cut o n (e p), hS'S _ ⟨p, hp, rfl⟩⟩, (e p).2 n) : S × P n) = p :=
      Prod.ext (Subtype.ext (hcute p)) (heq p)
    rw [h1]
    exact ⟨hp, rfl⟩
  have : CompactSpace S' := isCompact_iff_compactSpace.1 hS'c.isCompact
  let p : S' → S := fun h ↦ ⟨cut o n h.val, hS'S _ h.property⟩
  let q : S' → P n := fun h ↦ h.val.2 n
  have hp : Continuous p := ((continuous_cut o n).comp continuous_subtypeVal).subtype_mk _
  have hq : Continuous q := (continuous_apply n).comp (continuous_snd.comp continuous_subtypeVal)
  have hpM : ∀ z, p z ∈ C ∨ q z = g (p z) := fun z ↦ (hS'M _ z.property).1
  have hpq : ∀ z z', p z = p z' → q z = q z' → z = z' := fun z z' h h' ↦ by
    refine Subtype.ext ((hS'M _ z.property).2.symm.trans (Eq.trans ?_ (hS'M _ z'.property).2))
    exact congrArg e (Prod.ext h h')
  have hpC : ∀ z z', p z = p z' → p z ∉ C → z = z' := fun z z' h h' ↦
    hpq z z' h (((hpM z).resolve_left h').trans
      ((congrArg g h).trans ((hpM z').resolve_left (h ▸ h')).symm))
  -- the points over a given point
  let j : (x : S) → {l : P n // (x, l) ∈ M} → S' := fun x l ↦ ⟨e (x, l.val), _, l.property, rfl⟩
  have hj : ∀ x, Continuous (j x) := fun x ↦
    (he.comp (continuous_const.prodMk continuous_subtypeVal)).subtype_mk _
  have hpj : ∀ x l, p (j x l) = x := fun x l ↦ Subtype.ext (hcute _)
  have hqj : ∀ x l, q (j x l) = l.val := fun x l ↦ heq _
  have hjr : ∀ x, range (j x) = p ⁻¹' {x} := fun x ↦ by
    refine Subset.antisymm (range_subset_iff.2 fun l ↦ hpj x l) fun z hz ↦ ?_
    have hz' : p z = x := hz
    refine ⟨⟨q z, by rw [← hz']; exact hpM z⟩, hpq _ _ ?_ (hqj _ _)⟩
    rw [hpj, hz']
  refine ⟨S', ⟨hS'c, ?_, ?_⟩, hS'S, ?_, ?_, ?_⟩
  · exact small_modification hS.small hP.small hC hC0 hp hq hpq hpC
  · rintro _ ⟨p, -, rfl⟩
    exact hcute' p
  · intro h hh hhB
    have h1 : p ⟨h, hh⟩ ∉ C := fun h' ↦ disjoint_left.1 hCB h' hhB
    exact ((hpM ⟨h, hh⟩).resolve_left h1).trans (hgf hhB)
  · intro x hx
    have h1 : {h | h ∈ S' ∧ cut o n h = x} = range fun l ↦ (j ⟨x, hx⟩ l).val := by
      ext h
      constructor
      · rintro ⟨hh, hx'⟩
        have : (⟨h, hh⟩ : S') ∈ p ⁻¹' {⟨x, hx⟩} := Subtype.ext hx'
        rw [← hjr] at this
        obtain ⟨l, hl⟩ := this
        exact ⟨l, congrArg Subtype.val hl⟩
      · rintro ⟨l, rfl⟩
        exact ⟨(j _ l).property, congrArg Subtype.val (hpj ⟨x, hx⟩ l)⟩
    rw [h1]
    by_cases hxC : (⟨x, hx⟩ : S) ∈ C
    · have : range (fun l ↦ (j ⟨x, hx⟩ l).val) = range fun l : P n ↦ e (⟨x, hx⟩, l) := by
        ext h
        exact ⟨fun ⟨l, hl⟩ ↦ ⟨l.val, hl⟩, fun ⟨l, hl⟩ ↦ ⟨⟨l, Or.inl hxC⟩, hl⟩⟩
      rw [this]
      exact isConnected_range (he.comp (by fun_prop))
    · have : range (fun l ↦ (j ⟨x, hx⟩ l).val) = {e (⟨x, hx⟩, g ⟨x, hx⟩)} := by
        ext h
        constructor
        · rintro ⟨l, rfl⟩
          exact congrArg (fun l ↦ e (⟨x, hx⟩, l)) (l.property.resolve_left hxC)
        · rintro rfl
          exact ⟨⟨_, Or.inr rfl⟩, rfl⟩
      rw [this]
      exact isConnected_singleton
  · intro A _ hAS hAP
    refine acyclic_of_fibres hp hp.isClosedMap (fun x ↦ ?_) hAS fun x ↦ ?_
    · exact ⟨j x ⟨g x, Or.inr rfl⟩, hpj _ _⟩
    · by_cases hxC : x ∈ C
      · refine ⟨P n, inferInstance, fun l ↦ j x ⟨l, Or.inl hxC⟩, q,
          (hj x).comp (by fun_prop), hq, fun l ↦ hqj _ _, ?_, inferInstance, hAP⟩
        rw [← hjr]
        ext z
        exact ⟨fun ⟨l, hl⟩ ↦ ⟨_, hl⟩, fun ⟨l, hl⟩ ↦ ⟨l.val, hl⟩⟩
      · refine ⟨Unit, inferInstance, fun _ ↦ j x ⟨g x, Or.inr rfl⟩, fun _ ↦ (),
          continuous_const, continuous_const, fun _ ↦ rfl, ?_, inferInstance, acyclic_unit⟩
        rw [← hjr]
        ext z
        refine ⟨fun ⟨l, hl⟩ ↦ ⟨_, hl⟩, fun ⟨l, hl⟩ ↦ ⟨(), Eq.trans ?_ hl⟩⟩
        exact congrArg (j x) (Subtype.ext (l.property.resolve_left hxC).symm)

end TopologyByExample.OpenProblems.Resolved.Modification
