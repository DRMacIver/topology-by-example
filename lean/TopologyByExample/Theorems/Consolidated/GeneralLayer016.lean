/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer016`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0276/Incomparable.lean
section _Consolidated_001

/-!
# Finitely many Rudin–Keisler incomparable OK ultrafilters

For every `n` we build `n` OK ultrafilters `u 0, …, u (n-1)` on a countable set, none of which is an
image of another: `(u j).map f ≠ u i` for all `i ≠ j` and all maps `f`. Simon proved much more
(continuum-to-the-continuum many pairwise Rudin–Keisler incomparable `ℵ₁`-OK points, in
P. Simon, *Applications of independent linked families*, 1985, which we have not read); the finite
statement suffices for embedding finite partial orders, as in Poliakov and Saveliev, *On embedding
of partially ordered sets in (βω, ≤RK)*, arXiv:2511.19354 (preprint), Theorem 3.

The construction runs Kunen's linked-family recursion (as formalised in
`TopologyByExample.Theorems.LinkedFilterRecursion`) for `n` filters simultaneously, through the
multi-filter recursion of `MultiRecursion`. Besides the OK requirements of each coordinate, a
requirement `(f, i, j)` with `i ≠ j` is met as follows (our own argument). Take an unused column
`y` and two rows `x₁ ≠ x₂`; the matrix sets `S₁ = A x₁ y 1` and `S₂ = A x₂ y 1` can each be added
to the `i`-th filter, and `S₁ ∩ S₂` is finite. Decide `f⁻¹ S₁` in the `j`-th filter: if its
complement can be added, add `S₁` to the `i`-th filter and the complement to the `j`-th one.
Otherwise add `f⁻¹ S₁` and decide `f⁻¹ S₂` likewise; if `f⁻¹ S₂` must be added as well, the
`j`-th filter contains the preimage of the finite set `S₁ ∩ S₂`, so the image of the eventual
ultrafilter is principal and differs from the free `i`-th ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters

variable {ι α : Type}

/-- A pair of filters witnesses that the image of the second along `f` differs from the first. -/
def KillHandled (f : α → α) (F G : Filter α) : Prop :=
  (∃ S, S ∈ F ∧ (f ⁻¹' S)ᶜ ∈ G) ∨ ∃ s : Set α, s.Finite ∧ f ⁻¹' s ∈ G

/-- Being killed survives strengthening both filters. -/
theorem KillHandled.mono {f : α → α} {F G F' G' : Filter α} (h : KillHandled f F G)
    (hF : F' ≤ F) (hG : G' ≤ G) : KillHandled f F' G' := by
  rcases h with ⟨S, hS, hS'⟩ | ⟨s, hs, hs'⟩
  · exact Or.inl ⟨S, hF hS, hG hS'⟩
  · exact Or.inr ⟨s, hs, hG hs'⟩

/-- A one-column, one-row pattern of degree one. -/
def cell (x y : ι) : Pattern ι :=
  ⟨{y}, fun _ ↦ {x}, fun _ ↦ 1, fun _ _ ↦ by simp⟩

/-- The realization of a one-cell pattern is the matrix entry. -/
theorem cell_realization (A : ι → ι → ℕ → Set α) (x y : ι) :
    (cell x y).realization A = A x y 1 := by
  ext z
  simp only [Pattern.realization, cell, Finset.mem_singleton, forall_eq, ofPred_mem_eq]

/-- Removing finitely many columns in two rounds. -/
theorem diff_diff_finset [DecidableEq ι] (K : Set ι) (D₁ D₂ : Finset ι) :
    (K \ (D₁ : Set ι)) \ (D₂ : Set ι) = K \ ((D₁ ∪ D₂ : Finset ι) : Set ι) := by
  rw [Finset.coe_union, sdiff_sdiff]

/-- A requirement `(f, i, j)` can be met at the cost of finitely many columns. -/
theorem Independent.kill {A : ι → ι → ℕ → Set α}
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {x₁ x₂ : ι} (hx : x₁ ≠ x₂) {F G : Filter α} {K : Set ι} (hF : Independent A F K)
    (hG : Independent A G K) {y : ι} (hy : y ∈ K) (f : α → α) :
    ∃ F' G' : Filter α, ∃ D : Finset ι, F' ≤ F ∧ G' ≤ G ∧ (D : Set ι) ⊆ K ∧
      Independent A F' (K \ D) ∧ Independent A G' (K \ D) ∧ KillHandled f F' G' := by
  classical
  have hcell (x : ι) : Independent A (F ⊓ 𝓟 (A x y 1)) (K \ {y}) := by
    have h := hF.extend_pattern (cell x y) (by simpa [cell] using hy)
    rw [cell_realization] at h
    simpa only [cell, Finset.coe_singleton] using h
  have hinter : (A x₁ y 1 ∩ A x₂ y 1).Finite := by
    apply (hfinite y 1 {x₁, x₂} (by simp [hx])).subset
    intro z hz
    simp only [Finset.mem_insert, Finset.mem_singleton, mem_iInter]
    rintro x (rfl | rfl)
    · exact hz.1
    · exact hz.2
  have hsub (D : Finset ι) : K \ ((insert y D : Finset ι) : Set ι) ⊆ K \ {y} := by
    intro z hz
    exact ⟨hz.1, fun h ↦ hz.2 (by simp [show z = y from h])⟩
  have hsub' (D : Finset ι) : K \ ((insert y D : Finset ι) : Set ι) ⊆ K \ D := by
    intro z hz
    exact ⟨hz.1, fun h ↦ hz.2 (Finset.mem_insert_of_mem h)⟩
  have hins {D : Finset ι} (hD : (D : Set ι) ⊆ K) : ((insert y D : Finset ι) : Set ι) ⊆ K := by
    rw [Finset.coe_insert]
    exact insert_subset hy hD
  obtain ⟨G₁, D₁, hG₁G, hD₁K, hG₁, h₁⟩ := hG.decide (f ⁻¹' A x₁ y 1)
  rcases h₁ with h₁ | h₁
  · obtain ⟨G₂, D₂, hG₂G₁, hD₂K, hG₂, h₂⟩ := hG₁.decide (f ⁻¹' A x₂ y 1)
    have hD : ((D₁ ∪ D₂ : Finset ι) : Set ι) ⊆ K := by
      rw [Finset.coe_union]
      exact union_subset hD₁K fun z hz ↦ (hD₂K hz).1
    rw [diff_diff_finset] at hG₂
    rcases h₂ with h₂ | h₂
    · refine ⟨F, G₂, D₁ ∪ D₂, le_rfl, hG₂G₁.trans hG₁G, hD, hF.restrict sdiff_subset, hG₂,
        Or.inr ⟨_, hinter, ?_⟩⟩
      rw [preimage_inter]
      exact inter_mem (hG₂G₁ h₁) h₂
    · refine ⟨F ⊓ 𝓟 (A x₂ y 1), G₂, insert y (D₁ ∪ D₂), inf_le_left, hG₂G₁.trans hG₁G,
        hins hD, (hcell x₂).restrict (hsub _), hG₂.restrict (hsub' _),
        Or.inl ⟨_, mem_inf_of_right (mem_principal_self _), h₂⟩⟩
  · exact ⟨F ⊓ 𝓟 (A x₁ y 1), G₁, insert y D₁, inf_le_left, hG₁G, hins hD₁K,
      (hcell x₁).restrict (hsub _), hG₁.restrict (hsub' _),
      Or.inl ⟨_, mem_inf_of_right (mem_principal_self _), h₁⟩⟩

/-- The requirements: an OK requirement for one coordinate, or a pair of coordinates and a map. -/
abbrev Req (n : ℕ) (α : Type) : Type :=
  Option ((Fin n × (ℕ → Set α)) ⊕ ((α → α) × Fin n × Fin n))

/-- When a family of filters has handled a requirement. -/
def ReqHandled (ι : Type) {n : ℕ} : Req n α → (Fin n → Filter α) → Prop
  | none, _ => True
  | some (Sum.inl (i, U)), F => SequenceHandled ι (F i) (decreasingSequence U)
  | some (Sum.inr (f, i, j)), F => i ≠ j → KillHandled f (F i) (F j)

/-- Handling survives strengthening every coordinate. -/
theorem ReqHandled.mono {n : ℕ} (r : Req n α) (F G : Fin n → Filter α)
    (h : ReqHandled ι r F) (hGF : ∀ k, G k ≤ F k) : ReqHandled ι r G := by
  rcases r with _ | (⟨i, U⟩ | ⟨f, i, j⟩)
  · trivial
  · exact SequenceHandled.mono h (hGF i)
  · exact fun hij ↦ (h hij).mono (hGF i) (hGF j)

/-- Each requirement can be handled at the cost of finitely many columns. -/
theorem reqStep {n : ℕ} {A : ι → ι → ℕ → Set α} (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    {x₁ x₂ : ι} (hx : x₁ ≠ x₂) (r : Req n α) (F : Fin n → Filter α) (K : Set ι)
    (hF : ∀ k, Independent A (F k) K) (hK : K.Nonempty) :
    ∃ G : Fin n → Filter α, ∃ D : Finset ι, (∀ k, G k ≤ F k) ∧ (D : Set ι) ⊆ K ∧
      (∀ k, Independent A (G k) (K \ D)) ∧ ReqHandled ι r G := by
  classical
  rcases r with _ | (⟨i, U⟩ | ⟨f, i, j⟩)
  · exact ⟨F, ∅, fun _ ↦ le_rfl, by simp, fun k ↦ by simpa using hF k, trivial⟩
  · obtain ⟨G', D, hG'F, hDK, hG', hU⟩ := (hF i).handleSequence hmono hfinite hK
      (decreasingSequence U) (decreasingSequence_antitone U)
    refine ⟨fun k ↦ if k = i then G' else F k, D, fun k ↦ ?_, hDK, fun k ↦ ?_, ?_⟩
    · by_cases hk : k = i
      · subst hk; simpa only [↓reduceIte] using hG'F
      · simp only [hk, ↓reduceIte, Std.le_refl]
    · by_cases hk : k = i
      · subst hk; simpa only [↓reduceIte] using hG'
      · simpa only [hk, ↓reduceIte] using (hF k).restrict sdiff_subset
    · simpa only [ReqHandled, ↓reduceIte] using hU
  · by_cases hij : i = j
    · exact ⟨F, ∅, fun _ ↦ le_rfl, by simp, fun k ↦ by simpa using hF k,
        fun h ↦ (h hij).elim⟩
    obtain ⟨y, hy⟩ := hK
    obtain ⟨F', G', D, hF'F, hG'G, hDK, hF', hG', hkill⟩ :=
      Independent.kill hfinite hx (hF i) (hF j) hy f
    refine ⟨fun k ↦ if k = i then F' else if k = j then G' else F k, D, fun k ↦ ?_, hDK,
      fun k ↦ ?_, fun _ ↦ ?_⟩
    · by_cases hk : k = i
      · subst hk; simpa only [↓reduceIte] using hF'F
      · by_cases hk' : k = j
        · subst hk'; simpa only [hk, ↓reduceIte] using hG'G
        · simp only [hk, ↓reduceIte, hk', Std.le_refl]
    · by_cases hk : k = i
      · subst hk; simpa only [↓reduceIte] using hF'
      · by_cases hk' : k = j
        · subst hk'; simpa only [hk, ↓reduceIte] using hG'
        · simpa only [hk, ↓reduceIte, hk'] using (hF k).restrict sdiff_subset
    · simpa only [↓reduceIte, Ne.symm hij] using hkill

/-- Countably many sets carry at most continuum many self-maps. -/
theorem selfMaps_cardinal_le [Countable α] : #(α → α) ≤ 𝔠 := by
  have hinj : Function.Injective (fun g : α → α ↦ {z : α × α | z.2 = g z.1}) := by
    intro g h hgh
    funext a
    have h1 : (a, g a) ∈ {z : α × α | z.2 = g z.1} := rfl
    rw [show {z : α × α | z.2 = g z.1} = {z | z.2 = h z.1} from hgh] at h1
    exact h1
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set]
  exact power_le_power_left two_ne_zero mk_le_aleph0 |>.trans (by simp)

/-- The requirements have at most continuum many members. -/
theorem req_cardinal_le [Countable α] (n : ℕ) : #(Req n α) ≤ 𝔠 := by
  have hfin : #(Fin n) ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have h1 : #(Fin n × (ℕ → Set α)) ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' hfin sequences_cardinal_le).trans (by simp)
  have h2 : #((α → α) × Fin n × Fin n) ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' selfMaps_cardinal_le (mul_le_mul' hfin hfin)).trans (by simp)
  rw [mk_option, mk_sum, lift_id, lift_id]
  exact (add_le_add (add_le_add h1 h2) (one_le_aleph0.trans aleph0_le_continuum)).trans
    (by simp)

/-- Some surjection schedules every requirement at some stage. -/
theorem exists_req_schedule [Countable α] (n : ℕ) :
    ∃ e : Stage → Req n α, Function.Surjective e := by
  have h : #(Req n α) ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using req_cardinal_le (α := α) n
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- An initially independent continuum-sized linked matrix over a free filter produces any finite
number of OK ultrafilters, none of which is an image of another. -/
theorem exists_ok_incomparable [Countable α] (A : ι → ι → ℕ → Set α)
    (hmono : ∀ x y, Monotone (A x y))
    (hfinite : ∀ y n (E : Finset ι), E.card = n + 1 → (⋂ x ∈ E, A x y n).Finite)
    (F : Filter α) (hF : Independent A F univ) (hfree : F ≤ cofinite) (hι : #ι = 𝔠) (n : ℕ) :
    ∃ u : Fin n → Ultrafilter α, (∀ i, (u i : Filter α) ≤ F) ∧ (∀ i, IsOKUltrafilter ι (u i)) ∧
      ∀ i j, i ≠ j → ∀ f : α → α, (u j).map f ≠ u i := by
  have hnt : Nontrivial ι := by
    rw [← one_lt_iff_nontrivial, hι]
    exact one_lt_aleph0.trans aleph0_lt_continuum
  obtain ⟨x₁, x₂, hx⟩ := exists_pair_ne ι
  obtain ⟨e, he⟩ := exists_req_schedule (α := α) n
  let p : MultiProgramme n ι α (Req n α) := ⟨A, F, hF, hι, e, ReqHandled ι, ReqHandled.mono,
    fun r G K hG hK ↦ reqStep hmono hfinite hx r G K hG hK⟩
  let u : Fin n → Ultrafilter α := fun i ↦ @Ultrafilter.of _ (p.result i) (p.result_neBot i)
  have hu (i : Fin n) : (u i : Filter α) ≤ p.result i :=
    @Ultrafilter.of_le _ (p.result i) (p.result_neBot i)
  have huF (i : Fin n) : (u i : Filter α) ≤ F := (hu i).trans (p.result_le_initial i)
  refine ⟨u, huF, fun i U hU ↦ ?_, fun i j hij f hf ↦ ?_⟩
  · obtain ⟨a, ha⟩ := he (some (Sum.inl (i, U)))
    have hh : SequenceHandled ι (u i : Filter α) (decreasingSequence U) := by
      have := p.result_handles a
      simp only [p, ha, ReqHandled] at this
      exact this.mono (hu i)
    rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
    · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
    · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
      intro z hz
      exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩
  · obtain ⟨a, ha⟩ := he (some (Sum.inr (f, i, j)))
    have hk : KillHandled f (u i : Filter α) (u j : Filter α) := by
      have := p.result_handles a
      simp only [p, ha, ReqHandled] at this
      exact (this hij).mono (hu i) (hu j)
    rcases hk with ⟨S, hS, hS'⟩ | ⟨s, hs, hs'⟩
    · rw [← hf] at hS
      exact compl_notMem (Ultrafilter.mem_map.mp hS) hS'
    · have hsi : s ∈ u i := by
        rw [← hf]
        exact Ultrafilter.mem_map.mpr hs'
      exact compl_notMem hsi (huF i (hfree hs.compl_mem_cofinite))

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end

end _Consolidated_001

-- Source: TbeOp0465/Group.lean
section _Consolidated_002

/-!
# The acting group: lifted shifts of the slots

A *slot* is a quintuple `(x, y, n, s, k)` naming the chain of points `fan x y n (Pos.slot s k j)`,
`j : ℤ`. A shift assignment `a : Slot → ℤ` acts on `Pt` by `lift a`: it shifts the index `j` of
every point of the slot `(x, y, n, s, k)` by `a (x, y, n, s, k)` and transports every double fan
along with its base points (`lift a (fan x y n p) = fan (lift a x) (lift a y) n _`). This is a
version of the generalized wreath products of Pestov (*A topological transformation group
without non-trivial equivariant compactifications*, Adv. Math. 311 (2017), §§4.3–5.1), here
obtained in one step for the whole union of the stages.

The maps `lift a` are bijections (`liftPerm`), closed under composition and inverses, so they form
a subgroup `Gsub` of `Equiv.Perm Pt`. As in Pestov §3.4 and §5.1, `Gsub` carries the topology of
pointwise convergence on `Pt` viewed as a discrete space; it is a Hausdorff topological group,
and every neighbourhood of the identity contains the pointwise stabilizer of a finite set
(`exists_finset_of_mem_nhds_one`).

The single shift `shiftElt sl d` moves the slot `sl` by `d` and fixes every point whose term does
not involve `sl` (`shiftElt_apply_of_not_mem`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

open Pt

/-- A slot `(x, y, n, s, k)`: the chain of points `fan x y n (Pos.slot s k j)`, `j : ℤ`. -/
abbrev Slot := Pt × Pt × ℕ × Bool × ℕ

/-- Shift the index of a slot position by `e s k`; other positions are unchanged. -/
def shiftPos (e : Bool → ℕ → ℤ) : Pos → Pos
  | .slot s k j => .slot s k (j + e s k)
  | p => p

theorem shiftPos_shiftPos (e e' : Bool → ℕ → ℤ) (p : Pos) :
    shiftPos e (shiftPos e' p) = shiftPos (fun s k => e' s k + e s k) p := by
  cases p <;> simp [shiftPos, add_assoc]

theorem shiftPos_eq_self {e : Bool → ℕ → ℤ} (p : Pos)
    (h : ∀ s k j, p = .slot s k j → e s k = 0) : shiftPos e p = p := by
  cases p with
  | slot s k j => simp only [shiftPos, h s k j rfl, add_zero]
  | _ => rfl

/-- The action of a shift assignment on `Pt`. -/
def lift (a : Slot → ℤ) : Pt → Pt
  | .base b => .base b
  | .fan x y n p => .fan (lift a x) (lift a y) n (shiftPos (fun s k => a (x, y, n, s, k)) p)

/-- The inverse of `lift a`. -/
def liftInv (a : Slot → ℤ) : Pt → Pt
  | .base b => .base b
  | .fan x y n p => .fan (liftInv a x) (liftInv a y) n
      (shiftPos (fun s k => -a (liftInv a x, liftInv a y, n, s, k)) p)

theorem lift_fan (a : Slot → ℤ) (x y : Pt) (n : ℕ) (p : Pos) :
    lift a (.fan x y n p) =
      .fan (lift a x) (lift a y) n (shiftPos (fun s k => a (x, y, n, s, k)) p) := rfl

theorem lift_liftInv (a : Slot → ℤ) (q : Pt) : lift a (liftInv a q) = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ihx, ihy, shiftPos_shiftPos, neg_add_cancel]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

theorem liftInv_lift (a : Slot → ℤ) (q : Pt) : liftInv a (lift a q) = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ihx, ihy, shiftPos_shiftPos, add_neg_cancel]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

theorem lift_zero (q : Pt) : lift 0 q = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [lift, ihx, ihy]
    rw [shiftPos_eq_self]
    intro s k j _; rfl

/-- The shift assignment of a composite `lift a ∘ lift b`. -/
def compA (a b : Slot → ℤ) : Slot → ℤ := fun t =>
  b t + a (lift b t.1, lift b t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2)

theorem lift_lift (a b : Slot → ℤ) (q : Pt) : lift a (lift b q) = lift (compA a b) q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [lift, ihx, ihy, shiftPos_shiftPos]
    rfl

/-- The shift assignment of the inverse `liftInv a`. -/
def invA (a : Slot → ℤ) : Slot → ℤ := fun t =>
  -a (liftInv a t.1, liftInv a t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2)

theorem liftInv_eq_lift (a : Slot → ℤ) (q : Pt) : liftInv a q = lift (invA a) q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    simp only [liftInv, lift, ← ihx, ← ihy]
    rfl

/-- `lift a` as a permutation of `Pt`. -/
def liftPerm (a : Slot → ℤ) : Equiv.Perm Pt where
  toFun := lift a
  invFun := liftInv a
  left_inv := liftInv_lift a
  right_inv := lift_liftInv a

/-- The acting group: all permutations of the form `lift a`. -/
def Gsub : Subgroup (Equiv.Perm Pt) where
  carrier := {σ | ∃ a, ⇑σ = lift a}
  one_mem' := ⟨0, funext fun q => (lift_zero q).symm⟩
  mul_mem' := by
    rintro σ τ ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨compA a b, funext fun q => ?_⟩
    simp only [Equiv.Perm.coe_mul, Function.comp_apply, ha, hb, lift_lift]
  inv_mem' := by
    rintro σ ⟨a, ha⟩
    refine ⟨invA a, funext fun q => ?_⟩
    rw [← liftInv_eq_lift, Equiv.Perm.inv_def, Equiv.symm_apply_eq, ha, lift_liftInv]

theorem exists_lift (g : Gsub) : ∃ a, ⇑(g : Equiv.Perm Pt) = lift a := g.property

/-- The element `lift a` of the acting group. -/
def liftElt (a : Slot → ℤ) : Gsub := ⟨liftPerm a, a, rfl⟩

theorem liftElt_apply (a : Slot → ℤ) (q : Pt) :
    ((liftElt a : Gsub) : Equiv.Perm Pt) q = lift a q := rfl

/-! ### The topology of pointwise convergence -/

/-- A copy of `Pt`, to be given the discrete topology. -/
structure Dsc where
  /-- The underlying point. -/
  pt : Pt

instance : TopologicalSpace Dsc := ⊥

instance : DiscreteTopology Dsc := ⟨rfl⟩

/-- The evaluation map of the acting group into `Pt → Dsc`. -/
def ev (σ : Gsub) : Pt → Dsc := fun p => ⟨(σ : Equiv.Perm Pt) p⟩

/-- The topology of pointwise convergence on `Pt` viewed as discrete. -/
instance : TopologicalSpace Gsub := TopologicalSpace.induced ev inferInstance

theorem continuous_ev : Continuous (ev : Gsub → Pt → Dsc) := continuous_induced_dom

theorem continuous_ev_apply (p : Pt) : Continuous fun σ : Gsub => ev σ p :=
  (continuous_apply p).comp continuous_ev

theorem isOpen_setOf_apply_eq (p q : Pt) :
    IsOpen {σ : Gsub | (σ : Equiv.Perm Pt) p = q} := by
  have : {σ : Gsub | (σ : Equiv.Perm Pt) p = q} = (fun σ => ev σ p) ⁻¹' {⟨q⟩} := by
    ext σ; simp only [mem_ofPred_eq, ev, mem_preimage, mem_singleton_iff, Dsc.mk.injEq]
  rw [this]
  exact (continuous_ev_apply p).isOpen_preimage _ (isOpen_discrete _)

theorem ev_injective : Function.Injective ev := by
  intro σ τ h
  apply Subtype.ext
  apply Equiv.ext
  intro p
  exact congrArg Dsc.pt (congrFun h p)

instance : T2Space Gsub := T2Space.of_injective_continuous ev_injective continuous_induced_dom

instance : IsTopologicalGroup Gsub where
  continuous_mul := by
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    refine continuous_discrete_rng.2 fun r => ?_
    rw [isOpen_iff_forall_mem_open]
    rintro ⟨σ, τ⟩ h
    refine ⟨{σ' : Gsub | (σ' : Equiv.Perm Pt) ((τ : Equiv.Perm Pt) p) = r.pt} ×ˢ
      {τ' : Gsub | (τ' : Equiv.Perm Pt) p = (τ : Equiv.Perm Pt) p}, ?_,
      (isOpen_setOf_apply_eq _ _).prod (isOpen_setOf_apply_eq _ _), ?_, rfl⟩
    · rintro ⟨σ', τ'⟩ ⟨h1, h2⟩
      simp only [Set.mem_ofPred_eq] at h1 h2
      change (⟨((σ' * τ' : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r
      rw [Subgroup.coe_mul, Equiv.Perm.mul_apply, h2, h1]
    · change (⟨((σ * τ : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r at h
      rw [← h]; rfl
  continuous_inv := by
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    refine continuous_discrete_rng.2 fun r => ?_
    have : (fun σ : Gsub => ev σ⁻¹ p) ⁻¹' {r} =
        {σ : Gsub | (σ : Equiv.Perm Pt) r.pt = p} := by
      ext σ
      simp only [mem_preimage, mem_singleton_iff, Set.mem_ofPred_eq]
      change (⟨((σ⁻¹ : Gsub) : Equiv.Perm Pt) p⟩ : Dsc) = r ↔ _
      rw [Subgroup.coe_inv]
      constructor
      · rintro rfl; simp only [Equiv.Perm.coe_inv, Equiv.apply_symm_apply]
      · intro h; cases r; simp only [← h, Equiv.Perm.coe_inv, Equiv.symm_apply_apply]
    rw [Function.comp_def, this]
    exact isOpen_setOf_apply_eq _ _

/-- Every neighbourhood of the identity contains the pointwise stabilizer of a finite set. -/
theorem exists_finset_of_mem_nhds_one {A : Set Gsub} (hA : A ∈ 𝓝 (1 : Gsub)) :
    ∃ F : Finset Pt, ∀ g : Gsub, (∀ p ∈ F, (g : Equiv.Perm Pt) p = p) → g ∈ A := by
  rw [nhds_induced] at hA
  obtain ⟨V, hV, hVA⟩ := hA
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hIt⟩ := hV
  refine ⟨hI.toFinset, fun g hg => hVA (hIt fun i hi => ?_)⟩
  have hi' : i ∈ hI.toFinset := hI.mem_toFinset.2 hi
  have h1 : (ev g) i = (ev 1) i := congrArg Dsc.mk (hg i hi')
  rw [h1]
  exact mem_of_mem_nhds (ht i)

/-- The set of group elements agreeing with `σ` on a finite set is a neighbourhood of `σ`. -/
theorem setOf_agree_mem_nhds (σ : Gsub) (F : Finset Pt) :
    {g : Gsub | ∀ p ∈ F, (g : Equiv.Perm Pt) p = (σ : Equiv.Perm Pt) p} ∈ 𝓝 σ :=
  (Filter.eventually_all_finset F).2 fun p _ =>
    (isOpen_setOf_apply_eq p ((σ : Equiv.Perm Pt) p)).mem_nhds rfl

/-! ### Slots occurring in a point, and single shifts -/

/-- The slots occurring in the term of a point. -/
def slots : Pt → Finset Slot
  | .base _ => ∅
  | .fan x y n p => slots x ∪ slots y ∪
      (match p with
        | .slot s k _ => {(x, y, n, s, k)}
        | _ => ∅)

theorem lift_eq_self {a : Slot → ℤ} {q : Pt} (h : ∀ t ∈ slots q, a t = 0) : lift a q = q := by
  induction q with
  | base b => rfl
  | fan x y n p ihx ihy =>
    have hx : ∀ t ∈ slots x, a t = 0 := fun t ht => h t (by simp [slots, ht])
    have hy : ∀ t ∈ slots y, a t = 0 := fun t ht => h t (by simp [slots, ht])
    rw [lift_fan, ihx hx, ihy hy, shiftPos_eq_self]
    rintro s k j rfl
    exact h _ (by simp [slots])

theorem rank_lt_of_mem_slots {t : Slot} {q : Pt} (h : t ∈ slots q) :
    rank t.1 < rank q ∧ rank t.2.1 < rank q := by
  induction q with
  | base b => simp only [slots, Finset.notMem_empty] at h
  | fan x y n p ihx ihy =>
    simp only [slots, Finset.mem_union] at h
    have hr : max (rank x) (rank y) < rank (.fan x y n p) := by
      simp only [rank]; omega
    rcases h with (h | h) | h
    · have := ihx h; omega
    · have := ihy h; omega
    · cases p with
      | slot s k j =>
        simp only [Finset.mem_singleton] at h
        subst h; simp only; omega
      | _ => simp at h

/-- The single shift of the slot `t` by `d`. -/
def shiftElt (t : Slot) (d : ℤ) : Gsub := liftElt (Pi.single t d)

theorem shiftElt_apply_of_not_mem {t : Slot} {q : Pt} (d : ℤ) (h : t ∉ slots q) :
    ((shiftElt t d : Gsub) : Equiv.Perm Pt) q = q := by
  refine lift_eq_self fun t' ht' => ?_
  have : t' ≠ t := fun e => h (e ▸ ht')
  simp only [ne_eq, this, not_false_eq_true, Pi.single_eq_of_ne]

theorem shiftElt_apply_slot (x y : Pt) (n : ℕ) (s : Bool) (k : ℕ) (d j : ℤ) :
    ((shiftElt (x, y, n, s, k) d : Gsub) : Equiv.Perm Pt) (.fan x y n (.slot s k j)) =
      .fan x y n (.slot s k (j + d)) := by
  have hx : (x, y, n, s, k) ∉ slots x := fun h => by
    have := (rank_lt_of_mem_slots h).1; simp only [lt_self_iff_false] at this
  have hy : (x, y, n, s, k) ∉ slots y := fun h => by
    have := (rank_lt_of_mem_slots h).2; simp only [lt_self_iff_false] at this
  change lift _ _ = _
  rw [lift_fan]
  have ex := shiftElt_apply_of_not_mem d hx
  have ey := shiftElt_apply_of_not_mem d hy
  change lift _ x = x at ex
  change lift _ y = y at ey
  rw [ex, ey]
  simp only [shiftPos, Pi.single_eq_same]

end TopologyByExample.OpenProblems.Solutions.TbeOp0465

end

end _Consolidated_002

-- Source: TbeOp0532/Graph.lean
section _Consolidated_003

/-!
# The graph compactification for Nyikos’s question

A word specifies a clopen cylinder in a countable product of the marker space. Encode which
cylinders a sequence meets at stage n and take the closure of these graphs over the convergent
sequence. At the limit, the set of true coordinates is an initial segment of the countable
ordinals.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
noncomputable section
variable {D : Type} [TopologicalSpace D] (m : OmegaOne → D)
/-- Countable sequences in the marker space. -/
abbrev Seq (D : Type) := ℕ → D
/-- Time, the marker sequence, and the Boolean cylinder coordinates. -/
abbrev Ambient (D : Type) := OnePoint ℕ × Seq D × (OmegaOne → Bool)

/-- Sequences beginning with the marked points in a prescribed word. -/
def cyl : List OmegaOne → Set (Seq D)
  | [] => univ
  | a :: w => {z | z 0 = m a ∧ (fun n ↦ z (n+1)) ∈ cyl w}

/-- A finite word specifies a clopen cylinder. -/
theorem clopen_cyl (hm : ∀ a, IsClopen ({m a} : Set D)) (w : List OmegaOne) :
    IsClopen (cyl m w) := by
  induction w with
  | nil => exact isClopen_univ
  | cons a w ih =>
    exact ((hm a).preimage (continuous_apply 0)).inter
      (ih.preimage (continuous_pi fun i ↦ continuous_apply (i+1)))

omit [TopologicalSpace D] in
/-- Every finite word of markers extends to an infinite sequence. -/
theorem cyl_nonempty (w : List OmegaOne) : (cyl m w).Nonempty := by
  induction w with
  | nil => exact ⟨fun _ ↦ m ⊥,trivial⟩
  | cons a w ih =>
    obtain ⟨z,hz⟩ := ih
    exact ⟨(fun | 0 => m a | i+1 => z i), rfl,hz⟩

omit [TopologicalSpace D] in
/-- Extending a word shrinks its cylinder. -/
theorem cyl_mono {u v : List OmegaOne} (h : u <+: v) : cyl m v ⊆ cyl m u := by
  obtain ⟨v,rfl⟩ := h
  induction u with
  | nil => exact subset_univ _
  | cons a w ih => exact fun _ hz ↦ ⟨hz.1,ih hz.2⟩

omit [TopologicalSpace D] in
/-- Every letter of a satisfied word occurs as a marker in the sequence. -/
theorem marker_mem {a : OmegaOne} {w : List OmegaOne} (h : a ∈ w) {z : Seq D}
    (hz : z ∈ cyl m w) : m a ∈ range z := by
  induction w generalizing z with
  | nil => simp only [List.not_mem_nil] at h
  | cons b w ih =>
    rcases List.mem_cons.mp h with rfl|h
    · exact ⟨0,hz.1⟩
    · obtain ⟨n,hn⟩ := ih h hz.2
      exact ⟨n+1,hn⟩

/-- Whether the given point meets the cylinder for each ordinal. -/
noncomputable def code (n : ℕ) (z : Seq D) (a : OmegaOne) : Bool :=
  (cyl m (Tower.row a n)).boolIndicator z

/-- Cylinder tests are continuous in the sequence variable. -/
theorem continuous_code (hm : ∀ a, IsClopen ({m a} : Set D)) (n : ℕ) :
    Continuous (code m n) :=
  continuous_pi fun _ ↦ (continuous_boolIndicator_iff_isClopen _).2 (clopen_cyl m hm _)

/-- A point of the graph at finite time. -/
noncomputable def graph (n : ℕ) (z : Seq D) : Ambient D := (n,z,code m n z)

/-- The union of the finite-time graphs. -/
def graphs : Set (Ambient D) := ⋃ n, range (graph m n)

/-- The compact closure of the union of the graphs. -/
abbrev Z := ↥(closure (graphs m))

/-- The points of the compactification with a false ordinal bit. -/
def Xset : Set (Z m) := {p | ∃ a, p.val.2.2 a = false}

/-- The space obtained by omitting the points whose bits are all true. -/
abbrev X := ↥(Xset m)

omit [TopologicalSpace D] in
/-- A finite-time code has at most countably many true bits. -/
theorem small_code (hi : Injective m) (n : ℕ) (z : Seq D) :
    {a | code m n z a = true}.Countable := by
  apply ((countable_range z).preimage hi).mono
  intro a ha
  exact marker_mem m (Tower.mem_row a n)
    ((Set.mem_iff_boolIndicator _ _).mpr ha)

omit [TopologicalSpace D] in
/-- Every finite-time graph point has some false bit. -/
theorem graph_mem (hi : Injective m) (n : ℕ) (z : Seq D) :
    ∃ a, code m n z a = false := by
  by_contra! h
  exact not_countable_univ (α := OmegaOne)
    ((small_code m hi n z).mono fun a _ ↦ Bool.eq_true_of_not_eq_false (h a))

/-- The parametrization of each graph slice is continuous. -/
theorem cont_graph (hm : ∀ a, IsClopen ({m a} : Set D)) (n : ℕ) : Continuous (graph m n) :=
  continuous_const.prodMk (continuous_id.prodMk (continuous_code m hm n))

/-- Taking the closure adds no points at a finite time. -/
theorem finite_slice [CompactSpace D] [T2Space D] (hm : ∀ a, IsClopen ({m a} : Set D))
    {p : Ambient D} (hp : p ∈ closure (graphs m)) {n : ℕ} (hn : p.1 = n) :
    p ∈ range (graph m n) := by
  let E : Set (OnePoint ℕ) := {(n : OnePoint ℕ)}
  have openE : IsOpen E := by
    convert OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ)) using 1
    simp only [image_singleton, E]
  have hc : IsClosed ((Prod.fst ⁻¹' E)ᶜ ∪ range (graph m n)) :=
    (openE.preimage continuous_fst).isClosed_compl.union
      (isCompact_range (cont_graph m hm _)).isClosed
  apply (closure_minimal ?_ hc hp).resolve_left
  · exact fun h ↦ h (show p.1 ∈ E from hn)
  · intro x hx
    obtain ⟨k,z,rfl⟩ := mem_iUnion.mp hx
    by_cases h : k = n
    · subst k; exact Or.inr (mem_range_self _)
    · exact Or.inl fun bad ↦ h (OnePoint.coe_injective (show (k : OnePoint ℕ) = n from bad))

/-- At time infinity a true bit forces all earlier bits to be true. -/
theorem remainder_order {p : Ambient D} (hp : p ∈ closure (graphs m)) (hinf : p.1 = ∞)
    {a b : OmegaOne} (ab : a < b) (hb : p.2.2 b = true) : p.2.2 a = true := by
  obtain ⟨N,hN⟩ := eventually_atTop.1 (Tower.eventually_prefix b a ab)
  let E : Set (OnePoint ℕ) := (↑) '' (Iio N : Set ℕ)
  have cE : IsClosed E := ((finite_lt_nat N).image _).isClosed
  let A : Set (Ambient D) := {p | p.2.2 a = true}
  let B : Set (Ambient D) := {p | p.2.2 b = false}
  have bit (i : OmegaOne) : Continuous (fun p : Ambient D ↦ p.2.2 i) :=
    (continuous_apply _).comp (continuous_snd.comp continuous_snd)
  have hc : IsClosed ((Prod.fst ⁻¹' E) ∪ B ∪ A) :=
    ((cE.preimage continuous_fst).union (isClosed_singleton.preimage (bit b))).union
      (isClosed_singleton.preimage (bit a))
  have sub : graphs m ⊆ (Prod.fst ⁻¹' E) ∪ B ∪ A := by
    rintro x hx
    obtain ⟨k,z,rfl⟩ := mem_iUnion.mp hx
    rcases lt_or_ge k N with h|h
    · exact Or.inl (Or.inl ⟨k,h,rfl⟩)
    · by_cases e : code m k z b = false
      · exact Or.inl (Or.inr e)
      · exact Or.inr ((Set.mem_iff_boolIndicator _ _).mp (cyl_mono m (hN k h)
          ((Set.mem_iff_boolIndicator _ _).mpr (Bool.eq_true_of_not_eq_false e))))
  rcases closure_minimal sub hc hp with (e|e)|e
  · obtain ⟨k,_,hk⟩ := e
    exact (OnePoint.coe_ne_infty k (hk.trans hinf)).elim
  · exact nomatch (hb.symm.trans e : true = false)
  · exact e
end
end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph

end

end _Consolidated_003

-- Source: TbeOp1059/Baire.lean
section _Consolidated_004

/-!
# Countable sums of nowhere separable compacta have no separable compact condensation

Let `K` be a nonempty compact space in which no nonempty open set is separable, and let `ι` be a
countable nonempty space (in the application, `ℕ` with the discrete topology, so that `ι × K` is
the sum of countably many copies of `K`). Then `ι × K` admits no continuous bijection onto a
separable compact Hausdorff space. By the Baire category theorem one copy of `K` would map onto a
set with nonempty interior; an open subset of a separable space is separable, and the copy of `K`
is embedded, so `K` would have a nonempty separable open subset.

This is the case of compact summands of Theorem 3.2(1) of I. Juhász, J. van Mill and L. Soukup,
*Condensations with extra properties*, arXiv:2511.13850v1 (2025), an unrefereed preprint, which
was read in full. The transfer of non-separability through the embedding is written out here.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- For a countable nonempty space `ι` (for instance a countable discrete one, giving a sum of
copies of `K`) and a nonempty, nowhere separable compact space `K`, the product `ι × K` admits no
continuous bijection onto a separable compact Hausdorff space. -/
theorem no_compact_separable_condensation {ι K C : Type*} [TopologicalSpace ι]
    [Countable ι] [Nonempty ι] [TopologicalSpace K] [CompactSpace K] [Nonempty K]
    (hK : NowhereSeparable K) [TopologicalSpace C] [CompactSpace C] [T2Space C]
    [SeparableSpace C] (g : ι × K → C) (hg : Continuous g) (hbij : Bijective g) :
    False := by
  have hφc : ∀ i : ι, Continuous fun k : K => g (i, k) := fun i =>
    hg.comp (Continuous.prodMk_right i)
  have hcl : ∀ i : ι, IsClosed (range fun k : K => g (i, k)) := fun i =>
    (isCompact_range (hφc i)).isClosed
  have hU : ⋃ i : ι, range (fun k : K => g (i, k)) = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨⟨i, k⟩, rfl⟩ := hbij.2 y
    exact mem_iUnion.mpr ⟨i, k, rfl⟩
  have : Nonempty C := ⟨g (Classical.arbitrary ι, Classical.arbitrary K)⟩
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hcl hU
  set φ : K → C := fun k => g (i, k) with hφdef
  set U := interior (range φ)
  have hφinj : Injective φ := fun a b h => (Prod.ext_iff.mp (hbij.1 h)).2
  have hemb : IsClosedEmbedding φ := (hφc i).isClosedEmbedding hφinj
  obtain ⟨c, hcc, hcd⟩ := exists_countable_dense C
  have hUc : U ⊆ closure (U ∩ c) := hcd.open_subset_closure_inter isOpen_interior
  have hUφ : U ⊆ range φ := interior_subset
  refine hK (φ ⁻¹' U) (isOpen_interior.preimage (hφc i)) ?_ ⟨φ ⁻¹' (U ∩ c), ?_, ?_⟩
  · obtain ⟨y, hy⟩ := hi
    obtain ⟨k, rfl⟩ := hUφ hy
    exact ⟨k, hy⟩
  · exact (hcc.mono inter_subset_right).preimage hφinj
  · intro v hv
    rw [hemb.isInducing.closure_eq_preimage_closure_image, mem_preimage,
      image_preimage_eq_of_subset (inter_subset_left.trans hUφ)]
    exact hUc hv

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end

end _Consolidated_004

-- Source: TbeOp1059/Dense.lean
section _Consolidated_005

/-!
# A countable dense subset of the Cantor cube indexed by Cantor space

The Cantor cube `2 ^ (2 ^ ℕ)`, realised as `(ℕ → Bool) → Bool` with the product topology, is
separable: the functions that depend only on a finite initial segment of their argument form a
countable dense set. This is an explicit instance of the Hewitt–Marczewski–Pondiczery theorem.
Two such functions that agree on all eventually-false sequences are equal; this is why an explicit
dense set is used here rather than the existence statement
`TopologyByExample.CantorCubeContinuum.separableSpace` for the Cantor cube `ℝ → Bool`. The dense
set and the proofs are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- The function on Cantor space that applies `ψ` to the first `m` terms of its argument. -/
def dpt (q : Σ m : ℕ, (Fin m → Bool) → Bool) : (ℕ → Bool) → Bool :=
  fun s => q.2 (fun i : Fin q.1 => s i)

/-- The finitely determined functions on Cantor space. -/
def Dset : Set ((ℕ → Bool) → Bool) := range dpt

/-- The finitely determined functions form a countable set. -/
theorem countable_Dset : Dset.Countable := countable_range _

/-- Finitely many binary sequences are told apart by some finite initial segment. -/
theorem exists_prefix_separating (I : Finset (ℕ → Bool)) :
    ∃ m, ∀ s ∈ I, ∀ t ∈ I, (∀ i < m, s i = t i) → s = t := by
  classical
  let n : (ℕ → Bool) × (ℕ → Bool) → ℕ := fun p =>
    if h : p.1 = p.2 then 0 else (Function.ne_iff.mp h).choose + 1
  refine ⟨(I ×ˢ I).sup n, fun s hs t ht hst => ?_⟩
  by_contra h
  have hle : n (s, t) ≤ (I ×ˢ I).sup n := Finset.le_sup (Finset.mem_product.mpr ⟨hs, ht⟩)
  have hn : n (s, t) = (Function.ne_iff.mp h).choose + 1 := dite_eq_right h
  exact (Function.ne_iff.mp h).choose_spec (hst _ (by omega))

/-- Every function on Cantor space agrees with a finitely determined one on a given finite set. -/
theorem exists_mem_Dset_eqOn (z : (ℕ → Bool) → Bool) (I : Finset (ℕ → Bool)) :
    ∃ δ ∈ Dset, ∀ s ∈ I, δ s = z s := by
  classical
  obtain ⟨m, hm⟩ := exists_prefix_separating I
  let ψ : (Fin m → Bool) → Bool := fun w =>
    if h : ∃ s ∈ I, (fun i : Fin m => s i) = w then z h.choose else false
  refine ⟨dpt ⟨m, ψ⟩, mem_range_self _, fun s hs => ?_⟩
  have h : ∃ s' ∈ I, (fun i : Fin m => s' i) = (fun i : Fin m => s i) := ⟨s, hs, rfl⟩
  change ψ (fun i : Fin m => s i) = z s
  simp only [ψ, dite_eq_left h]
  congr 1
  refine hm _ h.choose_spec.1 _ hs fun i hi => ?_
  exact congrFun h.choose_spec.2 ⟨i, hi⟩

/-- The finitely determined functions are dense in the Cantor cube. -/
theorem dense_Dset : Dense Dset := by
  refine dense_iff_inter_open.mpr fun U hU ⟨z, hz⟩ => ?_
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU z hz
  obtain ⟨δ, hδ, hδz⟩ := exists_mem_Dset_eqOn z I
  refine ⟨δ, hIU fun a ha => ?_, hδ⟩
  rw [hδz a ha]
  exact (hu a ha).2

/-- The coordinate projections are finitely determined. -/
theorem eval_mem_Dset (n : ℕ) : (fun s : ℕ → Bool => s n) ∈ Dset :=
  ⟨⟨n + 1, fun w => w ⟨n, Nat.lt_succ_self n⟩⟩, rfl⟩

/-- There are infinitely many finitely determined functions. -/
theorem infinite_Dset : Dset.Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n (s : ℕ → Bool) => s n) ?_ eval_mem_Dset
  intro a b hab
  by_contra h
  have := congrFun hab (fun i => decide (i = a))
  simp only [decide_true] at this
  exact h (of_decide_eq_true this.symm).symm

/-- Two finitely determined functions agreeing on the eventually-false sequences are equal. -/
theorem eq_of_eqOn_evZero {δ δ' : (ℕ → Bool) → Bool} (hδ : δ ∈ Dset) (hδ' : δ' ∈ Dset)
    (h : EqOn δ δ' evZero) : δ = δ' := by
  obtain ⟨⟨m, ψ⟩, rfl⟩ := hδ
  obtain ⟨⟨m', ψ'⟩, rfl⟩ := hδ'
  funext s
  let s' : ℕ → Bool := fun i => if i < max m m' then s i else false
  have hs' : s' ∈ evZero := ⟨max m m', fun i hi => ite_eq_right (by omega)⟩
  have e1 : dpt ⟨m, ψ⟩ s = dpt ⟨m, ψ⟩ s' := by
    simp only [dpt, s']
    congr 1
    funext i
    rw [ite_eq_left (by omega)]
  have e2 : dpt ⟨m', ψ'⟩ s = dpt ⟨m', ψ'⟩ s' := by
    simp only [dpt, s']
    congr 1
    funext i
    rw [ite_eq_left (by omega)]
  rw [e1, e2, h hs']

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end

end _Consolidated_005

-- Source: TbeOp1059/Space.lean
section _Consolidated_006

/-!
# A nowhere separable compact space embedded in the Cantor cube

Let `Pt` be the power set of `ℕ` with the discrete topology. The countable power `Kc` of its
one-point compactification is a compact Hausdorff space that is nowhere separable. It embeds in
the Cantor cube `(ℕ → Bool) → Bool` by a continuous injection `hmap` whose values all vanish on
the eventually-false sequences: a point `x` is sent to the indicator of the set of codes of the
pairs `(i, P)` with `x i = P`, and no code is eventually false.

The space `Kc` is one of the nowhere separable compacta of weight at most continuum listed in §4.2
of I. Juhász, J. van Mill and L. Soukup, *Condensations with extra properties*, arXiv:2511.13850v1
(2025), an unrefereed preprint, read in full. The proofs here and the coding are the agents' own.
That points of `Pt` are isolated in the one-point compactification is
`TopologyByExample.FortSpaces.isOpen_singleton_coe`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1059

/-- `Set ℕ` with the discrete topology. -/
def Pt : Type := Set ℕ

/-- A point of `Pt` viewed as a set of natural numbers. -/
def Pt.toSet (P : Pt) : Set ℕ := P

/-- The discrete topology on `Pt`. -/
instance : TopologicalSpace Pt := ⊥

/-- `Pt` is discrete. -/
instance : DiscreteTopology Pt := ⟨rfl⟩

/-- `Pt` is locally compact, being discrete. -/
instance : WeaklyLocallyCompactSpace Pt where
  exists_compact_mem_nhds x := ⟨{x}, isCompact_singleton, by simp [nhds_discrete]⟩

/-- The compact space: the countable power of the one-point compactification of `Pt`. -/
abbrev Kc : Type := ℕ → OnePoint Pt

example : CompactSpace Kc := inferInstance
example : T2Space Kc := inferInstance
example : Nonempty Kc := inferInstance

/-- `Pt` is uncountable, by Cantor's theorem. -/
theorem uncountable_Pt : ¬ (univ : Set Pt).Countable := by
  intro h
  obtain ⟨f, hf⟩ := h.exists_eq_range ⟨(∅ : Set ℕ), mem_univ _⟩
  refine Function.cantor_surjective (α := ℕ) f fun P => ?_
  have : (P : Pt) ∈ range f := hf ▸ mem_univ _
  exact this

/-- The singleton of a point of `Pt` is clopen in the one-point compactification. -/
theorem isClopen_singleton_coe (p : Pt) :
    IsClopen ({(p : OnePoint Pt)} : Set (OnePoint Pt)) :=
  ⟨isClosed_singleton, FortSpaces.isOpen_singleton_coe p⟩

/-- The one-point compactification of `Pt` is not separable. -/
theorem not_isSeparable_univ_onePoint : ¬ IsSeparable (univ : Set (OnePoint Pt)) := by
  rintro ⟨c, hc, hsub⟩
  have hmem : ∀ p : Pt, (p : OnePoint Pt) ∈ c := by
    intro p
    obtain ⟨y, hy, hyc⟩ := mem_closure_iff.1 (hsub (mem_univ (p : OnePoint Pt))) _
      (FortSpaces.isOpen_singleton_coe p) rfl
    rw [mem_singleton_iff.1 hy] at hyc
    exact hyc
  apply uncountable_Pt
  have : ((↑) : Pt → OnePoint Pt) ⁻¹' c = univ := eq_univ_of_forall hmem
  rw [← this]
  exact hc.preimage OnePoint.coe_injective

/-- No nonempty open subset of `Kc` is separable. -/
theorem nowhereSeparable_kc : NowhereSeparable Kc := by
  rintro V hV ⟨x, hx⟩ hsep
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hV x hx
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset I
  have himg : (fun y : Kc => y j) '' V = univ := by
    refine eq_univ_of_forall fun q => ⟨Function.update x j q, hIu fun a ha => ?_, by simp⟩
    have hne : a ≠ j := fun h => hj (h ▸ ha)
    rw [Function.update_of_ne hne]
    exact (hu a ha).2
  exact not_isSeparable_univ_onePoint (himg ▸ hsep.image (continuous_apply j))

open scoped Classical in
/-- Coding of `ℕ × Pt` into Cantor space. -/
noncomputable def code (q : ℕ × Pt) : ℕ → Bool := fun n =>
  if (Nat.unpair n).1 = 0 then true
  else if (Nat.unpair n).1 = 1 then decide ((Nat.unpair n).2 = q.1)
  else if (Nat.unpair n).1 = 2 then decide ((Nat.unpair n).2 ∈ q.2.toSet)
  else false

/-- The values of a code at the pairs with first coordinate `0`. -/
theorem code_pair_zero (q : ℕ × Pt) (j : ℕ) : code q (Nat.pair 0 j) = true := by
  simp only [code, Nat.unpair_pair, ↓reduceIte]

open scoped Classical in
/-- The values of a code at the pairs with first coordinate `1`. -/
theorem code_pair_one (q : ℕ × Pt) (j : ℕ) : code q (Nat.pair 1 j) = decide (j = q.1) := by
  simp only [code, Nat.unpair_pair, one_ne_zero, ↓reduceIte]

open scoped Classical in
/-- The values of a code at the pairs with first coordinate `2`. -/
theorem code_pair_two (q : ℕ × Pt) (j : ℕ) :
    code q (Nat.pair 2 j) = decide (j ∈ q.2.toSet) := by
  simp only [code, Nat.unpair_pair, OfNat.ofNat_ne_zero, ↓reduceIte, OfNat.ofNat_ne_one]

/-- Distinct pairs have distinct codes. -/
theorem code_injective : Injective code := by
  rintro ⟨i, P⟩ ⟨i', P'⟩ h
  have hi : i = i' := by
    have := congrFun h (Nat.pair 1 i)
    simpa only [code_pair_one, decide_true, true_eq_decide_iff] using this
  have hP : P = P' := by
    change P.toSet = P'.toSet
    refine Set.ext fun j => ?_
    have := congrFun h (Nat.pair 2 j)
    simpa only [code_pair_two, decide_eq_decide] using this
  rw [hi, hP]

/-- No code is eventually false. -/
theorem code_not_mem_evZero (q : ℕ × Pt) : code q ∉ evZero := by
  rintro ⟨N, hN⟩
  have := hN (Nat.pair 0 N) (Nat.right_le_pair 0 N)
  rw [code_pair_zero] at this
  exact Bool.noConfusion this

open scoped Classical in
/-- The map from `Kc` to the Cantor cube: `hmap x` is the indicator of the set of codes of the
pairs `(i, P)` with `x i = P`. -/
noncomputable def hmap (x : Kc) (s : ℕ → Bool) : Bool :=
  if hs : s ∈ range code then
    decide (x (Classical.choose hs).1 = ((Classical.choose hs).2 : OnePoint Pt))
  else false

open scoped Classical in
/-- The value of `hmap x` at the code of `(i, P)`. -/
theorem hmap_code (x : Kc) (q : ℕ × Pt) :
    hmap x (code q) = decide (x q.1 = (q.2 : OnePoint Pt)) := by
  have hs : code q ∈ range code := mem_range_self q
  have hq : Classical.choose hs = q := code_injective (Classical.choose_spec hs)
  simp only [hmap, hs, dite_true, hq]

open scoped Classical in
/-- Testing whether a point of the one-point compactification equals a given point of `Pt` is
continuous. -/
theorem continuous_decide_eq_coe (P : Pt) :
    Continuous fun y : OnePoint Pt => decide (y = (P : OnePoint Pt)) := by
  have := (continuous_boolIndicator_iff_isClopen _).2 (isClopen_singleton_coe P)
  convert this using 2 with y
  simp only [boolIndicator, mem_singleton_iff, Bool.ite_false_right, Bool.and_true]

/-- The map `hmap` is continuous. -/
theorem continuous_hmap : Continuous hmap := by
  refine continuous_pi fun s => ?_
  by_cases hs : s ∈ range code
  · obtain ⟨q, rfl⟩ := hs
    simp only [hmap_code]
    exact (continuous_decide_eq_coe q.2).comp (continuous_apply q.1)
  · simp only [hmap, hs, dite_false]
    exact continuous_const

/-- The map `hmap` is injective. -/
theorem hmap_injective : Injective hmap := by
  intro x x' h
  funext i
  have key : ∀ P : Pt, x i = (P : OnePoint Pt) ↔ x' i = (P : OnePoint Pt) := by
    intro P
    have := congrFun h (code (i, P))
    simpa only [hmap_code, decide_eq_decide] using this
  cases hx : x i with
  | infty =>
    cases hx' : x' i with
    | infty => rfl
    | coe P => exact absurd ((key P).2 hx') (by rw [hx]; exact OnePoint.infty_ne_coe P)
  | coe P => exact ((key P).1 hx).symm

/-- Every value of `hmap` vanishes on the eventually-false sequences. -/
theorem hmap_eq_false {s : ℕ → Bool} (hs : s ∈ evZero) (x : Kc) : hmap x s = false := by
  have hs' : s ∉ range code := by
    rintro ⟨q, rfl⟩
    exact code_not_mem_evZero q hs
  simp only [hmap, hs', dite_false]

end TopologyByExample.OpenProblems.Solutions.TbeOp1059

end

end _Consolidated_006

-- Source: TbeOp1487/Construction.lean
section _Consolidated_007

/-!
# The recursive choice of atoms

We build, for every `n`, a family of `2 ^ n` real numbers `c n j` (the atoms of stage `n`) and a
scale `η n > 0`, such that

* the atoms of each stage are rationally independent (each is `θ k + q` for distinct `k`, where
  `1` and the `θ k` are rationally independent and `q` is rational);
* `η (n + 1) ≤ η n / 16`, and `η (n + 1) ≤ ε n / (12 (K n + 1) T n)`, where `T n = n + 1`,
  `ε n = 1 / (n + 1)` and `K n` is the bound of `exists_uniform_bound` for the atoms of stage `n`,
  the accuracy `ε n / 4` and the box `[T n⁻¹, T n] × [0, T n]`;
* each atom of stage `n` has two children at stage `n + 1`: the child with label `i ∈ {0, 1}`
  lies within `η (n + 1) / 2` of `c n j + 2 i η (n + 1)`.

The order of the choices is the point of the construction: the bound `K n` is chosen after the
atoms of stage `n`, and the scale `η (n + 1)` after `K n`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- There is a family `θ : ℕ → ℝ` such that `1` and the `θ k` are rationally independent. -/
theorem exists_theta : ∃ θ : ℕ → ℝ, LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) :=
  exists_linearIndependent_of_injective (fun n : ℕ ↦ (n : ℝ)) Nat.cast_injective

/-- A family `θ` such that `1` and the `θ k` are rationally independent. -/
def theta : ℕ → ℝ := exists_theta.choose

/-- `1` and the numbers `theta k` are rationally independent. -/
theorem theta_spec : LinearIndependent ℚ (Option.elim' (1 : ℝ) theta) :=
  exists_theta.choose_spec

/-- The size of the box used at stage `n`. -/
def boxT (n : ℕ) : ℝ := n + 1

/-- The accuracy used at stage `n`. -/
def eps (n : ℕ) : ℝ := 1 / (n + 1)

/-- The box size is positive. -/
theorem boxT_pos (n : ℕ) : 0 < boxT n := by unfold boxT; positivity

/-- The accuracy is positive. -/
theorem eps_pos (n : ℕ) : 0 < eps n := by unfold eps; positivity

/-- The splitting of the index set of stage `n + 1` into a parent and a label in `Fin 2`. -/
def split (n : ℕ) : Fin (2 ^ (n + 1)) ≃ Fin (2 ^ n) × Fin 2 :=
  (finCongr (pow_succ 2 n)).trans finProdFinEquiv.symm

/-- The data of one stage: the atoms, written as `θ (2 ^ n + j) + q j`, and a scale. -/
structure Stage (n : ℕ) where
  /-- The rational shifts of the atoms. -/
  q : Fin (2 ^ n) → ℚ
  /-- The scale. -/
  η : ℝ
  η_pos : 0 < η

namespace Stage

variable {n : ℕ} (S : Stage n)

/-- The atoms of a stage. -/
def c (j : Fin (2 ^ n)) : ℝ := theta (2 ^ n + j) + S.q j

/-- The atoms of a stage are rationally independent. -/
theorem linearIndependent_c : LinearIndependent ℚ S.c :=
  linearIndependent_add_rat theta_spec (fun j : Fin (2 ^ n) ↦ 2 ^ n + (j : ℕ))
    (fun _ _ h ↦ Fin.ext (by simpa using h)) S.q

/-- The uniform bound of `exists_uniform_bound` for the atoms of a stage. -/
theorem exists_K : ∃ K : ℕ, ∀ t ∈ Icc (boxT n)⁻¹ (boxT n), ∀ s ∈ Icc (0 : ℝ) (boxT n),
    ∃ k ≤ K, ∃ j₀ : Fin (2 ^ n), ∀ j, j ≠ j₀ → circNorm ((k * t - s) * S.c j) < eps n / 4 :=
  exists_uniform_bound S.linearIndependent_c (pow_pos two_pos n) (by linarith [eps_pos n])
    (boxT_pos n)

/-- The uniform bound of stage `n`. -/
def K : ℕ := S.exists_K.choose

/-- The defining property of the uniform bound `K`. -/
theorem K_spec : ∀ t ∈ Icc (boxT n)⁻¹ (boxT n), ∀ s ∈ Icc (0 : ℝ) (boxT n),
    ∃ k ≤ S.K, ∃ j₀ : Fin (2 ^ n), ∀ j, j ≠ j₀ → circNorm ((k * t - s) * S.c j) < eps n / 4 :=
  S.exists_K.choose_spec

/-- The scale of the next stage. -/
def nextη : ℝ := min (S.η / 16) (eps n / (12 * (S.K + 1) * boxT n))

/-- The next scale is positive. -/
theorem nextη_pos : 0 < S.nextη :=
  lt_min (by linarith [S.η_pos]) (div_pos (eps_pos n) (by have := boxT_pos n; positivity))

/-- Where the child with index `j` should be. -/
def center (j : Fin (2 ^ (n + 1))) : ℝ :=
  S.c (split n j).1 + 2 * ((split n j).2 : ℝ) * S.nextη

/-- A rational shift placing the child `j` within `nextη / 2` of its center. -/
theorem exists_nextQ (j : Fin (2 ^ (n + 1))) : ∃ q : ℚ,
    S.center j - S.nextη / 2 - theta (2 ^ (n + 1) + j) < q ∧
      (q : ℝ) < S.center j + S.nextη / 2 - theta (2 ^ (n + 1) + j) :=
  exists_rat_btwn (by linarith [S.nextη_pos])

/-- The next stage. -/
def next : Stage (n + 1) where
  q j := (S.exists_nextQ j).choose
  η := S.nextη
  η_pos := S.nextη_pos

/-- Each atom of the next stage lies within `nextη / 2` of its center. -/
theorem abs_next_c_sub_center (j : Fin (2 ^ (n + 1))) :
    |S.next.c j - S.center j| < S.nextη / 2 := by
  have h := (S.exists_nextQ j).choose_spec
  rw [abs_lt]
  simp only [c, next]
  constructor <;> linarith [h.1, h.2]

end Stage

/-- The first stage: one atom `θ 1` and scale `1`. -/
def stage0 : Stage 0 where
  q _ := 0
  η := 1
  η_pos := one_pos

/-- All stages. -/
def stage : (n : ℕ) → Stage n
  | 0 => stage0
  | n + 1 => (stage n).next

/-- The atoms of stage `n`. -/
def atom (n : ℕ) : Fin (2 ^ n) → ℝ := (stage n).c

/-- The scale of stage `n`. -/
def scale (n : ℕ) : ℝ := (stage n).η

/-- The scales are positive. -/
theorem scale_pos (n : ℕ) : 0 < scale n := (stage n).η_pos

/-- The scale of stage `n + 1` is the next scale of stage `n`. -/
theorem scale_succ (n : ℕ) : scale (n + 1) = (stage n).nextη := rfl

/-- The scales decrease by a factor of at least `16`. -/
theorem scale_succ_le (n : ℕ) : scale (n + 1) ≤ scale n / 16 := by
  rw [scale_succ]; exact min_le_left _ _

/-- The scale of stage `n + 1` is small compared with the uniform bound of stage `n`. -/
theorem scale_succ_le_eps (n : ℕ) :
    scale (n + 1) ≤ eps n / (12 * ((stage n).K + 1) * boxT n) := by
  rw [scale_succ]; exact min_le_right _ _

/-- Geometric decay of the scales. -/
theorem scale_add_le (n i : ℕ) : scale (n + i) ≤ scale n * (1 / 16) ^ i := by
  induction i with
  | zero => simp only [add_zero, one_div, pow_zero, mul_one, Std.le_refl]
  | succ i ih =>
    calc scale (n + (i + 1)) = scale (n + i + 1) := by rw [Nat.add_assoc]
      _ ≤ scale (n + i) / 16 := scale_succ_le _
      _ ≤ scale n * (1 / 16) ^ i / 16 := by gcongr
      _ = scale n * (1 / 16) ^ (i + 1) := by ring

/-- The scale of stage `n` is at most `16⁻ⁿ`. -/
theorem scale_le (n : ℕ) : scale n ≤ (1 / 16) ^ n := by
  have h := scale_add_le 0 n
  rw [Nat.zero_add] at h
  simpa only [scale, one_div, inv_pow, ge_iff_le, stage, stage0, Nat.pow_zero, one_mul] using h

/-- The child `j` of stage `n + 1` is close to its parent, shifted by `2 i η`. -/
theorem abs_atom_succ_sub (n : ℕ) (j : Fin (2 ^ (n + 1))) :
    |atom (n + 1) j - (atom n (split n j).1 + 2 * ((split n j).2 : ℝ) * scale (n + 1))| <
      scale (n + 1) / 2 :=
  (stage n).abs_next_c_sub_center j

/-- Each atom of stage `n + 1` is within `3 η (n + 1)` of its parent. -/
theorem abs_atom_succ_sub_parent (n : ℕ) (j : Fin (2 ^ (n + 1))) :
    |atom (n + 1) j - atom n (split n j).1| ≤ 3 * scale (n + 1) := by
  have h := abs_atom_succ_sub n j
  have hi : ((split n j).2 : ℝ) ≤ 1 := by
    have := (split n j).2.isLt
    exact_mod_cast Nat.lt_succ_iff.mp this
  have hi0 : (0 : ℝ) ≤ ((split n j).2 : ℝ) := by positivity
  have hs := scale_pos (n + 1)
  rw [abs_lt] at h
  rw [abs_le]
  constructor <;> nlinarith

/-- The two children of an atom are between `η` and `3 η` apart. -/
theorem children_gap (n : ℕ) (p : Fin (2 ^ n)) :
    scale (n + 1) < atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0)) ∧
      atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0)) <
        3 * scale (n + 1) := by
  have h1 := abs_atom_succ_sub n ((split n).symm (p, 1))
  have h0 := abs_atom_succ_sub n ((split n).symm (p, 0))
  simp only [Equiv.apply_symm_apply] at h1 h0
  rw [abs_lt] at h1 h0
  simp only [Fin.isValue, Fin.val_one, Nat.cast_one, Fin.val_zero, Nat.cast_zero] at h1 h0
  constructor <;> linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end

end _Consolidated_007

-- Source: TbeOp3116/Sequence.lean
section _Consolidated_008

/-!
# Convergent sequences in compact metrizable spaces and interpolation

Two facts used for TBE-OP-3116.

* An infinite compact metrizable space contains a convergent family `s : ℕ × ℕ → X` of distinct
  points, none equal to its limit `x₀` (`exists_injective_tendsto`).
* For such a family, every `y : ℕ × ℕ → ℝ` tending to `0` along the cofinite filter is the
  restriction of a continuous function `f : X → ℝ` vanishing at `x₀`, that is
  `f (s p) = y p` for all `p` (`exists_continuous_interpolate`). The function on the compact set
  `{x₀} ∪ range s` is continuous because the points `s p` are isolated in it, and Tietze's theorem
  extends it.

These are the elementary first steps of the proof of Proposition 5.4 of Krupski and
Marciszewski (arXiv:1503.04229), which was read directly: the restriction map from `C_p(X)` onto
the function space of a convergent sequence is surjective.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

variable {X : Type*} [TopologicalSpace X]

private theorem exists_strictAnti_seq {Y : Type*} [MetricSpace Y] {x : Y}
    (hx : ∀ r > 0, ∃ y, y ≠ x ∧ dist y x < r) :
    ∃ u : ℕ → Y, Function.Injective u ∧ (∀ n, u n ≠ x) ∧ Tendsto u atTop (𝓝 x) := by
  choose pick hpick using hx
  let r : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1)
  have hr : ∀ n, 0 < r n := fun n => by positivity
  let u : ℕ → {y : Y // y ≠ x ∧ dist y x < 1} := fun n => Nat.rec
    ⟨pick 1 one_pos, (hpick 1 one_pos).1, (hpick 1 one_pos).2⟩
    (fun n v => ⟨pick (min (dist v.val x) (r (n + 1)))
        (lt_min (dist_pos.2 v.property.1) (hr _)),
      (hpick _ _).1,
      lt_of_lt_of_le (hpick _ _).2 ((min_le_left _ _).trans v.property.2.le)⟩) n
  have hstep : ∀ n, dist (u (n + 1)).val x < min (dist (u n).val x) (r (n + 1)) :=
    fun n => (hpick _ _).2
  have hanti : StrictAnti fun n => dist (u n).val x :=
    strictAnti_nat_of_succ_lt fun n => (hstep n).trans_le (min_le_left _ _)
  have hlt : ∀ n, dist (u n).val x < r n := by
    intro n
    cases n with
    | zero => simpa only [ne_eq, one_div, CharP.cast_eq_zero, zero_add, inv_one,
        r] using (u 0).property.2
    | succ n => exact (hstep n).trans_le (min_le_right _ _)
  refine ⟨fun n => (u n).val, fun a b h => hanti.injective (by simp only [h]),
    fun n => (u n).property.1, ?_⟩
  refine tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ => dist_nonneg)
    (fun n => (hlt n).le) ?_)
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- An infinite compact metrizable space contains a family of distinct points indexed by
`ℕ × ℕ`, converging along the cofinite filter to a point different from all of them. -/
theorem exists_injective_tendsto [Infinite X] [CompactSpace X]
    [TopologicalSpace.MetrizableSpace X] :
    ∃ (x₀ : X) (s : ℕ × ℕ → X), Function.Injective s ∧ (∀ p, s p ≠ x₀) ∧
      Tendsto s cofinite (𝓝 x₀) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨x₀, -, hacc⟩ :=
    (Set.infinite_univ (α := X)).exists_accPt_of_subset_isCompact isCompact_univ (subset_univ _)
  have hx : ∀ r > 0, ∃ y, y ≠ x₀ ∧ dist y x₀ < r := by
    intro r hr
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.1 hacc _ (Metric.ball_mem_nhds x₀ hr)
    exact ⟨y, hne, hy⟩
  obtain ⟨u, hinj, hne, htends⟩ := exists_strictAnti_seq hx
  refine ⟨x₀, u ∘ Nat.pairEquiv, hinj.comp Nat.pairEquiv.injective, fun p => hne _, ?_⟩
  rw [← Nat.cofinite_eq_atTop] at htends
  exact htends.comp Nat.pairEquiv.injective.tendsto_cofinite

/-- Interpolation along a convergent family of distinct points: a real family tending to `0`
along the cofinite filter is the trace of a continuous function vanishing at the limit. -/
theorem exists_continuous_interpolate [T2Space X] [NormalSpace X] {x₀ : X}
    {s : ℕ × ℕ → X} (hs : Function.Injective s) (hne : ∀ p, s p ≠ x₀)
    (hlim : Tendsto s cofinite (𝓝 x₀)) {y : ℕ × ℕ → ℝ} (hy : Tendsto y cofinite (𝓝 0)) :
    ∃ f : C(X, ℝ), f x₀ = 0 ∧ ∀ p, f (s p) = y p := by
  classical
  set K : Set X := insert x₀ (range s) with hK
  have hKc : IsClosed K := (hlim.isCompact_insert_range_of_cofinite).isClosed
  let φ : X → ℝ := fun z => if h : ∃ p, s p = z then y h.choose else 0
  have hφs : ∀ p, φ (s p) = y p := by
    intro p
    have h : ∃ q, s q = s p := ⟨p, rfl⟩
    simp only [φ]
    rw [dite_eq_left_of_eq_true (eq_true h), hs h.choose_spec]
  have hφ0 : φ x₀ = 0 := by
    have h : ¬ ∃ p, s p = x₀ := fun ⟨p, hp⟩ => hne p hp
    simp only [φ]
    rw [dite_eq_right_of_eq_false (eq_false h)]
  have hcont : ContinuousOn φ K := by
    rintro z (rfl | ⟨p₀, rfl⟩)
    · refine Metric.tendsto_nhds.2 fun ε hε => ?_
      have hF : {p | ¬ dist (y p) 0 < ε}.Finite :=
        eventually_cofinite.1 (Metric.tendsto_nhds.1 hy ε hε)
      have hW : (s '' {p | ¬ dist (y p) 0 < ε})ᶜ ∈ 𝓝 z := by
        refine (hF.image s).isClosed.isOpen_compl.mem_nhds ?_
        rintro ⟨p, -, hp⟩
        exact hne p hp
      filter_upwards [mem_nhdsWithin_of_mem_nhds hW, self_mem_nhdsWithin] with w hw hwK
      rw [hφ0]
      rcases hwK with rfl | ⟨p, rfl⟩
      · simpa only [hφ0, dist_self, gt_iff_lt] using hε
      · rw [hφs]
        by_contra h
        exact hw ⟨p, h, rfl⟩
    · -- `s p₀` is isolated in `K`
      let L : Set X := insert x₀ (range fun q : {q : ℕ × ℕ // q ≠ p₀} => s q.val)
      have hLc : IsClosed L := by
        refine (Tendsto.isCompact_insert_range_of_cofinite ?_).isClosed
        exact hlim.comp Subtype.val_injective.tendsto_cofinite
      have hnot : s p₀ ∉ L := by
        rintro (h | ⟨q, hq⟩)
        · exact hne p₀ h
        · exact q.property (hs hq)
      have hO : Lᶜ ∈ 𝓝 (s p₀) := hLc.isOpen_compl.mem_nhds hnot
      refine (continuousWithinAt_const (b := φ (s p₀))).congr_of_eventuallyEq ?_ rfl
      filter_upwards [mem_nhdsWithin_of_mem_nhds hO, self_mem_nhdsWithin] with w hw hwK
      rcases hwK with rfl | ⟨q, rfl⟩
      · exact (hw (mem_insert _ _)).elim
      · by_cases hq : q = p₀
        · rw [hq]
        · exact (hw (Or.inr ⟨⟨q, hq⟩, rfl⟩)).elim
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hKc ⟨K.domRestrict φ, hcont.domRestrict⟩
  have hgK : ∀ z (hz : z ∈ K), g z = φ z := fun z hz => by
    exact congrArg (fun F : C(K, ℝ) => F ⟨z, hz⟩) hg
  refine ⟨g, by rw [hgK _ (mem_insert _ _), hφ0], fun p => ?_⟩
  rw [hgK _ (Or.inr ⟨p, rfl⟩), hφs]

end TopologyByExample.OpenProblems.Solutions.TbeOp3116

end

end _Consolidated_008

-- Source: TbeOp3709/ListSpace.lean
section _Consolidated_009

/-!
# A space of finite lists in which every list is joined to the empty list

Let `X` be a `T₁` space with two distinguished points `a ≠ b`, and let `X°` be the set of the
other points. On the type `HSpace a b` of finite lists of points of `X°` we put the final
topology of the maps `phi a b w : X → HSpace a b` (one for each list `w`), which send `a` to `w`,
`b` to the empty list and any other point `x` to `x :: w`. So every list is joined to the empty
list by a continuous image of `X`, and:

* `apply_eq_apply_nil`: if every continuous map from `X` to a space `R` takes the same value at
  `a` and at `b`, then every continuous map from `HSpace a b` to `R` is constant;
* `T1Space (HSpace a b)` when `X` is `T₁`, and `nontrivial` when `X°` is nonempty;
* `totallyCountablyNormal` and `regularSpace`: if moreover `X` is regular and `ω`-bounded (the
  closure of every countable set is compact), then `HSpace a b` is totally countably normal, and
  in particular regular.

This plays the role, in the case `κ = ω`, of the iterated construction (after H. Herrlich) in
S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting only constant continuous
mappings into T₁ spaces of pseudo-character ≤ κ* (arXiv:1912.10423, preprint). The one-step list
construction and the proofs here (the closed set built from suffixes, which shows that every
closed set inside the closure of a countable set has compact preimages, and the recursive choice
of the separating open sets along lists) are the agents' own and are not claimed as new. A
different space of lists, with neighbourhoods making it a Moore space, is used for TBE-OP-4200
(`TopologyByExample.BrandenburgMysior`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BardylaOsipov

variable {X : Type*} (a b : X)

/-- The points of `X` other than `a` and `b`. -/
abbrev Pt : Type _ := {x : X // x ≠ a ∧ x ≠ b}

/-- The carrier of the list space: finite lists of points of `X` other than `a`, `b`. It is a
type synonym, so as not to inherit the topology of `List`. -/
def HSpace : Type _ := List (Pt a b)

open Classical in
/-- The map joining the list `w` to the empty list: `a ↦ w`, `b ↦ []`, `x ↦ x :: w`. -/
noncomputable def phi (w : HSpace a b) (x : X) : HSpace a b :=
  if hxa : x = a then w
  else if hxb : x = b then ([] : List (Pt a b))
  else ((⟨x, hxa, hxb⟩ : Pt a b) :: (w : List (Pt a b)) : List (Pt a b))

/-- `phi a b w` sends `a` to `w`. -/
theorem phi_a (w : HSpace a b) : phi a b w a = w := by simp only [phi, ↓reduceDIte]

/-- `phi a b w` sends `b` to the empty list. -/
theorem phi_b (hab : a ≠ b) (w : HSpace a b) : phi a b w b = ([] : List (Pt a b)) := by
  simp [phi, hab.symm]; rfl

/-- `phi a b w` sends a point `x ≠ a, b` to `x :: w`. -/
theorem phi_val (w : HSpace a b) (p : Pt a b) :
    phi a b w p.val = (p :: (w : List (Pt a b)) : List (Pt a b)) := by
  simp [phi, p.property.1, p.property.2]; rfl

/-- Membership of `phi a b w x` in a set of lists, by cases on `x`. -/
theorem phi_mem_iff (hab : a ≠ b) {s : Set (HSpace a b)} {w : HSpace a b} {x : X} :
    phi a b w x ∈ s ↔ (x = a ∧ w ∈ s) ∨ (x = b ∧ ([] : List (Pt a b)) ∈ s) ∨
      ∃ h : x ≠ a ∧ x ≠ b, ((⟨x, h⟩ : Pt a b) :: (w : List (Pt a b)) : HSpace a b) ∈ s := by
  rcases eq_or_ne x a with rfl | hxa
  · simp only [phi_a, true_and, hab, false_and, ne_eq, not_true_eq_false, not_false_eq_true,
      and_true, IsEmpty.exists_iff, or_self, or_false]
  rcases eq_or_ne x b with hxb | hxb
  · rw [hxb, phi_b a b hab]
    constructor
    · exact fun h => Or.inr (Or.inl ⟨rfl, h⟩)
    · rintro (⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩)
      exacts [absurd (hxb.trans h) hxa, h, absurd rfl h.2]
  rw [show x = (⟨x, hxa, hxb⟩ : Pt a b).val from rfl, phi_val]
  constructor
  · exact fun h => Or.inr (Or.inr ⟨⟨hxa, hxb⟩, h⟩)
  · rintro (⟨h, -⟩ | ⟨h, -⟩ | ⟨_, h⟩)
    exacts [absurd h hxa, absurd h hxb, h]

/-- The list space is nontrivial as soon as `X` has a point other than `a` and `b`. -/
theorem nontrivial (c : X) (hca : c ≠ a) (hcb : c ≠ b) : Nontrivial (HSpace a b) :=
  ⟨⟨([] : List (Pt a b)), ([⟨c, hca, hcb⟩] : List (Pt a b)), (List.cons_ne_nil _ _).symm⟩⟩

/-- A finite set of the form `{x | x = y ∧ P}`. -/
theorem finite_eq_and (y : X) (P : Prop) : {x : X | x = y ∧ P}.Finite :=
  (finite_singleton y).subset fun _ hx => hx.1

variable [TopologicalSpace X]

/-- The final topology of the maps `phi a b w`. -/
noncomputable instance : TopologicalSpace (HSpace a b) :=
  ⨆ w, TopologicalSpace.coinduced (phi a b w) ‹_›

/-- A set of lists is open iff its preimage under every `phi a b w` is open. -/
theorem isOpen_iff {s : Set (HSpace a b)} : IsOpen s ↔ ∀ w, IsOpen (phi a b w ⁻¹' s) :=
  isOpen_iSup_iff.trans (forall_congr' fun _ => isOpen_coinduced)

/-- A set of lists is closed iff its preimage under every `phi a b w` is closed. -/
theorem isClosed_iff {s : Set (HSpace a b)} : IsClosed s ↔ ∀ w, IsClosed (phi a b w ⁻¹' s) :=
  isClosed_iSup_iff.trans (forall_congr' fun _ => isClosed_coinduced)

/-- Each map `phi a b w` is continuous. -/
theorem continuous_phi (w : HSpace a b) : Continuous (phi a b w) :=
  continuous_iff_coinduced_le.2 (le_iSup (fun w => TopologicalSpace.coinduced (phi a b w) _) w)


omit [TopologicalSpace X] in
/-- Membership of `phi a b w p` for a point `p ≠ a, b`. -/
theorem phi_val_mem (w : HSpace a b) (p : Pt a b) {s : Set (HSpace a b)} :
    phi a b w p.val ∈ s ↔ ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ s := by
  rw [phi_val]
  exact Iff.rfl

/-- If every continuous map from `X` to `R` identifies `a` and `b`, then every continuous map
from the list space to `R` is constant: its value at `w` equals its value at `[]`. -/
theorem apply_eq_apply_nil {R : Type*} [TopologicalSpace R] (hab : a ≠ b)
    (hX : ∀ g : X → R, Continuous g → g a = g b) (f : HSpace a b → R) (hf : Continuous f)
    (w : HSpace a b) : f w = f ([] : List (Pt a b)) := by
  have h := hX (f ∘ phi a b w) (hf.comp (continuous_phi a b w))
  simp only [Function.comp_apply, phi_a, phi_b a b hab] at h
  exact h

/-- The list space of a `T₁` space is `T₁`. -/
instance [T1Space X] : T1Space (HSpace a b) := by
  refine ⟨fun v => (isClosed_iff a b).2 fun w => ?_⟩
  refine Set.Finite.isClosed (Set.Finite.subset
    (((({a, b} : Set X)).toFinite).union ((List.finite_toSet (v : List (Pt a b))).image
      Subtype.val)) ?_)
  intro x hx
  by_cases hxa : x = a
  · exact Or.inl (Or.inl hxa)
  by_cases hxb : x = b
  · exact Or.inl (Or.inr hxb)
  refine Or.inr ⟨⟨x, hxa, hxb⟩, ?_, rfl⟩
  have h : phi a b w (⟨x, hxa, hxb⟩ : Pt a b).val = _ := phi_val a b w ⟨x, hxa, hxb⟩
  simp only [mem_preimage, mem_singleton_iff] at hx
  rw [hx] at h
  rw [h]
  exact List.mem_cons_self


/-! ### Closed sets inside the closure of a countable set have compact preimages -/

namespace ListSpace

variable {a b}

/-- The suffixes of the members of a set of lists. -/
def suffixes (C : Set (HSpace a b)) : Set (HSpace a b) :=
  {v | ∃ c ∈ C, List.IsSuffix (v : List (Pt a b)) (c : List (Pt a b))}

omit [TopologicalSpace X] in
/-- The suffixes of a countable set of lists form a countable set. -/
theorem countable_suffixes {C : Set (HSpace a b)} (hC : C.Countable) :
    (suffixes C).Countable := by
  have : suffixes C = ⋃ c ∈ C, {v : HSpace a b | (v : List (Pt a b)) ∈ List.tails c} := by
    ext v
    simp only [suffixes, mem_iUnion, mem_ofPred_eq, exists_prop]
    exact exists_congr fun c => and_congr_right fun _ => (List.mem_tails _ _).symm
  rw [this]
  exact hC.biUnion fun c _ => (List.finite_toSet _).countable

omit [TopologicalSpace X] in
/-- A set of lists contains its own members' suffixes. -/
theorem subset_suffixes (C : Set (HSpace a b)) : C ⊆ suffixes C :=
  fun c hc => ⟨c, hc, List.suffix_refl _⟩

omit [TopologicalSpace X] in
/-- The tail of a member of `suffixes C` is again a member. -/
theorem suffixes_of_cons {C : Set (HSpace a b)} {p : Pt a b} {u : HSpace a b}
    (h : ((p :: (u : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ suffixes C) :
    u ∈ suffixes C :=
  let ⟨c, hc, hs⟩ := h
  ⟨c, hc, (List.suffix_cons p _).trans hs⟩

/-- The points `x` of `X` such that `x :: w` lies in `T`. -/
def heads (T : Set (HSpace a b)) (w : HSpace a b) : Set X :=
  Subtype.val '' {p : Pt a b | ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ T}

omit [TopologicalSpace X] in
/-- `heads T w` is countable when `T` is. -/
theorem countable_heads {T : Set (HSpace a b)} (hT : T.Countable) (w : HSpace a b) :
    (heads T w).Countable := by
  refine (hT.preimage (f := fun p : Pt a b =>
    ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b)) ?_).image _
  intro p q h
  exact List.head_eq_of_cons_eq h

/-- The membership predicate of the closed hull `hull T` (see there). -/
def HullMem (T : Set (HSpace a b)) : List (Pt a b) → Prop
  | [] => True
  | p :: u => ((p :: u : List (Pt a b)) : HSpace a b) ∈ T ∨
      ((u : HSpace a b) ∈ T ∧ p.val ∈ closure (heads T u))

/-- The set `{[]} ∪ T ∪ {x :: u | u ∈ T, x ∈ closure (heads T u)}`; closed when `T` is closed
under taking tails. -/
def hull (T : Set (HSpace a b)) : Set (HSpace a b) := {v | HullMem T v}

/-- `T` is contained in its hull. -/
theorem subset_hull (T : Set (HSpace a b)) : T ⊆ hull T := by
  intro v hv
  change HullMem T v
  match v, hv with
  | [], _ => trivial
  | _ :: _, hv => exact Or.inl hv

/-- The empty list lies in every hull. -/
theorem nil_mem_hull (T : Set (HSpace a b)) : (([] : List (Pt a b)) : HSpace a b) ∈ hull T :=
  trivial

/-- The preimage of the hull under `phi a b w` lies in the closure of a countable set. -/
theorem preimage_hull_subset (hab : a ≠ b) (T : Set (HSpace a b)) (w : HSpace a b) :
    phi a b w ⁻¹' hull T ⊆ closure (heads T w ∪ {a, b}) := by
  intro x hx
  rcases (phi_mem_iff a b hab).1 (mem_preimage.1 hx) with ⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨h, hm⟩
  · exact subset_closure (Or.inr (Or.inl rfl))
  · exact subset_closure (Or.inr (Or.inr rfl))
  · rcases hm with hm | ⟨-, hm⟩
    · exact subset_closure (Or.inl ⟨⟨x, h⟩, hm, rfl⟩)
    · exact closure_mono subset_union_left hm

/-- The hull of a set closed under taking tails is closed. -/
theorem isClosed_hull [T1Space X] (hab : a ≠ b) {T : Set (HSpace a b)}
    (hT : ∀ (p : Pt a b) (u : HSpace a b),
      ((p :: (u : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ T → u ∈ T) :
    IsClosed (hull T) := by
  refine (isClosed_iff a b).2 fun w => ?_
  by_cases hw : w ∈ T
  · convert (isClosed_closure : IsClosed (closure (heads T w ∪ {a, b}))) using 1
    refine (preimage_hull_subset hab T w).antisymm ?_
    rw [closure_union, (Set.toFinite ({a, b} : Set X)).isClosed.closure_eq]
    intro x hx
    rw [mem_preimage, phi_mem_iff a b hab]
    by_cases hxa : x = a
    · exact Or.inl ⟨hxa, subset_hull T hw⟩
    by_cases hxb : x = b
    · exact Or.inr (Or.inl ⟨hxb, nil_mem_hull T⟩)
    refine Or.inr (Or.inr ⟨⟨hxa, hxb⟩, Or.inr ⟨hw, ?_⟩⟩)
    rcases hx with hx | hx | hx
    exacts [hx, absurd hx hxa, absurd hx hxb]
  · refine ((Set.toFinite ({a, b} : Set X)).subset ?_).isClosed
    intro x hx
    rcases (phi_mem_iff a b hab).1 (mem_preimage.1 hx) with ⟨hxa, -⟩ | ⟨hxb, -⟩ | ⟨h, hm⟩
    · exact Or.inl hxa
    · exact Or.inr hxb
    · rcases hm with hm | ⟨hm, -⟩
      exacts [absurd (hT _ _ hm) hw, absurd hm hw]

end ListSpace

open ListSpace in
/-- If `X` is `T₁` and `ω`-bounded, every closed set of lists lying in the closure of a countable
set has compact preimages under the maps `phi a b u`. -/
theorem isCompact_preimage_phi [T1Space X] (hX : OmegaBounded X)
    (hab : a ≠ b) {C : Set (HSpace a b)} (hC : C.Countable) {F : Set (HSpace a b)}
    (hF : IsClosed F) (hFC : F ⊆ closure C) (u : HSpace a b) :
    IsCompact (phi a b u ⁻¹' F) := by
  have hE : IsClosed (hull (suffixes C)) :=
    isClosed_hull hab fun p v hv => suffixes_of_cons hv
  have hCE : closure C ⊆ hull (suffixes C) :=
    closure_minimal ((subset_suffixes C).trans (subset_hull _)) hE
  have hK : IsCompact (closure (heads (suffixes C) u ∪ {a, b})) :=
    hX _ ((countable_heads (countable_suffixes hC) u).union (Set.toFinite _).countable)
  exact hK.of_isClosed_subset (hF.preimage (continuous_phi a b u))
    ((preimage_mono (hFC.trans hCE)).trans (preimage_hull_subset hab _ u))


/-! ### Total countable normality -/

namespace ListSpace

variable {a b} (F U : Set (HSpace a b))

/-- The compact set to be enclosed at the list `u` (with `pa` saying whether `a` must be). -/
noncomputable def Kset (pa : Prop) (u : HSpace a b) : Set X :=
  phi a b u ⁻¹' F ∪ {x | x = a ∧ pa} ∪ {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∈ F}

/-- The open set within which the closure must stay at the list `u` (with `pc` saying whether
`a` may lie in it). -/
noncomputable def Gset (pc : Prop) (u : HSpace a b) : Set X :=
  (phi a b u ⁻¹' U \ {x | x = a ∧ ¬pc}) \
    {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∉ F}

open Classical in
/-- An open set containing `Kset F pa u` whose closure lies in `Gset F U pc u`, if any. -/
noncomputable def pick (pa pc : Prop) (u : HSpace a b) : Set X :=
  if h : ∃ V : Set X, IsOpen V ∧ Kset F pa u ⊆ V ∧ closure V ⊆ Gset F U pc u then h.choose
  else ∅

/-- `pick` has the required properties whenever some set does. -/
theorem pick_spec {pa pc : Prop} {u : HSpace a b}
    (h : ∃ V : Set X, IsOpen V ∧ Kset F pa u ⊆ V ∧ closure V ⊆ Gset F U pc u) :
    IsOpen (pick F U pa pc u) ∧ Kset F pa u ⊆ pick F U pa pc u ∧
      closure (pick F U pa pc u) ⊆ Gset F U pc u := by
  unfold pick
  split_ifs
  exact h.choose_spec

/-- The open sets `O u ⊆ X`, chosen by recursion on the list `u`. -/
noncomputable def O : List (Pt a b) → Set X
  | [] => pick F U ((([] : List (Pt a b)) : HSpace a b) ∈ F)
      ((([] : List (Pt a b)) : HSpace a b) ∈ F) ([] : List (Pt a b))
  | p :: u => pick F U (p.val ∈ O u) (p.val ∈ closure (O u)) (p :: u : List (Pt a b))

/-- Membership in the open set `V` being built. -/
def InV : List (Pt a b) → Prop
  | [] => (([] : List (Pt a b)) : HSpace a b) ∈ F
  | p :: u => p.val ∈ O F U u

/-- Membership in the closed set `C'` being built. -/
def InC : List (Pt a b) → Prop
  | [] => (([] : List (Pt a b)) : HSpace a b) ∈ F
  | p :: u => p.val ∈ closure (O F U u)

