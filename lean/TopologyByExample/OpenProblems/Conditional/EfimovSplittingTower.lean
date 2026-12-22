/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Category.TopCat.Basic
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1
import all TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77

/-!
# Compacta without convergent sequences of small π-character

Let `𝒮` be a splitting family and suppose some family of countable sets is cofinal in the
countable subsets of a set of the same size `κ ≥ |𝒮|`. Over `ω₁` stages we build coordinate
spaces by recursion. Each coordinate is the Watson resolution, with two-point fibres, of a
countable product of earlier coordinates. A point `q ≠ p` is sent to the side of `p` given by
whether the first basic clopen neighbourhood of `p` missing `q` has its index in a splitting
set. The threads of the system form a compact Hausdorff, totally disconnected space.

A convergent injective sequence of threads is told apart by countably many coordinates. These
all feed one stage, where the levels of the sequence relative to its limit tend to infinity and
are split by a member of `𝒮`. The corresponding resolution then separates two infinite parts
of the sequence, which is impossible (`not_tendsto`).

Every factor is first countable and there are at most `κ` of them, so every space embedded in
the threads has π-character at most `κ` at each point. When `κ < 𝔠` the threads contain no
copy of `βℕ`, because some closed part of `βℕ` has π-character `𝔠` everywhere. Hence
`𝔰 ≤ κ < 𝔠` together with `cf([κ]^ω, ⊆) ≤ κ` gives an Efimov space (`not_efimovProblem`).

The resolution topology and its basic properties are taken from the Fedorchuk construction in
`Spaces/CompactHausdorffBatch8Fedorchuk77`.

This file was written by Claude Opus (Anthropic's AI model; the session was configured as
Claude Opus 5.6 and later reported Claude Opus 5.5) working under the direction of Deklan
Webster.
-/
open Set Filter Topology TopologicalSpace CategoryTheory Function

namespace TopologyByExample.EfimovSplitting

open Fedorchuk77Internal

noncomputable section

/-- Antitone clopen neighbourhood bases at every point. -/
def GoodBase (Z : Type) [TopologicalSpace Z] (B : Z → ℕ → Set Z) : Prop :=
  ∀ p, (𝓝 p).HasAntitoneBasis (B p) ∧ ∀ n, IsClopen (B p n)

open Classical in
/-- A chosen system of antitone clopen neighbourhood bases, when one exists. -/
def base (Z : Type) [TopologicalSpace Z] : Z → ℕ → Set Z :=
  if h : ∃ B, GoodBase Z B then h.choose else fun _ _ ↦ univ

open Classical in
/-- The first basic neighbourhood of `p` missing `q`. -/
def lev (Z : Type) [TopologicalSpace Z] (p q : Z) : ℕ :=
  if h : ∃ n, q ∉ base Z p n then Nat.find h else 0

open Classical in
/-- Which side of the splitting set the level of `q` relative to `p` lies on. -/
def cut (Z : Type) [TopologicalSpace Z] (s : Set ℕ) (p q : Z) : Bool :=
  decide (lev Z p q ∈ s)

/-- The Watson resolution of every point of `Z` into two points. -/
def Res (Z : Type) (_s : Set ℕ) : Type := Z × Bool

/-- The point of `Z` below a point of the resolution. -/
def Res.pt {Z : Type} {s : Set ℕ} (x : Res Z s) : Z := Prod.fst (α := Z) (β := Bool) x

/-- The bit of a point of the resolution. -/
def Res.bit {Z : Type} {s : Set ℕ} (x : Res Z s) : Bool := Prod.snd (α := Z) (β := Bool) x

/-- A point of the resolution. -/
def Res.mk {Z : Type} {s : Set ℕ} (z : Z) (b : Bool) : Res Z s := (z, b)

@[instance_reducible]
instance instTopRes (Z : Type) [TopologicalSpace Z] (s : Set ℕ) : TopologicalSpace (Res Z s) :=
  resTop (cut Z s)

section Levels

variable {Z : Type} [TopologicalSpace Z]

