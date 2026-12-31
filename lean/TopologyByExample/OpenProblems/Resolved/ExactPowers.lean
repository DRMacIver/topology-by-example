/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import all TopologyByExample.OpenProblems.Resolved.MixedLines
import TopologyByExample.OpenProblems.Resolved.LadderPoints
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact

/-!
# Prescribing Lindelöf and paracompact finite powers

For any positive k ≤ m we construct a Tychonoff space whose Lindelöf and paracompact
positive finite powers stop at k and m respectively (TBE-OP-1194). We refine the method
of Deklan Webster's MixedLines construction. A colouring controls which ordinary points
survive in each component. Two different diagonals witness the two failures, with
one of them consisting of isolated tuples and the other obstructing local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ExactPowers

open Set Filter Topology TopologicalSpace Cardinal MixedLines

section Labeling

variable {L : Type} {n : ℕ}

private def coherent (v : Fin n → L) (y : Fin n → ℝ) : Prop :=
  ∀ i j, y i = y j → v i = v j

private def Rich (f : ℝ → L) : Prop :=
  ∀ (n : ℕ) (F : Set (Fin (n + 1) → ℝ)) (v : Fin (n + 1) → L),
    IsClosed F → ¬ Thin F → (∀ y ∈ F, coherent v y) → ∃ y ∈ F, ∀ i, f (y i) = v i

private abbrev Request (L : Type) :=
  Σ t : MixedLines.Task, Fin (t.val.1 + 1) → L

private theorem requests_le [Finite L] : #(Request L) ≤ 𝔠 := by
  rw [Request, mk_sigma]
  calc
    _ ≤ Cardinal.sum fun _ : MixedLines.Task ↦ ℵ₀ :=
      sum_le_sum _ _ fun _ ↦ (lt_aleph0_of_finite _).le
    _ ≤ 𝔠 := by
      rw [sum_const, lift_uzero, lift_uzero]
      exact (mul_le_mul_left MixedLines.mk_task ℵ₀).trans
        (Cardinal.mul_eq_left aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero).le

/-- For every request choose a witness tuple, with pairwise disjoint ranges. -/
private theorem representatives [Finite L] :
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

private theorem exists_rich (L : Type) [Finite L] [Nonempty L] : ∃ f : ℝ → L, Rich f := by
  classical
  obtain ⟨y, hy, hd⟩ := representatives (L := L)
  have h (r : ℝ) : ∃ a : L, ∀ t : Request L, coherent t.2 (y t) →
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


private theorem Rich.hits {f : ℝ → L} (hf : Rich f) (p : L)
    {B : Set ℝ} (hb : ¬ B.Countable) : ∃ x ∈ closure B, f x = p := by
  let F := (fun z : Fin 1 → ℝ ↦ z 0) ⁻¹' closure B
  have hc : IsClosed F := isClosed_closure.preimage (continuous_apply 0)
  have hn : ¬ Thin F := by
    rintro ⟨S, hs, h⟩
    apply hb
    apply (hs 0).mono
    intro x hx
    obtain ⟨i, hi⟩ := h (fun _ ↦ x) (subset_closure hx)
    rwa [Fin.eq_zero i] at hi
  obtain ⟨z, hz, he⟩ := hf 0 F (fun _ ↦ p) hc hn fun _ _ _ _ _ ↦ rfl
  exact ⟨z 0, hz, he 0⟩

/-- Every colour class has full sumset, so in particular is uncountable. -/
private theorem Rich.uncountable {f : ℝ → L} (hf : Rich f) (p : L) :
    ¬ {r | f r = p}.Countable := by
  intro hc
  apply not_countable_univ (α := ℝ)
  apply ((hc.prod hc).image (fun u ↦ u.1 + u.2)).mono
  intro r _
  let F := {z : Fin 2 → ℝ | z 0 + z 1 = r}
  have hcl : IsClosed F := isClosed_eq ((continuous_apply 0).add (continuous_apply 1))
    continuous_const
  have hn : ¬ Thin F := by
    rintro ⟨S, hs, h⟩
    apply not_countable_univ (α := ℝ)
    apply ((hs 0).union ((hs 1).image (fun x ↦ r - x))).mono
    intro x _
    let z (i : Fin 2) := if i = 0 then x else r - x
    have hz : z ∈ F := by
      change z 0 + z 1 = r
      simp [z]
    obtain ⟨i, hi⟩ := h z hz
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr ⟨r - x, hi, sub_sub_cancel r x⟩
  obtain ⟨z, hz, he⟩ := hf 1 F (fun _ ↦ p) hcl hn fun _ _ _ _ _ ↦ rfl
  exact ⟨(z 0, z 1), ⟨he 0, he 1⟩, hz⟩

