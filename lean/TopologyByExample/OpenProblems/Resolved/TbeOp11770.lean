/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
import all TopologyByExample.OpenProblems.Resolved.ExactPowers
import all TopologyByExample.OpenProblems.Resolved.MixedLines
import TopologyByExample.OpenProblems.Resolved.LadderPoints
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact

/-!
# All finite powers paracompact, the countable power not

For every positive `k` there is a Tychonoff space all of whose finite powers are paracompact,
whose countable power is not paracompact, and whose positive finite powers are Lindelöf exactly
through `k` (TBE-OP-11770, the case `m = ω` of Przymusiński's question, Houston Problem 138).

The space is a topological sum of `k + 1` components `A i` and countably many components `D j`,
all made of reals. A colouring of the reals by a countable palette, meeting every closed set of
a finite power that is not covered by countably many coordinate hyperplanes, decides which
ordinary points lie in which component. The uncoloured values lie in every component and are
isolated there. Since there are infinitely many components `D j`, some component always misses
the labels of a finite tuple, so every finite power splits into clopen Lindelöf pieces. In the
countable power the diagonal through all the `D j` is closed and discrete, and a basic
neighbourhood restricts only finitely many coordinates, so it has no locally finite open
expansion.

The argument refines the construction of
`TopologyByExample.OpenProblems.Resolved.ExactPowers`, whose colouring lemmas and subpower
embedding are reused. The proofs for countable label sets and the space construction adapt
code from that module by David R. MacIver.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Resolved
open TopologyByExample.OpenProblems.Resolved.MixedLines

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11770

section Labeling

variable {L : Type} {n : ℕ}

private abbrev Request (L : Type) :=
  Σ t : MixedLines.Task, Fin (t.val.1 + 1) → L

private theorem requests_le [Countable L] : #(Request L) ≤ 𝔠 := by
  rw [Request, mk_sigma]
  calc
    _ ≤ Cardinal.sum fun _ : MixedLines.Task ↦ ℵ₀ :=
      sum_le_sum _ _ fun _ ↦ mk_le_aleph0
    _ ≤ 𝔠 := by
      rw [sum_const, lift_uzero, lift_uzero]
      exact (mul_le_mul_left MixedLines.mk_task ℵ₀).trans
        (Cardinal.mul_eq_left aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero).le

/-- For every request choose a witness tuple, with pairwise disjoint ranges. -/
private theorem representatives [Countable L] :
    ∃ y : (t : Request L) → Fin (t.1.val.1 + 1) → ℝ,
      (∀ t, y t ∈ t.1.val.2) ∧
      ∀ s t, s ≠ t → Disjoint (range (y s)) (range (y t)) := by
  classical
  let I := continuum.{0}.ord.ToType
  have hi : #I = 𝔠 := by simp [I]
  obtain ⟨e⟩ := le_def _ _ |>.mp ((requests_le (L := L)).trans hi.ge)
  let P (A : I → Set ℝ) (i : I) (B : Set ℝ) : Prop :=
    B.Finite ∧ (∀ j < i, Disjoint B (A j)) ∧
      ∀ t : Request L, e t = i → ∃ y ∈ t.1.val.2, range y = B
  have step (A : I → Set ℝ) (i : I) (ha : ∀ j < i, P A j (A j)) : ∃ B, P A i B := by
    by_cases h : i ∈ range e
    · let Z := ⋃ j : Iio i, A j.val
      have hseg : #(Iio i) < 𝔠 := (mk_Iio_lt i (by simp [I])).trans_eq hi
      have hz : #Z < 𝔠 := by
        refine (mk_iUnion_le _).trans_lt ?_
        have hb : (⨆ j : Iio i, #(A j.val)) ≤ ℵ₀ :=
          ciSup_le' fun j ↦ ((ha _ j.property).1.lt_aleph0).le
        exact (mul_le_mul_right hb _).trans_lt
          (mul_lt_of_lt aleph0_le_continuum hseg aleph0_lt_continuum)
      obtain ⟨t, rfl⟩ := h
      obtain ⟨y, hy, hzy⟩ := MixedLines.exists_avoiding t.1.property.1 t.1.property.2 hz
      refine ⟨range y, finite_range _, fun j hj ↦ disjoint_left.mpr ?_, fun s hs ↦ ?_⟩
      · rintro _ ⟨k, rfl⟩ h
        exact hzy k (mem_iUnion.mpr ⟨⟨j, hj⟩, h⟩)
      · obtain rfl := e.injective hs
        exact ⟨y, hy, rfl⟩
    · exact ⟨∅, finite_empty, fun _ _ ↦ by simp, fun t ht ↦ (h ⟨t, ht⟩).elim⟩
  obtain ⟨A, ha⟩ := LadderPoints.exists_recursive P
    (fun _ _ _ _ he h ↦ ⟨h.1, fun j hj ↦ he j hj ▸ h.2.1 j hj, h.2.2⟩) step
  choose y hy he using fun t ↦ (ha (e t)).2.2 t rfl
  refine ⟨y, hy, fun s t h ↦ ?_⟩
  rw [he, he]
  rcases lt_or_gt_of_ne (e.injective.ne h) with hl | hg
  · exact ((ha _).2.1 _ hl).symm
  · exact (ha _).2.1 _ hg

private theorem exists_rich (L : Type) [Countable L] [Nonempty L] :
    ∃ f : ℝ → L, ExactPowers.Rich f := by
  classical
  obtain ⟨y, hy, hd⟩ := representatives (L := L)
  have h (r : ℝ) : ∃ a : L, ∀ t : Request L, ExactPowers.coherent t.2 (y t) →
      ∀ i, y t i = r → a = t.2 i := by
    by_cases h : ∃ (s : Request L) (j : Fin (s.1.val.1 + 1)), y s j = r
    · obtain ⟨s, j, rfl⟩ := h
      refine ⟨s.2 j, fun t ht i he ↦ ?_⟩
      have : s = t := by
        by_contra hn
        exact disjoint_left.mp (hd s t hn) (mem_range_self j) ⟨i, he⟩
      subst t
      exact ht _ _ he.symm
    · exact ⟨Classical.arbitrary L, fun s _ i he ↦ (h ⟨s, i, he⟩).elim⟩
  choose f hf using h
  refine ⟨f, fun n F v hc hn hp ↦ ?_⟩
  let t : Request L := ⟨⟨⟨n, F⟩, hc, hn⟩, v⟩
  exact ⟨y t, hy t, fun i ↦ hf _ t (hp (y t) (hy t)) i rfl⟩

/-- Outside countably many hyperplanes, each tuple in a closed set omitting all
permitted labelings must itself impose incompatible equality constraints. -/
private theorem obstruction [Countable L] {f : ℝ → L} (hf : ExactPowers.Rich f)
    (F : Set (Fin (n + 1) → ℝ)) (hc : IsClosed F) (B : Fin (n + 1) → L → Prop)
    (hb : ∀ y ∈ F, ¬ ∀ i, B i (f (y i))) :
    ∃ T : Set ℝ, T.Countable ∧ ∀ y ∈ F, ∀ v, (∀ i, B i (v i)) → ExactPowers.coherent v y →
      ∃ i, y i ∈ T := by
  classical
  let I := {p : (Fin (n + 1) → L) × ↥(countableBasis (Fin (n + 1) → ℝ)) //
    (∀ i, B i (p.1 i)) ∧ closure p.2.val ⊆ {y | ExactPowers.coherent p.1 y}}
  have : Countable ↥(countableBasis (Fin (n + 1) → ℝ)) :=
    (countable_countableBasis _).to_subtype
  have ht (p : I) : Thin (F ∩ closure p.val.2.val) := by
    by_contra hn
    obtain ⟨y, ⟨hy, _⟩, he⟩ := hf n _ p.val.1 (hc.inter isClosed_closure) hn
      fun _ h ↦ p.property.2 h.2
    exact hb y hy fun i ↦ (he i).symm ▸ p.property.1 i
  unfold Thin at ht
  choose S hs hw using ht
  refine ⟨⋃ p, ⋃ i, S p i, countable_iUnion fun p ↦ countable_iUnion (hs p), ?_⟩
  intro y hy v hv hco
  obtain ⟨V, hm, hcl, hsub⟩ :=
    exists_mem_nhds_isClosed_subset ((ExactPowers.open_coherent v).mem_nhds hco)
  obtain ⟨U, hu, hyu, huv⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open
    (mem_interior_iff_mem_nhds.mpr hm) isOpen_interior
  let p : I := ⟨(v, ⟨U, hu⟩), hv, (closure_minimal (huv.trans interior_subset) hcl).trans hsub⟩
  obtain ⟨i, hi⟩ := hw p y ⟨hy, subset_closure hyu⟩
  exact ⟨i, mem_iUnion₂.mpr ⟨p, i, hi⟩⟩

end Labeling

private abbrev Tag (k : ℕ) := Fin (k + 1) ⊕ ℕ
private abbrev Ink (k : ℕ) := Option (Fin (k + 1) × ℕ)

variable {k n : ℕ} {f : ℝ → Ink k}

private def allowed (c : Tag k) : Ink k → Prop
  | none => True
  | some (i, j) => c ≠ .inl i ∧ c ≠ .inr j

private structure Pt (f : ℝ → Ink k) : Type where
  tag : Tag k
  val : ℝ
  ok : allowed tag (f val)

private theorem Pt.ext {x y : Pt f} (h₁ : x.tag = y.tag) (h₂ : x.val = y.val) : x = y := by
  cases x; cases y; congr

/-- The sum of mixed lines, with the blank values isolated in every component. -/
private instance : TopologicalSpace (Pt f) where
  IsOpen G := ∀ x ∈ G, f x.val ≠ none → ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧
    ∀ y : Pt f, y.tag = x.tag → y.val ∈ U → y ∈ G
  isOpen_univ _ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv x hx hn := by
    obtain ⟨U, ho, h, he⟩ := hu x hx.1 hn
    obtain ⟨V, hp, k, hf⟩ := hv x hx.2 hn
    exact ⟨U ∩ V, ho.inter hp, ⟨h, k⟩, fun y hy hy' ↦ ⟨he y hy hy'.1, hf y hy hy'.2⟩⟩
  isOpen_sUnion _ h x hx hn := by
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, h, he⟩ := h V hv x hxv hn
    exact ⟨U, ho, h, fun y hy hy' ↦ mem_sUnion.mpr ⟨V, hv, he y hy hy'⟩⟩

private theorem isolated {x : Pt f} (hx : f x.val = none) : IsOpen ({x} : Set (Pt f)) := by
  rintro y (rfl : y = x) hn
  exact (hn hx).elim

private theorem real_cont : Continuous (Pt.val : Pt f → ℝ) :=
  ⟨fun S hs _ hx _ ↦ ⟨S, hs, hx, fun _ _ h ↦ h⟩⟩

private theorem tag_cont : Continuous (Pt.tag : Pt f → Tag k) := by
  refine ⟨fun S _ x hx _ ↦ ⟨univ, isOpen_univ, trivial, fun y he _ ↦ ?_⟩⟩
  exact show y.tag ∈ S from he.symm ▸ (show x.tag ∈ S from hx)

private instance : T2Space (Pt f) := T2Space.of_injective_continuous
  (f := fun x ↦ (x.tag, x.val)) (fun _ _ h ↦ Pt.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
  (tag_cont.prodMk real_cont)

private instance : RegularSpace (Pt f) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x S hs
  by_cases h : f x.val = none
  · exact ⟨{x}, (isolated h).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (mem_of_mem_nhds hs)⟩
  obtain ⟨G, hgs, ho, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, hu, hxu, hsub⟩ := ho x hx h
  obtain ⟨V, hv, hc, hvu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hxu)
  have ht : ({x.tag} : Set (Tag k)) ∈ 𝓝 x.tag :=
    (isOpen_discrete _).mem_nhds rfl
  exact ⟨Pt.tag ⁻¹' {x.tag} ∩ Pt.val ⁻¹' V,
    inter_mem (tag_cont.continuousAt ht) (real_cont.continuousAt hv),
    (isClosed_singleton.preimage tag_cont).inter (hc.preimage real_cont),
    fun y hy ↦ hgs (hsub y hy.1 (hvu hy.2))⟩

section Completed

private def completed (x : Fin n → Pt f) : Set ℝ :=
  {r | ∀ i : Fin (k + 1), ∃ j, (x j).tag = .inl i ∧ (x j).val = r}

private theorem completed_finite (x : Fin n → Pt f) : (completed x).Finite := by
  apply (finite_range (fun j ↦ (x j).val)).subset
  intro r hr
  obtain ⟨j, _, hj⟩ := hr 0
  exact ⟨j, hj⟩

private theorem completed_blank {x : Fin n → Pt f} {r : ℝ} (hr : r ∈ completed x) :
    f r = none := by
  cases h : f r with
  | none => rfl
  | some p =>
    obtain ⟨j, ht, hv⟩ := hr p.1
    have he := (x j).ok
    rw [hv, h] at he
    exact (he.1 ht).elim

private theorem completed_isolated {x : Fin n → Pt f} {j : Fin n}
    (hv : (x j).val ∈ completed x) : IsOpen ({x j} : Set (Pt f)) :=
  isolated (completed_blank hv)

private theorem completed_persists (x : Fin n → Pt f) :
    ∀ᶠ y in 𝓝 x, completed x ⊆ completed y := by
  apply (completed_finite x).eventually_all.mpr
  intro r hr
  apply eventually_all.mpr
  intro i
  obtain ⟨j, ht, hv⟩ := hr i
  have hh := completed_isolated (x := x) (j := j) (hv.symm ▸ hr)
  filter_upwards [((continuous_apply j).continuousAt (x := x)) (hh.mem_nhds rfl)] with y hy
  exact ⟨j, by rw [show y j = x j from hy]; exact ⟨ht, hv⟩⟩

private theorem completed_shrinks (x : Fin n → Pt f) :
    ∀ᶠ y in 𝓝 x, completed y ⊆ completed x := by
  let W (j : Fin n) := {z : Fin n → Pt f | (z j).tag = .inl 0 ∧ (z j).val ∈ completed z}
  have hw (j : Fin n) : IsClosed (W j) := by
    rw [show W j = {z : Fin n → Pt f | (z j).tag = .inl 0} ∩
        {z | ∀ i : Fin (k + 1), ∃ l, (z l).tag = .inl i ∧ (z l).val = (z j).val} from rfl]
    refine (isClosed_eq (tag_cont.comp (continuous_apply j)) continuous_const).inter ?_
    simp only [ofPred_forall, ofPred_exists, ofPred_and]
    apply isClosed_iInter
    intro i
    apply isClosed_iUnion_of_finite
    intro l
    exact (isClosed_eq (tag_cont.comp (continuous_apply l)) continuous_const).inter
      (isClosed_eq (real_cont.comp (continuous_apply l)) (real_cont.comp (continuous_apply j)))
  have h (j : Fin n) : ∀ᶠ y in 𝓝 x, y ∈ W j → (y j).val ∈ completed x := by
    by_cases hx : x ∈ W j
    · have ho := completed_isolated hx.2
      filter_upwards [((continuous_apply j).continuousAt (x := x)) (ho.mem_nhds rfl)] with y hy
      rw [show y j = x j from hy]
      exact fun _ ↦ hx.2
    · filter_upwards [(hw j).isOpen_compl.mem_nhds hx] with y hy
      exact fun hn ↦ (hy hn).elim
  filter_upwards [eventually_all.mpr h] with y hy
  intro r hr
  obtain ⟨j, ht, hv⟩ := hr 0
  exact hv ▸ hy j ⟨ht, hv.symm ▸ hr⟩

private theorem completed_closed (S : Set ℝ) :
    IsClosed {x : Fin n → Pt f | completed x ⊆ S} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  filter_upwards [completed_persists x] with y hy
  exact fun hn ↦ hx (hy.trans hn)

private theorem completed_clopen (S : Set ℝ) :
    IsClopen {x : Fin n → Pt f | completed x = S} := by
  have h (x : Fin n → Pt f) : ∀ᶠ y in 𝓝 x, completed y = completed x :=
    ((completed_shrinks x).and (completed_persists x)).mono fun _ hy ↦ hy.1.antisymm hy.2
  constructor
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    filter_upwards [h x] with y hy
    exact fun he ↦ hx (hy.symm.trans he)
  · rw [isOpen_iff_mem_nhds]
    intro x hx
    filter_upwards [h x] with y hy
    exact hy.trans hx

private theorem no_completed (hn : n ≤ k) (x : Fin n → Pt f) : completed x = ∅ := by
  obtain ⟨i, hi⟩ := ExactPowers.missing hn Sum.inl Sum.inl_injective fun j ↦ (x j).tag
  apply eq_empty_of_forall_notMem
  intro r hr
  obtain ⟨j, hj, _⟩ := hr i
  exact hi j hj

private def permitted (c : Tag k) (v : Ink k) : Prop := v ≠ none ∧ allowed c v

private theorem compatible_labels {x : Fin n → Pt f} (hx : ∀ r, r ∉ completed x) :
    ∃ v : Fin n → Ink k, (∀ i, permitted (x i).tag (v i)) ∧
      ExactPowers.coherent v (fun i ↦ (x i).val) := by
  have h (r : ℝ) : ∃ a : Fin (k + 1), ∀ j, (x j).val = r → (x j).tag ≠ .inl a := by
    by_contra! he
    apply hx r
    intro i
    obtain ⟨j, hj, ht⟩ := he i
    exact ⟨j, ht, hj⟩
  choose a ha using h
  have hfin : ((Sum.inr : ℕ → Tag k) ⁻¹' range fun j ↦ (x j).tag).Finite :=
    (finite_range _).preimage Sum.inr_injective.injOn
  obtain ⟨b, hb⟩ := hfin.exists_notMem
  refine ⟨fun i ↦ some (a (x i).val, b), fun i ↦ ⟨by simp, ha _ i rfl, fun h ↦ hb ⟨i, h⟩⟩,
    fun i j he ↦ congrArg (fun r ↦ some (a r, b)) he⟩

end Completed

section Lindelof

private theorem ordinary_fibres (hf : ExactPowers.Rich f) {S : Set ℝ}
    {ι : Type} (U : ι → Set (Fin (n + 1) → Pt f)) (ho : ∀ i, IsOpen (U i))
    (hu : {x | completed x ⊆ S} ⊆ ⋃ i, U i) (c : Fin (n + 1) → Tag k) :
    ∃ (T : Set ℝ) (J : Set ι), T.Countable ∧ J.Countable ∧
      ∀ x : Fin (n + 1) → Pt f, (∀ i, (x i).tag = c i) → (∀ r, r ∉ completed x) →
        (∃ i, (x i).val ∈ T) ∨ x ∈ ⋃ j ∈ J, U j := by
  classical
  let D := {x : Fin (n + 1) → Pt f // ∀ i, (x i).tag = c i ∧ f (x i).val ≠ none}
  have hb (x : D) : ∃ (j : ι) (V : Set (Fin (n + 1) → ℝ)),
      IsOpen V ∧ (fun i ↦ (x.val i).val) ∈ V ∧
      ∀ y : Fin (n + 1) → Pt f, (∀ i, (y i).tag = c i) →
        (fun i ↦ (y i).val) ∈ V → y ∈ U j := by
    have hxs : completed x.val ⊆ S := by
      intro r hr
      obtain ⟨j, _, hj⟩ := hr 0
      exact ((x.property j).2 (hj.symm ▸ completed_blank hr)).elim
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hu hxs)
    obtain ⟨V, hv, hs⟩ := isOpen_pi_iff'.mp (ho j) x.val hj
    choose W hw hx hsub using fun i ↦ (hv i).1 _ (hv i).2 (x.property i).2
    refine ⟨j, univ.pi W, isOpen_set_pi finite_univ fun i _ ↦ hw i, fun i _ ↦ hx i, ?_⟩
    exact fun y ht hy ↦ hs fun i _ ↦
      hsub i _ ((ht i).trans (x.property i).1.symm) (hy i trivial)
  choose j V hV hxV hVU using hb
  obtain ⟨L, hl, hlv⟩ := TopologicalSpace.isOpen_iUnion_countable V hV
  let F := (⋃ x, V x)ᶜ
  have hm (y : Fin (n + 1) → ℝ) (hy : y ∈ F) : ¬ ∀ i, permitted (c i) (f (y i)) := by
    intro h
    let x : D := ⟨fun i ↦ ⟨c i, y i, (h i).2⟩, fun i ↦ ⟨rfl, (h i).1⟩⟩
    exact hy (mem_iUnion.mpr ⟨x, hxV x⟩)
  obtain ⟨T, ht, ht'⟩ := obstruction hf F (isOpen_iUnion hV).isClosed_compl
    (fun i ↦ permitted (c i)) hm
  refine ⟨T, j '' L, ht, hl.image j, fun x hxc hxm ↦ ?_⟩
  by_cases h : (fun i ↦ (x i).val) ∈ ⋃ z, V z
  · rw [← hlv] at h
    obtain ⟨z, hzl, hxz⟩ := mem_iUnion₂.mp h
    exact Or.inr (mem_iUnion₂.mpr ⟨j z, mem_image_of_mem _ hzl, hVU z x hxc hxz⟩)
  · obtain ⟨v, hv, hco⟩ := compatible_labels hxm
    exact Or.inl (ht' _ h v (fun i ↦ hxc i ▸ hv i) hco)

private theorem fixed_coordinate {S : Set ℝ}
    (ih : IsLindelof {x : Fin n → Pt f | completed x ⊆ S})
    (i : Fin (n + 1)) (p : Pt f) :
    IsLindelof {x : Fin (n + 1) → Pt f | completed x ⊆ S ∧ x i = p} := by
  have hi : Continuous fun z : Fin n → Pt f ↦ (i.insertNth p z : Fin (n + 1) → Pt f) :=
    Continuous.finInsertNth i continuous_const continuous_id
  apply (ih.image hi).of_isClosed_subset
  · rw [ofPred_and]
    exact (completed_closed _).inter (isClosed_eq (continuous_apply i) continuous_const)
  rintro x ⟨hx, rfl⟩
  refine ⟨i.removeNth x, ?_, i.insertNth_self_removeNth x⟩
  intro r hr
  apply hx
  intro a
  obtain ⟨j, hj⟩ := hr a
  exact ⟨i.succAbove j, hj⟩

private theorem countable_preimage {T : Set ℝ} (ht : T.Countable) :
    (Pt.val ⁻¹' T : Set (Pt f)).Countable := by
  let g (p : Pt f) := (p.tag, p.val)
  have hg : Function.Injective g := fun _ _ h ↦ Pt.ext (congrArg Prod.fst h) (congrArg Prod.snd h)
  have hc : ((Set.univ : Set (Tag k)) ×ˢ T).Countable := countable_univ.prod ht
  apply (hc.preimage hg).mono
  intro p hp
  exact show g p ∈ (Set.univ : Set (Tag k)) ×ˢ T from ⟨mem_univ _, hp⟩

/-- Restricting completed values to a countable set gives a Lindelöf subspace. -/
private theorem lindelof_on (hf : ExactPowers.Rich f) {S : Set ℝ} (hs : S.Countable) :
    ∀ n : ℕ, IsLindelof {x : Fin n → Pt f | completed x ⊆ S}
  | 0 => (Set.to_countable _).isLindelof
  | n + 1 => by
    classical
    have ih := lindelof_on hf hs n
    apply isLindelof_of_countable_subcover
    intro ι U ho hu
    choose T J ht hj hx using ordinary_fibres hf U ho hu
    let B := S ∪ ⋃ c, T c
    have hb : B.Countable := hs.union (countable_iUnion ht)
    let L := ⋃ i : Fin (n + 1), ⋃ p ∈ Pt.val ⁻¹' B,
      {x : Fin (n + 1) → Pt f | completed x ⊆ S ∧ x i = p}
    have hl : IsLindelof L := isLindelof_iUnion fun i ↦
      (countable_preimage hb).isLindelof_biUnion fun p _ ↦ fixed_coordinate ih i p
    have hls : L ⊆ {x | completed x ⊆ S} := by
      intro x h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      obtain ⟨p, _, hp⟩ := mem_iUnion₂.mp hi
      exact hp.1
    obtain ⟨V, hv, hcov⟩ := hl.elim_countable_subcover U ho (hls.trans hu)
    refine ⟨V ∪ ⋃ c, J c, hv.union (countable_iUnion hj), fun x hxs ↦ ?_⟩
    by_cases h : ∃ i, (x i).val ∈ B
    · obtain ⟨i, hi⟩ := h
      have hxl : x ∈ L := mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨x i, hi, hxs, rfl⟩⟩
      obtain ⟨j, hjv, hjx⟩ := mem_iUnion₂.mp (hcov hxl)
      exact mem_iUnion₂.mpr ⟨j, Or.inl hjv, hjx⟩
    · have ha (r : ℝ) (hr : r ∈ completed x) : False := by
        obtain ⟨i, _, hi⟩ := hr 0
        exact h ⟨i, Or.inl (hi.symm ▸ hxs hr)⟩
      let c (i : Fin (n + 1)) := (x i).tag
      rcases hx c x (fun _ ↦ rfl) ha with ⟨i, hi⟩ | h'
      · exact (h ⟨i, Or.inr (mem_iUnion.mpr ⟨c, hi⟩)⟩).elim
      · obtain ⟨j, hjc, hjx⟩ := mem_iUnion₂.mp h'
        exact mem_iUnion₂.mpr ⟨j, Or.inr (mem_iUnion.mpr ⟨c, hjc⟩), hjx⟩

private theorem lindelof (hf : ExactPowers.Rich f) (hn : n ≤ k) :
    LindelofSpace (Fin n → Pt f) := by
  have he : {x : Fin n → Pt f | completed x ⊆ ∅} = Set.univ :=
    eq_univ_of_forall fun x ↦ (no_completed hn x).subset
  exact ⟨he ▸ lindelof_on hf countable_empty n⟩

private theorem paracompact (hf : ExactPowers.Rich f) (n : ℕ) :
    ParacompactSpace (Fin n → Pt f) := by
  apply TopologyByExample.CompactHausdorff.paracompactSpace_of_clopen_lindelof_partition
    (P := fun S ↦ {x : Fin n → Pt f | completed x = S}) completed_clopen
  · exact fun _ _ h ↦ disjoint_left.mpr fun _ hx hy ↦ h (Eq.trans (Eq.symm hx) hy)
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨completed x, rfl⟩
  · intro S
    by_cases hs : S.Countable
    · exact (lindelof_on hf hs n).of_isClosed_subset (completed_clopen S).isClosed
        fun _ h ↦ Eq.subset h
    · have he : {x : Fin n → Pt f | completed x = S} = ∅ := by
        apply eq_empty_of_forall_notMem
        intro x hx
        exact hs (hx ▸ (completed_finite x).countable)
      rw [he]
      exact isLindelof_empty

end Lindelof

section Failures

private abbrev Blank (f : ℝ → Ink k) := {r // f r = none}

private def pt (a : Blank f) (c : Tag k) : Pt f :=
  ⟨c, a.val, by rw [a.property]; trivial⟩

private theorem not_lindelof (hf : ExactPowers.Rich f) :
    ¬ LindelofSpace (Fin (k + 1) → Pt f) := by
  intro h
  let V (S : Set ℝ) := {x : Fin (k + 1) → Pt f | completed x = S}
  obtain ⟨T, ht, hu⟩ := h.isLindelof_univ.elim_countable_subcover V
    (fun S ↦ (completed_clopen S).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨completed x, rfl⟩)
  apply hf.uncountable none
  apply (ht.preimage (f := fun r : ℝ ↦ ({r} : Set ℝ)) singleton_injective).mono
  intro r hr
  let x (i : Fin (k + 1)) := pt (f := f) ⟨r, hr⟩ (.inl i)
  obtain ⟨S, hs, hx⟩ := mem_iUnion₂.mp (hu (mem_univ x))
  have he : completed x = {r} := by
    ext t
    constructor
    · intro h
      obtain ⟨j, _, hj⟩ := h 0
      exact hj.symm
    · rintro (rfl : t = r) i
      exact ⟨i, rfl, rfl⟩
  change ({r} : Set ℝ) ∈ T
  rw [he.symm.trans hx]
  exact hs

private def diag (a : Blank f) (j : ℕ) : Pt f := pt a (.inr j)

private theorem closed_diag : IsClosed (range (diag (f := f))) := by
  let D := {z : ℕ → Pt f | ∀ j : ℕ, (z j).tag = .inr j ∧ (z j).val = (z 0).val}
  have hc : IsClosed D := by
    simp only [D, ofPred_forall, ofPred_and]
    exact isClosed_iInter fun j ↦
      (isClosed_eq (tag_cont.comp (continuous_apply j)) continuous_const).inter
        (isClosed_eq (real_cont.comp (continuous_apply j)) (real_cont.comp (continuous_apply 0)))
  suffices he : D = range (diag (f := f)) by rwa [← he]
  ext z
  constructor
  · intro hz
    have h : f (z 0).val = none := by
      cases he : f (z 0).val with
      | none => rfl
      | some p =>
        have ht := (z p.2).ok
        rw [(hz p.2).2, he] at ht
        exact (ht.2 (hz p.2).1).elim
    exact ⟨⟨_, h⟩, funext fun j ↦ Pt.ext (hz j).1.symm (hz j).2.symm⟩
  · rintro ⟨a, rfl⟩ j
    exact ⟨rfl, rfl⟩

/-- The points of the diagonal have no locally finite open expansion. -/
private theorem no_expansion (hf : ExactPowers.Rich f) (V : Blank f → Set (ℕ → Pt f))
    (hv : ∀ a, IsOpen (V a)) (hd : ∀ a, diag a ∈ V a) : ¬ LocallyFinite V := by
  classical
  intro hlf
  have h (a : Blank f) : ∃ m : ℕ, ∀ y : ℕ → Pt f, (∀ j < m, y j = diag a j) → y ∈ V a := by
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp (hv a) _ (hd a)
    refine ⟨I.sup id + 1, fun y hy ↦ hsub fun j hj ↦ ?_⟩
    rw [hy j (Nat.lt_succ_of_le (Finset.le_sup (f := id) hj))]
    exact (hu j hj).2
  choose m hm using h
  let B (i : ℕ) := Subtype.val '' {a : Blank f | m a = i}
  have hn : ∃ i, ¬ (B i).Countable := by
    by_contra! hc
    apply hf.uncountable none
    apply (countable_iUnion hc).mono
    intro r hr
    exact mem_iUnion.mpr ⟨m ⟨r, hr⟩, ⟨r, hr⟩, rfl, rfl⟩
  obtain ⟨i, hi⟩ := hn
  have hne : (B i).Nonempty := by
    by_contra h
    exact hi ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)
  obtain ⟨_, a₀, -, -⟩ := hne
  obtain ⟨b, hbc, hb⟩ := hf.hits (some (0, i)) hi
  let z (j : ℕ) : Pt f :=
    if hj : j < i then
      ⟨.inr j, b, by
        rw [hb]
        exact ⟨by simp, fun h ↦ hj.ne (Sum.inr.inj h)⟩⟩
    else diag a₀ j
  obtain ⟨T, ht, hfin⟩ := hlf z
  obtain ⟨W, hwt, hw, hz⟩ := mem_nhds_iff.mp ht
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hw z hz
  have hit : ∀ᶠ r in 𝓝 b, ∀ j ∈ I, j < i → ∀ a : Blank f, a.val = r → diag a j ∈ u j := by
    refine I.eventually_all.mpr fun j hj ↦ ?_
    by_cases hji : j < i
    swap
    · exact Eventually.of_forall fun _ h ↦ (hji h).elim
    have he : z j = ⟨.inr j, b, by
        rw [hb]
        exact ⟨by simp, fun h ↦ hji.ne (Sum.inr.inj h)⟩⟩ := dite_eq_left hji
    obtain ⟨O, ho, hbo, hsubO⟩ := (hu j hj).1 _ (hu j hj).2 (by rw [he]; simp [hb])
    rw [he] at hbo hsubO
    filter_upwards [ho.mem_nhds hbo] with r hr
    exact fun _ a ha ↦ hsubO (diag a j) rfl (show a.val ∈ O by rw [ha]; exact hr)
  let D := {a | (V a ∩ T).Nonempty}
  have hbd : b ∉ Subtype.val '' D := by
    rintro ⟨a, _, rfl⟩
    simp [a.property] at hb
  have hdn := (hfin.image Subtype.val).isClosed.isOpen_compl.mem_nhds hbd
  obtain ⟨r, ⟨hr, hrd⟩, hrb⟩ := mem_closure_iff_nhds.mp hbc _ (inter_mem hit hdn)
  obtain ⟨a, ha, rfl⟩ := hrb
  let y (j : ℕ) : Pt f := if j < i then diag a j else z j
  have hyV : y ∈ V a := hm a y fun j hj ↦ ite_eq_left (hj.trans_eq ha)
  have hyW : y ∈ W := by
    refine hsub fun j hj ↦ ?_
    by_cases hji : j < i
    · rw [show y j = diag a j from ite_eq_left hji]
      exact hr j hj hji a rfl
    · rw [show y j = z j from ite_eq_right hji]
      exact (hu j hj).2
  exact hrd ⟨a, ⟨y, hyV, hwt hyW⟩, rfl⟩

private theorem not_paracompact (hf : ExactPowers.Rich f) : ¬ ParacompactSpace (ℕ → Pt f) := by
  intro hp
  let U (a : Blank f) := {z : ℕ → Pt f | z 0 = diag a 0}
  have ho (a : Blank f) : IsOpen (U a) :=
    (isolated (x := diag a 0) a.property).preimage (continuous_apply (A := fun _ : ℕ ↦ Pt f) 0)
  have hs : range (diag (f := f)) ⊆ ⋃ a, U a := by
    rintro _ ⟨a, rfl⟩
    exact mem_iUnion.mpr ⟨a, rfl⟩
  obtain ⟨V, hv, hg, hl, he⟩ := precise_refinement_set closed_diag U ho hs
  refine no_expansion hf V hv ?_ hl
  intro a
  obtain ⟨b, hb⟩ := mem_iUnion.mp (hg (mem_range_self a))
  have h : a = b := Subtype.ext (congrArg Pt.val (show diag a 0 = diag b 0 from he b hb))
  exact h.symm ▸ hb

end Failures

/-- For every positive `k` there is a Tychonoff space with all finite powers paracompact, the
countable power not paracompact, and the positive finite powers Lindelöf exactly through `k`. -/
public theorem proved :
    SourceVariants.PrzymusinskiAllFinitePowersParacompactExactLindelofPowers := by
  intro k hk
  obtain ⟨f, hf⟩ := exists_rich (Ink k)
  have : LindelofSpace (Fin 1 → Pt f) := lindelof hf hk
  have : LindelofSpace (Pt f) :=
    LindelofSpace.of_continuous_surjective (continuous_apply (0 : Fin 1))
      (fun p ↦ ⟨fun _ ↦ p, rfl⟩)
  refine ⟨Pt f, inferInstance, inferInstance, paracompact hf, not_paracompact hf,
    fun n _ ↦ ⟨fun hl ↦ ?_, lindelof hf⟩⟩
  by_contra! hn
  obtain ⟨_, he⟩ := ExactPowers.subpower (X := Pt f) hn
  exact not_lindelof hf he.LindelofSpace

end TopologyByExample.OpenProblems.Resolved.TbeOp11770