theorem exists_goodBase [FirstCountableTopology Z] [ZeroDimensionalSpace Z] :
    ∃ B, GoodBase Z B := by
  choose U hU using fun p : Z ↦ (𝓝 p).exists_antitone_basis
  have hV (p : Z) (n : ℕ) : ∃ V, IsClopen V ∧ p ∈ V ∧ V ⊆ U p n := by
    obtain ⟨V, ⟨h1, h2⟩, h3⟩ := (nhds_basis_isClopen p).mem_iff.1 ((hU p).mem n)
    exact ⟨V, h1, h2, h3⟩
  choose V hVc hpV hVU using hV
  refine ⟨fun p n ↦ ⋂ m ∈ Finset.range (n + 1), V p m, fun p ↦ ⟨⟨⟨fun t ↦ ?_⟩, ?_⟩,
    fun n ↦ isClopen_biInter_finset fun m _ ↦ hVc p m⟩⟩
  · constructor
    · intro ht
      obtain ⟨n, hn⟩ := (hU p).mem_iff.1 ht
      exact ⟨n, trivial, (biInter_subset_of_mem (Finset.self_mem_range_succ n)).trans
        ((hVU p n).trans hn)⟩
    · rintro ⟨n, -, hn⟩
      refine mem_of_superset ?_ hn
      exact (isClopen_biInter_finset fun m _ ↦ hVc p m).isOpen.mem_nhds
        (mem_iInter₂.2 fun m _ ↦ hpV p m)
  · intro a b hab
    exact biInter_subset_biInter_left fun m hm ↦ by
      simp only [Finset.coe_range, mem_Iio] at hm ⊢; omega

theorem goodBase_base (h : ∃ B, GoodBase Z B) : GoodBase Z (base Z) := by
  rw [base, dite_eq_left_of_eq_true (eq_true h)]
  exact h.choose_spec

variable (hg : GoodBase Z (base Z))
include hg

theorem exists_not_mem_base [T1Space Z] {p q : Z} (hq : q ≠ p) : ∃ n, q ∉ base Z p n := by
  obtain ⟨n, hn⟩ := (hg p).1.mem_iff.1 (isOpen_compl_singleton.mem_nhds hq.symm)
  exact ⟨n, fun h ↦ hn h rfl⟩

theorem lev_spec [T1Space Z] {p q : Z} (hq : q ≠ p) :
    q ∉ base Z p (lev Z p q) ∧ ∀ m < lev Z p q, q ∈ base Z p m := by
  classical
  have h := exists_not_mem_base hg hq
  rw [lev, dite_eq_left_of_eq_true (eq_true h)]
  exact ⟨Nat.find_spec h, fun m hm ↦ not_not.1 (Nat.find_min h hm)⟩

omit hg in
theorem lev_eq {p q : Z} {n : ℕ} (h1 : q ∉ base Z p n)
    (h2 : ∀ m < n, q ∈ base Z p m) : lev Z p q = n := by
  classical
  have h : ∃ n, q ∉ base Z p n := ⟨n, h1⟩
  rw [lev, dite_eq_left_of_eq_true (eq_true h), Nat.find_eq_iff]
  exact ⟨h1, fun m hm hn ↦ hn (h2 m hm)⟩