private theorem open_coherent (v : Fin n → L) : IsOpen {z : Fin n → ℝ | coherent v z} := by
  classical
  unfold coherent
  simp only [ofPred_forall]
  apply isOpen_iInter_of_finite
  intro i
  apply isOpen_iInter_of_finite
  intro j
  by_cases h : v i = v j
  · simp [h]
  · simpa [h] using (isOpen_ne_fun (continuous_apply (A := fun _ : Fin n ↦ ℝ) i)
      (continuous_apply j))


/-- Outside countably many hyperplanes, each tuple in a closed set omitting all
permitted labelings must itself impose incompatible equality constraints. -/
private theorem Rich.obstruction [Finite L] {f : ℝ → L} (hf : Rich f)
    (F : Set (Fin (n + 1) → ℝ)) (hc : IsClosed F) (B : Fin (n + 1) → L → Prop)
    (hb : ∀ y ∈ F, ¬ ∀ i, B i (f (y i))) :
    ∃ T : Set ℝ, T.Countable ∧ ∀ y ∈ F, ∀ v, (∀ i, B i (v i)) → coherent v y →
      ∃ i, y i ∈ T := by
  classical
  let I := {p : (Fin (n + 1) → L) × ↥(countableBasis (Fin (n + 1) → ℝ)) //
    (∀ i, B i (p.1 i)) ∧ closure p.2.val ⊆ {y | coherent p.1 y}}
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
    exists_mem_nhds_isClosed_subset ((open_coherent v).mem_nhds hco)
  obtain ⟨U, hu, hyu, huv⟩ := (isBasis_countableBasis _).exists_subset_of_mem_open
    (mem_interior_iff_mem_nhds.mpr hm) isOpen_interior
  let p : I := ⟨(v, ⟨U, hu⟩), hv, (closure_minimal (huv.trans interior_subset) hcl).trans hsub⟩
  obtain ⟨i, hi⟩ := hw p y ⟨hy, subset_closure hyu⟩
  exact ⟨i, mem_iUnion₂.mpr ⟨p, i, hi⟩⟩

end Labeling

private abbrev Tag (k m : ℕ) := Fin (k + 1) ⊕ Fin (m + 1)
private abbrev Ink (k m : ℕ) := Option (Fin (k + 1) × Fin (m + 1))

variable {k m n : ℕ} {f : ℝ → Ink k m}

private def allowed (c : Tag k m) : Ink k m → Prop
  | none => True
  | some (i, j) => c ≠ .inl i ∧ c ≠ .inr j

private structure Pt (f : ℝ → Ink k m) : Type where
  tag : Tag k m
  val : ℝ
  ok : allowed tag (f val)

private theorem Pt.ext {x y : Pt f} (h₁ : x.tag = y.tag) (h₂ : x.val = y.val) : x = y := by
  cases x; cases y; congr

private def special (x : Pt f) : Prop := f x.val = none ∧ x.tag ≠ .inr (Fin.last m)

/-- The sum of mixed lines, with the blank values isolated in all but the last component. -/
private instance : TopologicalSpace (Pt f) where
  IsOpen G := ∀ x ∈ G, ¬ special x → ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧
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

private theorem isolated {x : Pt f} (hx : special x) : IsOpen ({x} : Set (Pt f)) := by
  rintro y (rfl : y = x) hn
  exact (hn hx).elim

private theorem real_cont : Continuous (Pt.val : Pt f → ℝ) :=
  ⟨fun S hs _ hx _ ↦ ⟨S, hs, hx, fun _ _ h ↦ h⟩⟩

private theorem tag_cont : Continuous (Pt.tag : Pt f → Tag k m) := by
  refine ⟨fun S _ x hx _ ↦ ⟨univ, isOpen_univ, trivial, fun y he _ ↦ ?_⟩⟩
  exact show y.tag ∈ S from he.symm ▸ (show x.tag ∈ S from hx)

