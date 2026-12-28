/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchLift

/-!
# Single-factor consequences of the joint selection

Each finite family of visible observations can retain any specified
countable set of indices. For one factor we use this to retain infinite
multiplicity. For an injective sequence retain all its terms and split
at an omitted node on the limit branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open BinarySplitting (Code Rows numbers SplitsImage)

open Topology Filter TopologicalSpace

variable {X N T : Type} {B : Tree X N T} {d : Plan N T} {f : Bool → N → Ink}

/-- Simultaneous selection, allowing countably many requests per visible pattern. -/
def Rich (B : Tree X N T) (d : Plan N T) (f : Bool → N → Ink) : Prop :=
  ∀ (ι : Type) (x : Bool → ι → X), (∀ b, Injective (x b)) →
    ∀ seed : Bool → Finset (N × T) → Set ι, (∀ b F, (seed b F).Countable) →
    ∃ C K, Selection B d f x C K ∧ ∀ b F, Visible K F → seed b F ⊆ C

/-- The original splitting principle supplies all the required selections. -/
theorem rich [Countable T] {path : X → OmegaOne → N} (s : Schedule path)
    (ht : B.time = s.time) (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (hn : #N ≤ 𝔠)
    (hx : #X ≤ 𝔠) (hd : Causal s d) (S : Rows) (hS : S.Splitting) :
    ∃ f, Rich B d f := by
  classical
  obtain ⟨n⟩ : Nonempty (N ↪ Code) := (le_def _ _).mp (by rwa [mk_set_nat])
  obtain ⟨p⟩ := pack_exists (T := T) hn
  obtain ⟨a, ha⟩ := d.prepare s hc hn hd p S
  let f (b : Bool) (t : N) (m : ℕ) := S.row (a ((b, t), m))
  refine ⟨f, fun ι x hi seed hs ↦ ?_⟩
  obtain ⟨e⟩ : Nonempty (ι ↪ Code) := (le_def _ _).mp (by
    rw [mk_set_nat]
    exact (mk_le_of_injective (hi false)).trans hx)
  let M (i j : ι) := ⋃ b, B.mark (x b i) (x b j)
  let A (F : Finset N) := ⋃ b, ⋃ G ∈ parts ((F : Set N) ×ˢ (univ : Set T)), seed b G
  have hm (i j) : (M i j).Countable := countable_iUnion fun b ↦ B.few _ _
  have hA (F : Finset N) : (A F).Countable := countable_iUnion fun b ↦
    (count_parts (F.countable_toSet.prod countable_univ)).biUnion fun G _ ↦ hs b G
  obtain ⟨C, K, L, h, hp⟩ := select p (occurs B.raw x) a B.cone M A B.short hm hA n e S hS
  refine ⟨C, K, ⟨h.small, h.narrow, h.lower, ?_, ?_⟩, ?_⟩
  · rintro b _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ t ht
    exact h.marked i hi j hj (mem_iUnion.mpr ⟨b, ht⟩)
  · intro b t ho F hF
    rw [← restricted h]
    have hv : F ∈ parts (Plan.earlier s b t) := by
      rw [ht] at hF
      exact fun q hq ↦ hF q hq
    have hh := ha L _ (hp b) b t (h.outside t ho b) F hv
    exact ⟨hh.first, fun hN u _ hε ↦ IntervalSplitting.plateaus_of_rows hh.more hN u hε⟩
  · intro b F hv i hi
    apply h.seeded (F.image Prod.fst) ?_ (mem_iUnion.mpr ⟨b, mem_iUnion₂.mpr
      ⟨F, fun q hq ↦ ⟨Finset.mem_image_of_mem _ hq, trivial⟩, hi⟩⟩)
    intro t ht
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp ht
    exact hv q hq

variable (V : ∀ b, Factor B d b (f b))

/-- Holding a finite list of tests is open. -/
theorem open_holds (b : Bool) (F : Finset (N × T)) :
    letI := (V b).top
    IsOpen {y | Holds (V b).test y F} := by
  let _ := (V b).top
  have he : {y | Holds (V b).test y F} = ⋂ q ∈ F, {y | (V b).test y q} := by
    ext; simp [Holds]
  rw [he]
  exact isOpen_biInter_finset fun q _ ↦ (V b).op q

private theorem one_side {ι : Type} {x : ι → X} (hx : Injective x) {C : Set ι} {K : Set N}
    (h : Selection B d f (fun _ ↦ x) C K) (b : Bool) (z : X)
    (base : ∀ F, Holds B.raw z F → Visible K F →
      {i ∈ C | Holds (V b).test (x i) F}.Infinite)
    (F : Finset (N × T)) (hv : Holds B.raw z F) :
    {i ∈ C | Holds (V b).test (x i) F}.Infinite := by
  classical
  let G (u : Bool) := if u = b then F else ∅
  have hg (u : Bool) : Holds B.raw z (G u) := by
    unfold G
    split
    · exact hv
    · simp [Holds]
  have ha (u : Bool) : G u ≠ ∅ → u = b := fun hn ↦ by_contra fun he ↦ hn (ite_eq_right he)
  have hbase (H : Bool → Finset (N × T)) (hr : ∀ u, Holds B.raw z (H u))
      (hm : ∀ u, H u ≠ ∅ → u = b)
      (hc : (∀ u, u = b → Visible K (H u)) ∨
        (∀ u, u = b) ∧ ∃ u, Visible K (H u)) : Hits V (fun _ ↦ x) C H := by
    have hk : Visible K (H b) := hc.elim (fun hh ↦ hh b rfl) fun hh ↦
      (show (!b) ≠ b by cases b <;> decide).elim (hh.1 (!b))
    apply (base (H b) (hr b) hk).mono
    rintro i ⟨hi, hi'⟩
    refine ⟨hi, fun u q hq ↦ ?_⟩
    obtain rfl := hm u (Finset.ne_empty_of_mem hq)
    exact hi' q hq
  apply (lift_hits V (fun _ ↦ hx) h (fun _ ↦ z) (· = b) hbase G hg ha).mono
  exact fun i hi ↦ ⟨hi.1, by simpa only [G, ite_eq_left rfl] using hi.2 b⟩

private theorem many {ι : Type} (A : Set ι) :
    ∃ D : Set ι, D.Countable ∧ D ⊆ A ∧ (A ⊆ D ∨ D.Infinite) := by
  rcases A.finite_or_infinite with h | h
  · exact ⟨A, h.countable, Subset.rfl, Or.inl Subset.rfl⟩
  obtain ⟨D, hD, hc, hi⟩ := h.exists_subset_countable_infinite
  exact ⟨D, hc, hD, Or.inr hi⟩

/-- Every branch factor is hereditarily separable. -/
theorem single_hs (h : Rich B d f) (b : Bool) :
    letI := (V b).top
    HereditarilySeparableSpace X := by
  let _ := (V b).top
  constructor
  intro A
  choose D hc hd hm using fun F ↦ many {i : A | Holds B.raw i.val F}
  obtain ⟨C, K, hC, hs⟩ := h A (fun _ ↦ Subtype.val) (fun _ ↦ Subtype.val_injective)
    (fun _ ↦ D) (fun _ ↦ hc)
  refine ⟨C, hC.small, fun x ↦ ?_⟩
  by_cases hx : x ∈ C
  · exact subset_closure hx
  have hb (F) (hr : Holds B.raw x.val F) (hv : Visible K F) :
      {i ∈ C | Holds (V b).test i.val F}.Infinite := by
    have hinf := (hm F).resolve_left fun ha ↦ hx (hs b F hv (ha hr))
    exact hinf.mono fun i hi ↦ ⟨hs b F hv hi,
      fun q hq ↦ (V b).along _ q (hd F hi q hq)⟩
  rw [closure_subtype, mem_closure_iff]
  intro U ho hu
  obtain ⟨F, hF, hU⟩ := (V b).base _ _ ho hu
  obtain ⟨i, hi, hi'⟩ := (one_side V Subtype.val_injective hC b _ hb F hF).nonempty
  exact ⟨_, hU _ hi', mem_image_of_mem _ hi⟩

/-- No injective sequence converges in either factor. -/
theorem single_noSeq (h : Rich B d f) (b : Bool) :
    letI := (V b).top
    ¬ HasNontrivialConvergentSequence X := by
  let _ := (V b).top
  rintro ⟨x, z, hx, ht⟩
  obtain ⟨C, K, hC, hs⟩ := h ℕ (fun _ ↦ x) (fun _ ↦ hx)
    (fun _ _ ↦ univ) (fun _ _ ↦ countable_univ)
  have hall : Set.univ ⊆ C := hs b ∅ (by simp [Visible])
  obtain ⟨y, q, r, hq, hr, hk, hdis, hlo⟩ := (V b).change z K hC.narrow
  have hb (F) (hy : Holds B.raw y F) (hv : Visible K F) :
      {i ∈ C | Holds (V b).test (x i) F}.Infinite := by
    have hz : Holds (V b).test z F := by
      intro u hu
      refine (V b).along _ _ (hlo u (hy u hu) ?_)
      rcases lt_trichotomy (B.time (b, u.1)) (B.time (b, q.1)) with hl | he | hl
      · exact hl
      · exact (hk ((show u.1 = q.1 from (Prod.mk.inj (B.time.injective he)).2) ▸ hv u hu)).elim
      exact (hk (hC.down _ (hv u hu) (B.line b y q u hq (hy u hu) hl))).elim
    obtain ⟨n, hn⟩ := eventually_atTop.mp (ht ((open_holds V b F).mem_nhds hz))
    exact infinite_of_forall_exists_gt fun i ↦ ⟨max n (i+1), ⟨hall trivial,
      hn _ (le_max_left _ _)⟩, lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_right _ _)⟩
  have hi := one_side V hx hC b y hb {q} (by simpa [Holds])
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht (((V b).op r).mem_nhds ((V b).along _ _ hr)))
  obtain ⟨i, ⟨_, hi'⟩, hl⟩ := hi.exists_gt n
  exact hdis _ (hi' q (by simp)) (hn i hl.le)

end TopologyByExample.OpenProblems.Resolved.CohenProducts