theorem cut_continuousAt [T1Space Z] (s : Set ℕ) {p q : Z} (hq : q ≠ p) :
    ContinuousAt (cut Z s p) q := by
  obtain ⟨h1, h2⟩ := lev_spec hg hq
  set n := lev Z p q
  have hW : (base Z p n)ᶜ ∩ ⋂ m ∈ Finset.range n, base Z p m ∈ 𝓝 q :=
    ((hg p).2 n).compl.isOpen.inter (isClopen_biInter_finset fun m _ ↦ (hg p).2 m).isOpen
      |>.mem_nhds ⟨h1, mem_iInter₂.2 fun m hm ↦ h2 m (Finset.mem_range.1 hm)⟩
  refine (continuousAt_const (y := cut Z s p q)).congr
    (mem_of_superset hW fun r hr ↦ (?_ : cut Z s p q = cut Z s p r))
  have hr' : lev Z p r = n := lev_eq hr.1 fun m hm ↦ mem_iInter₂.1 hr.2 m
    (Finset.mem_range.2 hm)
  rw [cut, cut, hr']

theorem tendsto_lev [T1Space Z] {w : ℕ → Z} {x : Z} (hw : Tendsto w atTop (𝓝 x))
    (hne : ∀ n, w n ≠ x) : Tendsto (fun n ↦ lev Z x (w n)) atTop atTop := by
  refine tendsto_atTop.2 fun M ↦ ?_
  filter_upwards [hw ((hg x).1.mem M)] with n hn
  by_contra hlt
  push Not at hlt
  exact (lev_spec hg (hne n)).1 ((hg x).1.antitone hlt.le hn)

end Levels

/-- The invariants maintained along the tower. -/
structure Nice (Y : Type) [TopologicalSpace Y] : Prop where
  compact : CompactSpace Y
  t2 : T2Space Y
  fc : FirstCountableTopology Y
  td : TotallyDisconnectedSpace Y

theorem Nice.of_homeomorph {Y Y' : Type} [TopologicalSpace Y] [TopologicalSpace Y']
    (e : Y ≃ₜ Y') (h : Nice Y) : Nice Y' := by
  have := h.compact; have := h.t2; have := h.fc; have := h.td
  exact ⟨e.compactSpace, e.symm.isEmbedding.t2Space,
    e.symm.isEmbedding.firstCountableTopology, e.totallyDisconnectedSpace⟩

theorem nice_res {Z : Type} [TopologicalSpace Z] (h : Nice Z) (s : Set ℕ) :
    Nice (Res Z s) := by
  have := h.compact; have := h.t2; have := h.fc; have := h.td
  have hg := goodBase_base (exists_goodBase (Z := Z))
  have hh : ∀ p q : Z, q ≠ p → ContinuousAt (cut Z s p) q :=
    fun p q hq ↦ cut_continuousAt hg s hq
  have : CompactSpace (Res Z s) := compactSpace_resTop hh
  have : T2Space (Res Z s) := t2Space_resTop
  have : FirstCountableTopology (Res Z s) := firstCountable_resTop hh
  have : ZeroDimensionalSpace (Res Z s) := zeroDimensional_resTop hh
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- Data for the tower: cover labels, a family of splitting sets, and the countable sets of
earlier coordinates feeding each stage. -/
structure Data where
  /-- Labels of the countable families of earlier coordinates. -/
  Kc : Type
  /-- The splitting sets. -/
  𝒮 : Set (Set ℕ)
  /-- The earlier coordinates feeding stage `α` with label `e`. -/
  D : (α : OmegaOne) → Kc → Set (Iio α × (Kc × 𝒮))
  /-- Each stage depends on countably many earlier coordinates. -/
  countable : ∀ α e, (D α e).Countable

variable (P : Data)

/-- The coordinate spaces, defined by well-founded recursion. -/
def stage : OmegaOne → P.Kc × P.𝒮 → TopCat.{0} :=
  wellFounded_lt.fix fun α rec k ↦
    TopCat.of (Res ((j : P.D α k.1) → rec j.val.1.val j.val.1.property j.val.2) k.2.val)

/-- The space resolved at stage `α` with label `e`. -/
abbrev Zs (α : OmegaOne) (e : P.Kc) : Type := (j : P.D α e) → stage P j.val.1.val j.val.2

theorem stage_eq (α : OmegaOne) (k : P.Kc × P.𝒮) :
    stage P α k = TopCat.of (Res (Zs P α k.1) k.2.val) := by
  delta stage
  rw [WellFounded.fix_eq]
  rfl

/-- Unfolding a stage. -/
def unf (α : OmegaOne) (k : P.Kc × P.𝒮) : stage P α k ≃ₜ Res (Zs P α k.1) k.2.val :=
  TopCat.homeoOfIso (eqToIso (stage_eq P α k))

instance (α : OmegaOne) (e : P.Kc) : Countable (P.D α e) := (P.countable α e).to_subtype

theorem nice_stage (α : OmegaOne) : ∀ k, Nice (stage P α k) := by
  induction α using WellFoundedLT.induction with
  | _ α ih =>
  intro k
  have hj (j : P.D α k.1) : Nice (stage P j.val.1.val j.val.2) := ih _ j.val.1.property _
  have : ∀ j : P.D α k.1, CompactSpace (stage P j.val.1.val j.val.2) := fun j ↦ (hj j).compact
  have : ∀ j : P.D α k.1, T2Space (stage P j.val.1.val j.val.2) := fun j ↦ (hj j).t2
  have : ∀ j : P.D α k.1, FirstCountableTopology (stage P j.val.1.val j.val.2) := fun j ↦ (hj j).fc
  have : ∀ j : P.D α k.1, TotallyDisconnectedSpace (stage P j.val.1.val j.val.2) :=
    fun j ↦ (hj j).td
  have hZ : Nice (Zs P α k.1) := ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  exact (nice_res hZ k.2.val).of_homeomorph (unf P α k).symm

instance (α : OmegaOne) (k : P.Kc × P.𝒮) : CompactSpace (stage P α k) :=
  (nice_stage P α k).compact

instance (α : OmegaOne) (k : P.Kc × P.𝒮) : T2Space (stage P α k) := (nice_stage P α k).t2

instance (α : OmegaOne) (k : P.Kc × P.𝒮) : FirstCountableTopology (stage P α k) :=
  (nice_stage P α k).fc

instance (α : OmegaOne) (k : P.Kc × P.𝒮) : TotallyDisconnectedSpace (stage P α k) :=
  (nice_stage P α k).td

theorem Res.continuous_pt {Z : Type} [TopologicalSpace Z] {s : Set ℕ} :
    Continuous (Res.pt (Z := Z) (s := s)) :=
  continuous_fst_resTop

/-- Coordinates of the tower. -/
abbrev Idx := OmegaOne × (P.Kc × P.𝒮)

/-- The full product of the coordinate spaces. -/
abbrev Amb := (i : Idx P) → stage P i.1 i.2

/-- The image of a point of the product in the space resolved at stage `α`, label `e`. -/
def proj (α : OmegaOne) (e : P.Kc) (x : Amb P) : Zs P α e := fun j ↦ x (j.val.1.val, j.val.2)

theorem continuous_proj (α : OmegaOne) (e : P.Kc) : Continuous (proj P α e) :=
  continuous_pi fun _ ↦ continuous_apply _

/-- Threads: points of the product compatible with all the resolution maps. -/
def threads : Set (Amb P) := {x | ∀ α k, (unf P α k (x (α, k))).pt = proj P α k.1 x}

theorem isClosed_threads : IsClosed (threads P) := by
  have : threads P = ⋂ α, ⋂ k, {x : Amb P | (unf P α k (x (α, k))).pt = proj P α k.1 x} := by
    ext x; simp [threads]
  rw [this]
  exact isClosed_iInter fun α ↦ isClosed_iInter fun k ↦ isClosed_eq
    (Res.continuous_pt.comp ((unf P α k).continuous.comp (continuous_apply _)))
    (continuous_proj P α k.1)

/-- Every countable set of coordinates feeds a single stage. -/
def Covers : Prop :=
  ∀ C : Set (Idx P), C.Countable → ∃ α e, ∀ p ∈ C, ∃ q ∈ P.D α e, (q.1.val, q.2) = p

theorem infinite_range_of_tendsto {f : ℕ → ℕ} (hf : Tendsto f atTop atTop) :
    (range f).Infinite := by
  intro hfin
  obtain ⟨M, hM⟩ := hfin.bddAbove
  obtain ⟨n, hn⟩ := (hf.eventually_gt_atTop M).exists
  exact (hM (mem_range_self n)).not_gt hn

theorem frequently_of_infinite {f : ℕ → ℕ} {A : Set ℕ} (h : (range f ∩ A).Infinite) (N : ℕ) :
    ∃ n ≥ N, f n ∈ A := by
  by_contra! hn
  refine h (((finite_lt_nat N).image f).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hA⟩
  exact ⟨n, by_contra fun hN ↦ hn n (not_lt.1 hN) hA, rfl⟩

/-- The heart of the construction: no injective sequence of threads converges to a thread. -/
theorem not_tendsto (hsplit : CardinalCharacteristics.IsSplitting P.𝒮) (hcov : Covers P)
    {z : ℕ → Amb P} (hz : ∀ n, z n ∈ threads P) (hinj : Injective z) {y : Amb P}
    (hy : y ∈ threads P) (hne : ∀ n, z n ≠ y) (ht : Tendsto z atTop (𝓝 y)) : False := by
  classical
  have hsep (a b : Amb P) (h : a ≠ b) : ∃ i, a i ≠ b i := by
    by_contra! h'
    exact h (funext h')
  choose c hc using hsep
  let C : Set (Idx P) :=
    range (fun nm : {nm : ℕ × ℕ // nm.1 ≠ nm.2} ↦
      c (z nm.val.1) (z nm.val.2) (hinj.ne nm.property)) ∪
      range fun n ↦ c (z n) y (hne n)
  obtain ⟨α, e, hαe⟩ := hcov C ((countable_range _).union (countable_range _))
  have hsame {a b : Amb P} (hab : a ≠ b) (hC : c a b hab ∈ C)
      (heq : proj P α e a = proj P α e b) : False := by
    obtain ⟨q, hq, hqi⟩ := hαe _ hC
    have h1 := hc a b hab
    rw [← hqi] at h1
    exact h1 (congrFun heq ⟨q, hq⟩)
  let w : ℕ → Zs P α e := fun n ↦ proj P α e (z n)
  let w₀ : Zs P α e := proj P α e y
  have hwne (n : ℕ) : w n ≠ w₀ := hsame (hne n) (Or.inr (mem_range_self n))
  have hw : Tendsto w atTop (𝓝 w₀) := ((continuous_proj P α e).tendsto y).comp ht
  have hg := goodBase_base (exists_goodBase (Z := Zs P α e))
  let ℓ : ℕ → ℕ := fun n ↦ lev (Zs P α e) w₀ (w n)
  have hℓ : Tendsto ℓ atTop atTop := tendsto_lev hg hw hwne
  obtain ⟨s, hs, hL1, hL2⟩ := hsplit (range ℓ) (infinite_range_of_tendsto hℓ)
  let k : P.Kc × P.𝒮 := (e, ⟨s, hs⟩)
  let r : ℕ → Res (Zs P α e) s := fun n ↦ unf P α k (z n (α, k))
  let r₀ : Res (Zs P α e) s := unf P α k (y (α, k))
  have hr : Tendsto r atTop (𝓝 r₀) := by
    have := (((unf P α k).continuous.comp (continuous_apply (α, k))).tendsto y).comp ht
    exact this
  have hrpt (n : ℕ) : (r n).pt = w n := hz n α k
  have hr₀ : r₀.pt = w₀ := hy α k
  have hN : resNbhd (cut (Zs P α e) s) r₀.pt univ {r₀.bit} ∈ 𝓝 r₀ :=
    resNbhd_mem_nhds (h := cut (Zs P α e) s) (p := r₀.pt) (t := r₀.bit) isOpen_univ
      (mem_univ _) (isOpen_discrete {r₀.bit}) (mem_singleton _)
  rw [hr₀] at hN
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hr hN)
  have hcut (n : ℕ) (hn : N ≤ n) : decide (ℓ n ∈ s) = r₀.bit := by
    rcases hN n hn with ⟨h1, -⟩ | ⟨-, -, h3⟩
    · exact (hwne n ((hrpt n).symm.trans h1)).elim
    · rw [show (r n).1 = w n from hrpt n] at h3
      exact h3
  obtain ⟨n₁, hn₁, h₁⟩ := frequently_of_infinite (f := ℓ) (A := s) hL1 N
  obtain ⟨n₂, hn₂, h₂⟩ := frequently_of_infinite (f := ℓ) (A := sᶜ) hL2 N
  have e₁ := hcut n₁ hn₁
  have e₂ := hcut n₂ hn₂
  rw [decide_eq_true h₁] at e₁
  rw [decide_eq_false h₂] at e₂
  exact absurd (e₁.trans e₂.symm) (by decide)

instance : CompactSpace (threads P) := isCompact_iff_compactSpace.mp (isClosed_threads P).isCompact

theorem not_hasNontrivialConvergentSequence (hsplit : CardinalCharacteristics.IsSplitting P.𝒮)
    (hcov : Covers P) : ¬ HasNontrivialConvergentSequence (threads P) := by
  rintro ⟨f, x, hf, ht⟩
  have hsub : {n | f n = x}.Subsingleton := fun a ha b hb ↦ hf (ha.trans hb.symm)
  obtain ⟨N, hN⟩ := hsub.finite.bddAbove
  refine not_tendsto P hsplit hcov (z := fun n ↦ (f (n + (N + 1))).val) (fun n ↦ (f _).property)
    ?_ x.property ?_ ?_
  · intro a b h
    have := hf (Subtype.val_injective h)
    omega
  · intro n h
    have := hN (show f (n + (N + 1)) = x from Subtype.val_injective h)
    omega
  · exact (continuous_subtypeVal.tendsto x).comp (ht.comp (tendsto_add_atTop_nat (N + 1)))

/-- A thread with prescribed bits, by recursion. -/
def threadOf (b : Idx P → Bool) : (α : OmegaOne) → (k : P.Kc × P.𝒮) → stage P α k :=
  wellFounded_lt.fix fun α rec k ↦
    (unf P α k).symm (Res.mk (Z := Zs P α k.1) (s := k.2.val)
      (fun j ↦ rec j.val.1.val j.val.1.property j.val.2) (b (α, k)))

theorem threadOf_eq (b : Idx P → Bool) (α : OmegaOne) (k : P.Kc × P.𝒮) :
    threadOf P b α k = (unf P α k).symm (Res.mk (Z := Zs P α k.1) (s := k.2.val)
      (fun j ↦ threadOf P b j.val.1.val j.val.2) (b (α, k))) := by
  delta threadOf
  rw [WellFounded.fix_eq]

theorem thread_mem (b : Idx P → Bool) : (fun i : Idx P ↦ threadOf P b i.1 i.2) ∈ threads P := by
  intro α k
  change ((unf P α k) (threadOf P b α k)).pt = _
  rw [threadOf_eq P b α k, Homeomorph.apply_symm_apply]
  rfl

theorem infinite_threads [Nonempty (P.Kc × P.𝒮)] : Infinite (threads P) := by
  obtain ⟨k₀⟩ := ‹Nonempty (P.Kc × P.𝒮)›
  have : Infinite (Idx P) := Infinite.of_injective (fun α : OmegaOne ↦ (α, k₀))
    fun a b h ↦ congrArg Prod.fst h
  refine Infinite.of_injective (fun b : Idx P → Bool ↦ ⟨_, thread_mem P b⟩) fun b c h ↦ ?_
  funext i
  have h' : (unf P i.1 i.2 (threadOf P b i.1 i.2)).bit =
      (unf P i.1 i.2 (threadOf P c i.1 i.2)).bit :=
    congrArg (fun x : threads P ↦ (unf P i.1 i.2 (x.val i)).bit) h
  rw [threadOf_eq P b i.1 i.2, threadOf_eq P c i.1 i.2, Homeomorph.apply_symm_apply,
    Homeomorph.apply_symm_apply] at h'
  exact h'

end

section PiCharacter

open OpenProblems Cardinal

theorem mk_finset_le {α : Type} {κ : Cardinal.{0}} (h0 : ℵ₀ ≤ κ) (h : #α ≤ κ) :
    #(Finset α) ≤ κ := by
  calc #(Finset α) ≤ #(Finset (α ⊕ ℕ)) :=
        mk_le_of_injective (f := fun s ↦ s.map Embedding.inl) (Finset.map_injective _)
    _ = #(α ⊕ ℕ) := mk_finset_of_infinite _
    _ = #α + ℵ₀ := by simp
    _ ≤ κ := add_le_of_le h0 h h0

/-- A space embedded in a product of first countable spaces has π-character at most the
number of factors (or `ℵ₀`). -/
theorem topPiCharacterAt_le {ι Y : Type} {R : ι → Type} [∀ i, TopologicalSpace (R i)]
    [∀ i, FirstCountableTopology (R i)] [TopologicalSpace Y] {f : Y → ∀ i, R i}
    (hf : IsEmbedding f) (y : Y) {κ : Cardinal.{0}} (h0 : ℵ₀ ≤ κ) (hι : #ι ≤ κ) :
    topPiCharacterAt Y y ≤ κ := by
  classical
  choose U hU using fun i ↦ (𝓝 (f y i)).exists_antitone_basis
  let V : (i : ι) → ℕ → Set (R i) := fun i n ↦ interior (U i n)
  let G : Finset (ι × ℕ) → Set Y := fun F ↦ f ⁻¹' ⋂ p ∈ F, (fun x ↦ x p.1) ⁻¹' V p.1 p.2
  have hGo (F : Finset (ι × ℕ)) : IsOpen (G F) :=
    (isOpen_biInter_finset fun p _ ↦ isOpen_interior.preimage (continuous_apply p.1)).preimage
      hf.continuous
  have hGy (F : Finset (ι × ℕ)) : y ∈ G F :=
    mem_iInter₂.2 fun p _ ↦
      (mem_of_mem_nhds (interior_mem_nhds.2 ((hU p.1).mem p.2)) : f y p.1 ∈ V p.1 p.2)
  have hbase (W : Set Y) (hW : IsOpen W) (hy : y ∈ W) : ∃ F, G F ⊆ W := by
    have hW' : W ∈ comap f (𝓝 (f y)) := by
      rw [← hf.isInducing.nhds_eq_comap y]
      exact hW.mem_nhds hy
    obtain ⟨T, hT, hTW⟩ := mem_comap.1 hW'
    rw [nhds_pi, mem_pi'] at hT
    obtain ⟨I, t, ht, hIt⟩ := hT
    choose n hn using fun i ↦ (hU i).mem_iff.1 (ht i)
    refine ⟨I.image fun i ↦ (i, n i), fun x hx ↦ hTW (hIt fun i hi ↦ hn i ?_)⟩
    exact interior_subset (mem_iInter₂.1 hx (i, n i) (Finset.mem_image_of_mem _ hi))
  have hle : topPiCharacterAt Y y ≤ #(range G) :=
    csInf_le' ⟨range G, by
      rintro _ ⟨F, rfl⟩
      exact ⟨hGo F, y, hGy F⟩, by
      intro W hW hy
      obtain ⟨F, hF⟩ := hbase W hW hy
      exact ⟨G F, mem_range_self F, hF⟩, rfl⟩
  refine hle.trans (mk_range_le.trans (mk_finset_le h0 ?_))
  calc #(ι × ℕ) = #ι * ℵ₀ := by simp
    _ ≤ κ := mul_le_of_le h0 hι h0

end PiCharacter

section Assembly

open Cardinal OpenProblems

/-- `cf([κ]^ω, ⊆) ≤ κ`: some set of size `κ` has a family of at most `κ` countable subsets
containing every countable subset in one of its members. -/
@[expose] public def CofinalCountable (κ : Cardinal.{0}) : Prop :=
  ∃ (T : Type) (𝒞 : Set (Set T)), #T = κ ∧ (∀ C ∈ 𝒞, C.Countable) ∧
    (∀ A : Set T, A.Countable → ∃ C ∈ 𝒞, A ⊆ C) ∧ #𝒞 ≤ κ

theorem exists_tower {κ : Cardinal.{0}} (hs : CardinalCharacteristics.splittingNumber ≤ κ)
    (hc : CofinalCountable κ) :
    ∃ P : Data, CardinalCharacteristics.IsSplitting P.𝒮 ∧ Covers P ∧
      Nonempty (P.Kc × P.𝒮) ∧ #(Idx P) ≤ κ := by
  obtain ⟨T, 𝒞, hT, hcc, hcof, h𝒞⟩ := hc
  obtain ⟨𝒮, hsp, h𝒮⟩ := CardinalCharacteristics.exists_splitting_cardinal_eq
  have h1 : aleph 1 ≤ κ := CardinalCharacteristics.aleph_one_le_splittingNumber.trans hs
  have h0 : ℵ₀ ≤ κ := aleph0_lt_aleph_one.le.trans h1
  have hsz : #(OmegaOne × (𝒞 × 𝒮)) ≤ κ := by
    simp only [mk_prod, lift_id, Fedorchuk77Internal.mk_omegaOne]
    exact mul_le_of_le h0 h1 (mul_le_of_le h0 h𝒞 (h𝒮 ▸ hs))
  obtain ⟨j⟩ : Nonempty (OmegaOne × (𝒞 × 𝒮) ↪ T) := (Cardinal.le_def _ _).1 (hsz.trans hT.ge)
  have hinj (α : OmegaOne) :
      Injective fun q : Iio α × (𝒞 × 𝒮) ↦ j (q.1.val, q.2) := by
    intro q q' h
    have h' : ((q.1.val, q.2) : OmegaOne × (𝒞 × 𝒮)) = (q'.1.val, q'.2) := j.injective h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h'
    exact Prod.ext (Subtype.ext h1) h2
  let P : Data :=
    { Kc := 𝒞
      𝒮 := 𝒮
      D := fun α E ↦ {q | j (q.1.val, q.2) ∈ E.val}
      countable := fun α E ↦ (hcc E.val E.property).preimage (hinj α) }
  refine ⟨P, hsp, ?_, ?_, hsz⟩
  · intro C hC
    obtain ⟨E, hE, hAE⟩ := hcof _ (hC.image j)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hC.image Prod.fst)
    obtain ⟨α, hα⟩ := exists_gt b
    exact ⟨α, ⟨E, hE⟩, fun p hp ↦
      ⟨(⟨p.1, (hb ⟨p, hp, rfl⟩).trans_lt hα⟩, p.2), hAE ⟨p, hp, rfl⟩, rfl⟩⟩
  · obtain ⟨E, hE, -⟩ := hcof ∅ countable_empty
    obtain ⟨S, hS, -⟩ := hsp univ infinite_univ
    exact ⟨(⟨E, hE⟩, ⟨S, hS⟩)⟩

/-- **Theorem A.** If `𝔰 ≤ κ` and `cf([κ]^ω, ⊆) ≤ κ`, there is an infinite zero-dimensional
compact Hausdorff space with no nontrivial convergent sequence, every subspace of which has
π-character at most `κ` at each point. -/
public theorem exists_compactum {κ : Cardinal.{0}}
    (hs : CardinalCharacteristics.splittingNumber ≤ κ) (hc : CofinalCountable κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ T2Space X ∧
      TotallyDisconnectedSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧
      ∀ (Y : Type) [TopologicalSpace Y] (f : Y → X), IsEmbedding f →
        ∀ y, topPiCharacterAt Y y ≤ κ := by
  obtain ⟨P, hsp, hcov, hne, hsz⟩ := exists_tower hs hc
  have h0 : ℵ₀ ≤ κ := aleph0_lt_aleph_one.le.trans
    (CardinalCharacteristics.aleph_one_le_splittingNumber.trans hs)
  refine ⟨threads P, inferInstance, infinite_threads P, inferInstance, inferInstance,
    inferInstance, not_hasNontrivialConvergentSequence P hsp hcov, ?_⟩
  intro Y _ f hf y
  exact topPiCharacterAt_le (IsEmbedding.subtypeVal.comp hf) y h0 hsz

/-- **Theorem A, Efimov form.** If `𝔰 ≤ κ < 𝔠` and `cf([κ]^ω, ⊆) ≤ κ`, there is an Efimov
space. -/
public theorem not_efimovProblem {κ : Cardinal.{0}}
    (hs : CardinalCharacteristics.splittingNumber ≤ κ) (hc : CofinalCountable κ)
    (hlt : κ < 𝔠) : ¬ SetTheoreticFlagship.EfimovProblem := by
  obtain ⟨X, _, hi, hk, ht, -, hseq, hπ⟩ := exists_compactum hs hc
  intro hE
  rcases hE X hi hk ht with h | ⟨e, he⟩
  · exact hseq h
  obtain ⟨K, -, ⟨p, hp⟩, hK⟩ :=
    Solutions.TbeOp0562.exists_isClosed_continuum_le_topPiCharacterAt
  exact ((hK ⟨p, hp⟩).trans (hπ K _ (he.comp IsEmbedding.subtypeVal) ⟨p, hp⟩)).not_gt hlt

end Assembly

end TopologyByExample.EfimovSplitting