private instance : T2Space (Pt f) := T2Space.of_injective_continuous
  (f := fun x ↦ (x.tag, x.val)) (fun _ _ h ↦ Pt.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
  (tag_cont.prodMk real_cont)

private instance : RegularSpace (Pt f) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x S hs
  by_cases h : special x
  · exact ⟨{x}, (isolated h).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (mem_of_mem_nhds hs)⟩
  obtain ⟨G, hgs, ho, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, hu, hxu, hsub⟩ := ho x hx h
  obtain ⟨V, hv, hc, hvu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hxu)
  have ht : ({x.tag} : Set (Tag k m)) ∈ 𝓝 x.tag :=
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

private theorem completed_isolated {x : Fin n → Pt f} {j : Fin n} {i : Fin (k + 1)}
    (ht : (x j).tag = .inl i) (hv : (x j).val ∈ completed x) :
    IsOpen ({x j} : Set (Pt f)) :=
  isolated ⟨completed_blank hv, by rw [ht]; simp⟩

private theorem completed_persists (x : Fin n → Pt f) :
    ∀ᶠ y in 𝓝 x, completed x ⊆ completed y := by
  apply (completed_finite x).eventually_all.mpr
  intro r hr
  apply eventually_all.mpr
  intro i
  obtain ⟨j, ht, hv⟩ := hr i
  have hh := completed_isolated ht (hv.symm ▸ hr)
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
    · have ho := completed_isolated hx.1 hx.2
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

private theorem missing {T : Type} {r : ℕ} (hn : n ≤ r)
    (label : Fin (r + 1) → T) (hi : Function.Injective label) (c : Fin n → T) :
    ∃ i, ∀ j, c j ≠ label i := by
  by_contra! h
  choose g hg using h
  have he : Function.Injective g := fun i j hij ↦ hi <| (hg i).symm.trans
    ((congrArg c hij).trans (hg j))
  have hc := Fintype.card_le_of_injective g he
  simp at hc
  omega

private theorem no_completed (hn : n ≤ k) (x : Fin n → Pt f) : completed x = ∅ := by
  obtain ⟨i, hi⟩ := missing hn Sum.inl Sum.inl_injective fun j ↦ (x j).tag
  apply eq_empty_of_forall_notMem
  intro r hr
  obtain ⟨j, hj, _⟩ := hr i
  exact hi j hj

private def permitted (c : Tag k m) (v : Ink k m) : Prop := v ≠ none ∧ allowed c v

private theorem compatible_labels (hn : n ≤ m) {x : Fin n → Pt f}
    (hx : ∀ r, r ∉ completed x) :
    ∃ v : Fin n → Ink k m, (∀ i, permitted (x i).tag (v i)) ∧
      coherent v (fun i ↦ (x i).val) := by
  have h (r : ℝ) : ∃ a : Fin (k + 1), ∀ j, (x j).val = r → (x j).tag ≠ .inl a := by
    by_contra! he
    apply hx r
    intro i
    obtain ⟨j, hj, ht⟩ := he i
    exact ⟨j, ht, hj⟩
  choose a ha using h
  obtain ⟨b, hb⟩ := missing hn Sum.inr Sum.inr_injective fun j ↦ (x j).tag
  exact ⟨fun i ↦ some (a (x i).val, b), fun i ↦ ⟨by simp, ha _ i rfl, hb i⟩,
    fun i j he ↦ congrArg (fun r ↦ some (a r, b)) he⟩

end Completed

section Lindelof