/-- The defining equation of `O` in terms of `InV` and `InC`. -/
theorem O_eq (u : List (Pt a b)) : O F U u = pick F U (InV F U u) (InC F U u) u := by
  cases u <;> rfl

variable {F U}

/-- The induction step: under the three invariants at `u`, a separating open set exists. -/
theorem exists_of_hyp [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b)
    {C : Set (HSpace a b)} (hC : C.Countable) (hF : IsClosed F) (hFC : F ⊆ closure C)
    (hU : IsOpen U) (hFU : F ⊆ U) (u : HSpace a b) (h1 : u ∈ F → InV F U u)
    (h2 : InV F U u → InC F U u) (h3 : InC F U u → u ∈ U) :
    ∃ V : Set X, IsOpen V ∧ Kset F (InV F U u) u ⊆ V ∧ closure V ⊆ Gset F U (InC F U u) u := by
  have hK : IsCompact (Kset F (InV F U u) u) :=
    ((isCompact_preimage_phi a b hX hab hC hF hFC u).union
      (finite_eq_and a _).isCompact).union (finite_eq_and b _).isCompact
  have hG : IsOpen (Gset F U (InC F U u) u) :=
    ((hU.preimage (continuous_phi a b u)).sdiff (finite_eq_and a _).isClosed).sdiff
      (finite_eq_and b _).isClosed
  refine hK.exists_isOpen_closure_subset (hG.mem_nhdsSet.2 ?_)
  rintro x ((hx | ⟨rfl, hv⟩) | ⟨rfl, he⟩)
  · refine ⟨⟨hFU hx, ?_⟩, ?_⟩
    · rintro ⟨rfl, hc⟩
      rw [mem_preimage, phi_a] at hx
      exact hc (h2 (h1 hx))
    · rintro ⟨rfl, hne⟩
      rw [mem_preimage, phi_b _ _ hab] at hx
      exact hne hx
  · refine ⟨⟨?_, fun h => h.2 (h2 hv)⟩, fun h => hab h.1⟩
    rw [mem_preimage, phi_a]
    exact h3 (h2 hv)
  · refine ⟨⟨?_, fun h => hab h.1.symm⟩, fun h => h.2 he⟩
    rw [mem_preimage, phi_b _ _ hab]
    exact hFU he