private theorem ordinary_fibres (hf : Rich f) (hn : n + 1 ≤ m) {S : Set ℝ}
    {ι : Type} (U : ι → Set (Fin (n + 1) → Pt f)) (ho : ∀ i, IsOpen (U i))
    (hu : {x | completed x ⊆ S} ⊆ ⋃ i, U i) (c : Fin (n + 1) → Tag k m) :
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
    choose W hw hx hsub using fun i ↦ (hv i).1 _ (hv i).2 fun h ↦ (x.property i).2 h.1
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
  obtain ⟨T, ht, ht'⟩ := hf.obstruction F (isOpen_iUnion hV).isClosed_compl
    (fun i ↦ permitted (c i)) hm
  refine ⟨T, j '' L, ht, hl.image j, fun x hxc hxm ↦ ?_⟩
  by_cases h : (fun i ↦ (x i).val) ∈ ⋃ z, V z
  · rw [← hlv] at h
    obtain ⟨z, hzl, hxz⟩ := mem_iUnion₂.mp h
    exact Or.inr (mem_iUnion₂.mpr ⟨j z, mem_image_of_mem _ hzl, hVU z x hxc hxz⟩)
  · obtain ⟨v, hv, hco⟩ := compatible_labels hn hxm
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
  have hc : ((Set.univ : Set (Tag k m)) ×ˢ T).Countable := countable_univ.prod ht
  apply (hc.preimage hg).mono
  intro p hp
  exact show g p ∈ (Set.univ : Set (Tag k m)) ×ˢ T from ⟨mem_univ _, hp⟩

/-- Restricting completed values to a countable set gives a Lindelöf subspace. -/
private theorem lindelof_on (hf : Rich f) {S : Set ℝ} (hs : S.Countable) :
    ∀ n : ℕ, n ≤ m → IsLindelof {x : Fin n → Pt f | completed x ⊆ S}
  | 0, _ => (Set.to_countable _).isLindelof
  | n + 1, hn => by
    classical
    have ih := lindelof_on hf hs n (Nat.le_of_succ_le hn)
    apply isLindelof_of_countable_subcover
    intro ι U ho hu
    choose T J ht hj hx using ordinary_fibres hf hn U ho hu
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

private theorem lindelof (hf : Rich f) (hkm : k ≤ m) (hn : n ≤ k) :
    LindelofSpace (Fin n → Pt f) := by
  have he : {x : Fin n → Pt f | completed x ⊆ ∅} = Set.univ :=
    eq_univ_of_forall fun x ↦ (no_completed hn x).subset
  exact ⟨he ▸ lindelof_on hf countable_empty n (hn.trans hkm)⟩

private theorem paracompact (hf : Rich f) (hn : n ≤ m) :
    ParacompactSpace (Fin n → Pt f) := by
  apply CompactHausdorff.paracompactSpace_of_clopen_lindelof_partition
    (P := fun S ↦ {x : Fin n → Pt f | completed x = S}) completed_clopen
  · exact fun _ _ h ↦ disjoint_left.mpr fun _ hx hy ↦ h (Eq.trans (Eq.symm hx) hy)
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨completed x, rfl⟩
  · intro S
    by_cases hs : S.Countable
    · exact (lindelof_on hf hs n hn).of_isClosed_subset (completed_clopen S).isClosed
        fun _ h ↦ Eq.subset h
    · have he : {x : Fin n → Pt f | completed x = S} = ∅ := by
        apply eq_empty_of_forall_notMem
        intro x hx
        exact hs (hx ▸ (completed_finite x).countable)
      rw [he]
      exact isLindelof_empty

end Lindelof

section Failures

private abbrev Blank (f : ℝ → Ink k m) := {r // f r = none}

private def pt (a : Blank f) (c : Tag k m) : Pt f :=
  ⟨c, a.val, by rw [a.property]; trivial⟩

private theorem not_lindelof (hf : Rich f) : ¬ LindelofSpace (Fin (k + 1) → Pt f) := by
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

private theorem subpower {X : Type} [TopologicalSpace X] [T2Space X] {r : ℕ} (hn : r + 1 ≤ n) :
    ∃ e : (Fin (r + 1) → X) → (Fin n → X), IsClosedEmbedding e := by
  classical
  let i := Fin.castLE hn
  have hi : Function.Injective i := fun _ _ h ↦
    Fin.ext (congrArg (Fin.val (n := n)) h)
  let e (x : Fin (r + 1) → X) (j : Fin n) := x (Function.invFun i j)
  let p (x : Fin n → X) (j : Fin (r + 1)) := x (i j)
  have hp : Function.LeftInverse p e := fun x ↦ funext fun j ↦
    congrArg x (Function.leftInverse_invFun hi j)
  exact ⟨e, hp.isClosedEmbedding (continuous_pi fun _ ↦ continuous_apply _)
    (continuous_pi fun _ ↦ continuous_apply _)⟩

private def diag (a : Blank f) (i : Fin (m + 1)) := pt a (.inr i)

private theorem closed_diag : IsClosed (range (diag (f := f))) := by
  let D := {z : Fin (m + 1) → Pt f | ∀ i : Fin (m + 1),
    (z i).tag = .inr i ∧ (z i).val = (z 0).val}
  have hc : IsClosed D := by
    simp only [D, ofPred_forall, ofPred_and]
    exact isClosed_iInter fun i ↦
      (isClosed_eq (tag_cont.comp (continuous_apply i)) continuous_const).inter
        (isClosed_eq (real_cont.comp (continuous_apply i)) (real_cont.comp (continuous_apply 0)))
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
    exact ⟨⟨_, h⟩, funext fun i ↦ Pt.ext (hz i).1.symm (hz i).2.symm⟩
  · rintro ⟨a, rfl⟩ i
    exact ⟨rfl, rfl⟩

private def vary (a : Blank f) (x : Pt f) (i : Fin (m + 1)) :=
  if i = Fin.last m then x else diag a i

private theorem continuous_vary (a : Blank f) : Continuous (vary a) := by
  apply continuous_pi
  intro i
  by_cases hi : i = Fin.last m
  · simp only [vary, ite_eq_left hi]
    exact continuous_id
  · simp only [vary, ite_eq_right hi]
    exact continuous_const

private theorem vary_self (a : Blank f) : vary a (diag a (Fin.last m)) = diag a := by
  funext i
  by_cases hi : i = Fin.last m <;> simp [vary, hi]


private theorem uniform_interval (hf : Rich f)
    (V : Blank f → Set (Fin (m + 1) → Pt f)) (hv : ∀ a, IsOpen (V a))
    (hd : ∀ a, diag a ∈ V a) :
    ∃ B : Set ℝ, ¬ B.Countable ∧ ∃ y : Pt f, y.tag = .inr (Fin.last m) ∧
      ∀ r ∈ B, ∃ a : Blank f, a.val = r ∧ vary a y ∈ V a := by
  classical
  have h (a : Blank f) : ∃ b : countableBasis ℝ, a.val ∈ b.val ∧
      ∀ y : Pt f, y.tag = .inr (Fin.last m) → y.val ∈ b.val → vary a y ∈ V a := by
    have ho := (hv a).preimage (continuous_vary a)
    have hm : diag a (Fin.last m) ∈ vary a ⁻¹' V a := by
      rw [mem_preimage, vary_self]
      exact hd a
    obtain ⟨U, hu, ha, he⟩ := ho _ hm fun hs ↦ hs.2 rfl
    obtain ⟨W, hw, haw, hwu⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open ha hu
    exact ⟨⟨W, hw⟩, haw, fun y hy hym ↦ he y hy (hwu hym)⟩
  choose b hb he using h
  let B (i : countableBasis ℝ) := Subtype.val '' {a : Blank f | b a = i}
  have hn : ∃ i, ¬ (B i).Countable := by
    by_contra! hc
    apply hf.uncountable none
    apply (countable_iUnion hc).mono
    intro r hr
    exact mem_iUnion.mpr ⟨b ⟨r, hr⟩, ⟨r, hr⟩, rfl, rfl⟩
  obtain ⟨i, hi⟩ := hn
  have hne : (B i).Nonempty := by
    by_contra h
    exact hi ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)
  obtain ⟨_, a, ha, rfl⟩ := hne
  let y := diag a (Fin.last m)
  have hym : y.val ∈ i.val := (show b a = i from ha) ▸ hb a
  refine ⟨B i, hi, y, rfl, ?_⟩
  rintro _ ⟨d, hd, rfl⟩
  exact ⟨d, rfl, he d y rfl ((show b d = i from hd).symm ▸ hym)⟩