/-- The three invariants `u ∈ F → InV u`, `InV u → InC u`, `InC u → u ∈ U`, by induction on
`u`. -/
theorem hyp [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b)
    {C : Set (HSpace a b)} (hC : C.Countable) (hF : IsClosed F) (hFC : F ⊆ closure C)
    (hU : IsOpen U) (hFU : F ⊆ U) (u : List (Pt a b)) :
    ((u : HSpace a b) ∈ F → InV F U u) ∧ (InV F U u → InC F U u) ∧
      (InC F U u → (u : HSpace a b) ∈ U) := by
  induction u with
  | nil => exact ⟨id, id, fun h => hFU h⟩
  | cons p u ih =>
    have spec := pick_spec F U (exists_of_hyp hX hab hC hF hFC hU hFU u ih.1 ih.2.1 ih.2.2)
    rw [← O_eq] at spec
    refine ⟨fun h => spec.2.1 (Or.inl (Or.inl ?_)), fun h => subset_closure h, fun h => ?_⟩
    · exact (phi_val_mem a b u p).2 h
    · exact (phi_val_mem a b u p).1 (spec.2.2 h).1.1

/-- `O u` is open, contains `Kset`, and its closure lies in `Gset`. -/
theorem spec_O [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b)
    {C : Set (HSpace a b)} (hC : C.Countable) (hF : IsClosed F) (hFC : F ⊆ closure C)
    (hU : IsOpen U) (hFU : F ⊆ U) (u : List (Pt a b)) :
    IsOpen (O F U u) ∧ Kset F (InV F U u) u ⊆ O F U u ∧
      closure (O F U u) ⊆ Gset F U (InC F U u) u := by
  have h := hyp hX hab hC hF hFC hU hFU u
  rw [O_eq]
  exact pick_spec F U (exists_of_hyp hX hab hC hF hFC hU hFU u h.1 h.2.1 h.2.2)