/-- At a suitable nonblank limit in the first m components the purported expansion
cannot be locally finite. -/
private theorem no_expansion (hf : Rich f)
    (V : Blank f → Set (Fin (m + 1) → Pt f)) (hv : ∀ a, IsOpen (V a))
    (hd : ∀ a, diag a ∈ V a) : ¬ LocallyFinite V := by
  classical
  intro hlf
  obtain ⟨B, hB, y, hy, h⟩ := uniform_interval hf V hv hd
  obtain ⟨b, hbc, hb⟩ := hf.hits (some (0, Fin.last m)) hB
  let z (i : Fin (m + 1)) : Pt f :=
    if hi : i = Fin.last m then y else
      ⟨.inr i, b, by
        rw [hb]
        exact ⟨by simp, fun h ↦ hi (Sum.inr.inj h)⟩⟩
  obtain ⟨T, ht, hfin⟩ := hlf z
  obtain ⟨W, hwt, hw, hz⟩ := mem_nhds_iff.mp ht
  obtain ⟨u, hu, hsub⟩ := isOpen_pi_iff'.mp hw z hz
  have hit (i : Fin (m + 1)) :
      ∀ᶠ r in 𝓝 b, ∀ a : Blank f, a.val = r → vary a y i ∈ u i := by
    by_cases hi : i = Fin.last m
    · exact Eventually.of_forall fun a _ _ ↦ by simpa [vary, hi, z] using (hu i).2
    · have hn : ¬ special (z i) := fun hs ↦ by simpa [z, hi, hb] using hs.1
      obtain ⟨O, ho, hbo, he⟩ := (hu i).1 _ (hu i).2 hn
      have hm : b ∈ O := by simpa [z, hi] using hbo
      filter_upwards [ho.mem_nhds hm] with r hr
      intro a ha
      apply he
      · simp [vary, z, hi, diag, pt]
      · simpa [vary, hi, diag, pt, ha] using hr
  let D := {a | (V a ∩ T).Nonempty}
  have hd : b ∉ Subtype.val '' D := by
    rintro ⟨a, _, rfl⟩
    simp [a.property] at hb
  have hdn := (hfin.image Subtype.val).isClosed.isOpen_compl.mem_nhds hd
  obtain ⟨r, ⟨hr, hrd⟩, hrb⟩ := mem_closure_iff_nhds.mp hbc _
    (inter_mem (eventually_all.mpr hit) hdn)
  obtain ⟨a, ha, hva⟩ := h r hrb
  exact hrd ⟨a, ⟨vary a y, hva, hwt (hsub fun i _ ↦ hr i a ha)⟩, ha⟩

private theorem not_paracompact (hf : Rich f) (hm : 1 ≤ m) :
    ¬ ParacompactSpace (Fin (m + 1) → Pt f) := by
  intro hp
  let U (a : Blank f) := {z : Fin (m + 1) → Pt f | z 0 = diag a 0}
  have ho (a : Blank f) : IsOpen (U a) := by
    have hi : special (diag a 0) :=
      ⟨a.property, fun h ↦ by
        have e : (0 : Fin (m + 1)) = Fin.last m := Sum.inr.inj h
        have h' := congrArg Fin.val e
        simp at h'
        omega⟩
    exact (isolated hi).preimage (continuous_apply (A := fun _ : Fin (m + 1) ↦ Pt f) 0)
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

/-- For every positive k ≤ m there is a Tychonoff space whose positive finite
powers are Lindelöf exactly through k and paracompact exactly through m. -/
public theorem op1194 : HoustonAndNadlerContinua.PrzymusinskiExactParacompactAndLindelofPowers := by
  intro k m hk hkm
  obtain ⟨f, hf⟩ := exists_rich (Ink k m)
  have : LindelofSpace (Fin 1 → Pt f) := lindelof hf hkm hk
  have : LindelofSpace (Pt f) :=
    LindelofSpace.of_continuous_surjective (continuous_apply (0 : Fin 1))
      (fun p ↦ ⟨fun _ ↦ p, rfl⟩)
  refine ⟨Pt f, inferInstance, inferInstance, fun n _ ↦ ⟨?_, paracompact hf⟩,
    fun n _ ↦ ⟨?_, lindelof hf hkm⟩⟩
  · intro hp
    by_contra! hn
    obtain ⟨_, he⟩ := subpower (X := Pt f) hn
    exact not_paracompact hf (hk.trans hkm) he.paracompactSpace
  · intro hl
    by_contra! hn
    obtain ⟨_, he⟩ := subpower (X := Pt f) hn
    exact not_lindelof hf he.LindelofSpace

end TopologyByExample.OpenProblems.Resolved.ExactPowers