end ListSpace

open ListSpace in
/-- If `X` is `T₁`, regular and `ω`-bounded, and `a ≠ b`, the list space is totally countably
normal. -/
theorem totallyCountablyNormal [T1Space X] [RegularSpace X] (hX : OmegaBounded X)
    (hab : a ≠ b) : TotallyCountablyNormal (HSpace a b) := by
  intro C hC F hF hFC U hU hFU
  have spec := spec_O hX hab hC hF hFC hU hFU
  have hyp' := hyp hX hab hC hF hFC hU hFU
  have hV : IsOpen {u : HSpace a b | InV F U u} := by
    refine (isOpen_iff a b).2 fun w => ?_
    have : phi a b w ⁻¹' {u : HSpace a b | InV F U u} =
        O F U w \ ({x | x = a ∧ ¬InV F U w} ∪
          {x | x = b ∧ ¬(([] : List (Pt a b)) : HSpace a b) ∈ F}) := by
      ext x
      rw [mem_preimage, phi_mem_iff a b hab]
      constructor
      · rintro (⟨rfl, hv⟩ | ⟨rfl, he⟩ | ⟨h, hv⟩)
        · refine ⟨(spec w).2.1 (Or.inl (Or.inr ⟨rfl, hv⟩)), ?_⟩
          rintro (⟨-, hn⟩ | ⟨h, -⟩)
          exacts [hn hv, hab h]
        · refine ⟨(spec w).2.1 (Or.inr ⟨rfl, he⟩), ?_⟩
          rintro (⟨h, -⟩ | ⟨-, hn⟩)
          exacts [hab h.symm, hn he]
        · refine ⟨hv, ?_⟩
          rintro (⟨hxa, -⟩ | ⟨hxb, -⟩)
          exacts [h.1 hxa, h.2 hxb]
      · rintro ⟨hx, hn⟩
        by_cases hxa : x = a
        · exact Or.inl ⟨hxa, by_contra fun h => hn (Or.inl ⟨hxa, h⟩)⟩
        by_cases hxb : x = b
        · exact Or.inr (Or.inl ⟨hxb, by_contra fun h => hn (Or.inr ⟨hxb, h⟩)⟩)
        exact Or.inr (Or.inr ⟨⟨hxa, hxb⟩, hx⟩)
    rw [this]
    exact (spec w).1.sdiff ((finite_eq_and a _).union (finite_eq_and b _)).isClosed
  have hC' : IsClosed {u : HSpace a b | InC F U u} := by
    refine (isClosed_iff a b).2 fun w => ?_
    have : phi a b w ⁻¹' {u : HSpace a b | InC F U u} =
        closure (O F U w) ∪ {x | x = a ∧ InC F U w} ∪
          {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∈ F} := by
      ext x
      rw [mem_preimage, phi_mem_iff a b hab]
      constructor
      · rintro (⟨rfl, hc⟩ | ⟨rfl, he⟩ | ⟨_, hc⟩)
        exacts [Or.inl (Or.inr ⟨rfl, hc⟩), Or.inr ⟨rfl, he⟩, Or.inl (Or.inl hc)]
      · rintro ((hx | ⟨rfl, hc⟩) | ⟨rfl, he⟩)
        · have hG := (spec w).2.2 hx
          by_cases hxa : x = a
          · exact Or.inl ⟨hxa, by_contra fun h => hG.1.2 ⟨hxa, h⟩⟩
          by_cases hxb : x = b
          · exact Or.inr (Or.inl ⟨hxb, by_contra fun h => hG.2 ⟨hxb, h⟩⟩)
          exact Or.inr (Or.inr ⟨⟨hxa, hxb⟩, hx⟩)
        · exact Or.inl ⟨rfl, hc⟩
        · exact Or.inr (Or.inl ⟨rfl, he⟩)
    rw [this]
    exact (isClosed_closure.union (finite_eq_and a _).isClosed).union
      (finite_eq_and b _).isClosed
  refine ⟨{u : HSpace a b | InV F U u}, hV, fun (u : HSpace a b) hu => (hyp' u).1 hu, ?_⟩
  exact (closure_minimal (fun (u : HSpace a b) hu => (hyp' u).2.1 hu) hC').trans
    fun (u : HSpace a b) hu => (hyp' u).2.2 hu

/-- If `X` is `T₁`, regular and `ω`-bounded, and `a ≠ b`, the list space is regular. -/
theorem regularSpace [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b) :
    RegularSpace (HSpace a b) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.1 hs
  obtain ⟨V, hV, hxV, hVU⟩ := totallyCountablyNormal a b hX hab {x} (countable_singleton x)
    {x} isClosed_singleton subset_closure U hU (singleton_subset_iff.2 hxU)
  exact ⟨closure V, Filter.mem_of_superset (hV.mem_nhds (hxV rfl)) subset_closure, isClosed_closure,
    hVU.trans hUs⟩

end TopologyByExample.BardylaOsipov

end

end _Consolidated_009

-- Source: TbeOp4041/WedgeSpace.lean
section _Consolidated_010

/-!
# Topology on a finite wedge

The three copies embed as coordinate axes in a finite power. Compactness shows
that a set is open precisely when all three inverse images are open.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

variable {X : Type} (p : X)

/-- The space of three copies of a pointed space joined at their base points. -/
def Space := Nodes p

/-- The embedding coordinates on the finite wedge. -/
def coords : Space p → Fin 3 → X
  | none, _ => p
  | some (j, a), i => if i = j then a.val else p

theorem coords_put (i j : Fin 3) (x : X) :
    coords p (put p i x) j = if j = i then x else p := by
  classical
  by_cases h : x = p <;> simp [put, coords, h]

theorem coords_injective : Injective (coords p) := by
  intro u v h
  obtain ⟨i, a, rfl⟩ := exists_put (p := p) u
  obtain ⟨j, b, rfl⟩ := exists_put (p := p) v
  apply put_eq.mpr
  have hi := congrFun h i
  have hj := congrFun h j
  by_cases hij : i = j
  · subst j
    exact ⟨by simpa [coords_put] using hi, Or.inl rfl⟩
  · have ha : a = p := by simpa only [coords_put, ↓reduceIte, hij] using hi
    have hb : p = b := by simpa only [coords_put, Ne.symm hij, ↓reduceIte] using hj
    exact ⟨ha.trans hb, Or.inr ha⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space p) := TopologicalSpace.induced (coords p) inferInstance

theorem coords_embedding : IsEmbedding (coords p) := (coords_injective p).isEmbedding_induced

instance [T2Space X] : T2Space (Space p) := (coords_embedding p).t2Space

instance [MetrizableSpace X] : MetrizableSpace (Space p) := (coords_embedding p).metrizableSpace

/-- Inclusion of one branch in the finite wedge. -/
def branch (i : Fin 3) (x : X) : Space p := put p i x

theorem continuous_put (i : Fin 3) : Continuous (branch p i) := by
  apply (coords_embedding p).continuous_iff.mpr
  apply continuous_pi
  intro j
  change Continuous (fun x => coords p (put p i x) j)
  by_cases h : j = i
  · simp only [coords_put, ite_eq_left h]
    fun_prop
  · simp only [coords_put, ite_eq_right h]
    fun_prop

/-- Parameterization of the wedge by its three branches. -/
def branchMap (q : Fin 3 × X) : Space p := put p q.1 q.2

theorem continuous_branchMap : Continuous (branchMap p) :=
  continuous_prod_of_discrete_left.mpr (continuous_put p)

omit [TopologicalSpace X] in
theorem surjective_branchMap : Surjective (branchMap p) := by
  intro z
  obtain ⟨i, a, ha⟩ := exists_put (p := p) z
  exact ⟨(i, a), ha⟩

instance [CompactSpace X] : CompactSpace (Space p) :=
  (surjective_branchMap p).compactSpace (continuous_branchMap p)

instance [Nontrivial X] : Nontrivial (Space p) :=
  Function.Injective.nontrivial (f := fun x : X => (put p 0 x : Space p))
    (fun _ _ h => (put_eq.mp h).1)

theorem quotient_branchMap [CompactSpace X] [T2Space X] : IsQuotientMap (branchMap p) :=
  IsQuotientMap.of_surjective_continuous (surjective_branchMap p) (continuous_branchMap p)

theorem isOpen_wedge_iff [CompactSpace X] [T2Space X] (S : Set (Space p)) :
    IsOpen S ↔ ∀ i, IsOpen ((fun x => (put p i x : Space p)) ⁻¹' S) := by
  constructor
  · exact fun h i => h.preimage (continuous_put p i)
  · intro h
    rw [← (quotient_branchMap p).isOpen_preimage]
    have heq : branchMap p ⁻¹' S =
        ⋃ i : Fin 3, ({i} : Set (Fin 3)) ×ˢ ((fun x => (put p i x : Space p)) ⁻¹' S) := by
      ext q
      simp [branchMap]; rfl
    rw [heq]
    exact isOpen_iUnion fun i => (isOpen_discrete _).prod (h i)

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end

end _Consolidated_010
