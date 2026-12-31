/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FiniteMasks.Choose
public import TopologyByExample.OpenProblems.Resolved.Masks.Characters

/-!
# A graph capturing finite powers under CH

Schedule every countable array of finite tuples. Whenever zero lies in the closure
of the projection to the earlier characters, select a convergent sequence and
protect the corresponding limits through all later stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ


namespace TopologyByExample.OpenProblems.Resolved.FiniteMasks

open RowForms Masks SequentialMasks

/-- Positions visible after a specified shift. -/
def visible (χ : Character) (j : ℕ) := shift j ⁻¹' hits χ

/-- All finite powers of the graph admit selection from countable sets at zero,
and the characters jointly detect every array using unboundedly many rows. -/
structure Witness (χ : Family) : Prop where
  rows : ∀ i r, ∀ᶠ k in atTop, χ i (unit r k) = 0
  detects : ∀ S : Set I, (∀ i j, (S ∩ visible (χ i) j).Finite) → BddAbove (Prod.fst '' S)
  captures : ∀ N (a : ℕ → Fin N → K),
    (0 : Fin N → P) ∈ closure (range fun n b ↦ liftPoint χ (a n b)) →
    ∃ t : ℕ → ℕ, ∀ b, Tendsto (fun n ↦ liftPoint χ (a (t n) b)) atTop (𝓝 0)

private theorem bounded {C : Set Character} {S : Set I} (hs : (stretched C).small S)
    (h : ∀ χ ∈ C, ∀ j, (S ∩ visible χ j).Finite) : BddAbove (Prod.fst '' S) := by
  obtain ⟨T,k,⟨p,D,hd,hdc,hp⟩,ht⟩ := hs
  have hf := hd.biUnion fun χ hχ ↦ (finite_Iic k).biUnion fun j _ ↦ h χ (hdc hχ) j
  obtain ⟨q, hq⟩ := (hf.image Prod.fst).bddAbove
  refine ⟨max p q, ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  obtain ⟨j,hj,he⟩ := ht i hi
  rcases hp _ he with hh | ⟨χ,hχ,hx⟩
  · exact hh.le.trans (le_max_left _ _)
  exact (hq ⟨i,mem_iUnion₂.mpr ⟨χ,hχ,mem_iUnion₂.mpr ⟨j,hj,hi,hx⟩⟩,rfl⟩).trans
    (le_max_right _ _)

private abbrev Index := OmegaOne ≃ OmegaOne × ℕ

private abbrev before (e : Index) (α : OmegaOne) := {i | (e i).1 < α}

private theorem countable_before (e : Index) (α : OmegaOne) : (before e α).Countable := by
  apply (((OmegaOne.countable_Iio α).prod (countable_univ (α := ℕ))).image e.symm).mono
  exact fun i hi ↦ ⟨e i, ⟨hi,mem_univ _⟩, e.symm_apply_apply _⟩

private abbrev Base (e : Index) (α : OmegaOne) := K × (before e α → F)

private abbrev Node := (ℕ → Character) × Set (ℕ → K)

private def oldRows {α : OmegaOne} (s : Iio α → Node) := ⋃ i, range (s i).1

private def oldSeq {α : OmegaOne} (s : Iio α → Node) := ⋃ i, (s i).2

private def view (e : Index) {α : OmegaOne} (s : Iio α → Node) (v : K) : Base e α :=
  (v, fun i ↦ (s ⟨(e i).1, i.property⟩).1 (e i).2 v)

private structure Stage (e : Index) {N : ℕ} (a : ℕ → Fin N → K) (S : Set I) {α : OmegaOne}
    (s : Iio α → Node) (q : Node) : Prop where
  selected : (0 : Fin N → Base e α) ∈ closure (range fun n b ↦ view e s (a n b)) →
    ∃ t : ℕ → ℕ, (∀ b, Tendsto (fun n ↦ view e s (a (t n) b)) atTop (𝓝 0)) ∧
      (∀ m, Fits (a ∘ t) (q.1 m)) ∧ ∀ χ, admits (oldSeq s ∪ q.2) χ → Fits (a ∘ t) χ
  finite : q.2.Finite
  null : ∀ w ∈ q.2, Tendsto w atTop (𝓝 0)
  compatible : ∀ n, admits (oldSeq s) (q.1 n)
  suitable : Suitable (stretched (oldRows s ∪ range q.1)) (oldSeq s ∪ q.2)
  detects : (∀ χ ∈ oldRows s ∪ range q.1, ∀ j, (S ∩ visible χ j).Finite) →
    BddAbove (Prod.fst '' S)

private theorem step (e : Index) {α : OmegaOne} (s : Iio α → Node)
    (ha : Suitable (stretched (oldRows s)) (oldSeq s)) (hc : (oldSeq s).Countable)
    (hz : ∀ w ∈ oldSeq s, Tendsto w atTop (𝓝 0)) {N : ℕ} (a : ℕ → Fin N → K) (S : Set I) :
    ∃ q, Stage e a S s q := by
  classical
  have : Countable (before e α) := (countable_before e α).to_subtype
  let H := (0 : Fin N → Base e α) ∈ closure (range fun n b ↦ view e s (a n b))
  have aux : ∃ z : ℕ → Fin N → K, (∀ b, Tendsto (fun n ↦ z n b) atTop (𝓝 0)) ∧
      (H → ∃ t : ℕ → ℕ, z = a ∘ t ∧ ∀ b, Tendsto (fun n ↦ view e s (z n b)) atTop (𝓝 0)) := by
    by_cases h : H
    · obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h
      choose t he using hu
      have ht' (b) : Tendsto (fun n ↦ view e s (a (t n) b)) atTop (𝓝 0) :=
        (tendsto_pi_nhds.mp ht b).congr fun n ↦ (congrFun (he n) b).symm
      exact ⟨a ∘ t,fun b ↦ (ht' b).fst_nhds,fun _ ↦ ⟨t,rfl,ht'⟩⟩
    exact ⟨0,fun _ ↦ tendsto_const_nhds,fun hh ↦ (h hh).elim⟩
  obtain ⟨z,hu,ht⟩ := aux
  obtain ⟨D,V,g,hd,hv,hn,had,hg,hs,hp⟩ := protect ha hc hz z hu Finset.univ
  have hfit (χ : Character) (h : admits (oldSeq s ∪ V) χ) : Fits (z ∘ g) χ :=
    fun b ↦ hp χ h b (Finset.mem_univ _)
  obtain ⟨χ, hχ, hr, hdet⟩ := detect hs (hc.union hv.countable)
    (fun w h ↦ h.elim (hz w) (hn w)) S
  obtain ⟨f, he⟩ := (hd.insert χ).exists_eq_range (insert_nonempty _ _)
  have hsub : D ⊆ range f := he ▸ subset_insert χ D
  have hf (n) : admits (oldSeq s) (f n) ∧ Fits (z ∘ g) (f n) := by
    have h : f n ∈ insert χ D := by rw [he]; exact mem_range_self _
    rcases h with h | h
    · rw [show f n = χ from h]
      exact ⟨admits_mono subset_union_left ⟨hχ,hr⟩,hfit χ ⟨hχ,hr⟩⟩
    exact had _ h
  refine ⟨(f,V), ?_, hv, hn, fun n ↦ (hf n).1,
    lift_suitable (union_subset_union_right _ hsub) hs, ?_⟩
  · intro h
    obtain ⟨t,rfl,ht'⟩ := ht h
    exact ⟨t ∘ g,fun b ↦ (ht' b).comp hg,fun n ↦ (hf n).2,hfit⟩
  intro h
  have hx : χ ∈ range f := by rw [← he]; exact mem_insert _ _
  have hξ : {i ∈ S | χ (unit i.1 i.2) ≠ 0}.Finite := h χ (.inr hx) 0
  exact bounded (hdet hξ) fun ξ hξ ↦ h ξ ((union_subset_union_right _ hsub) hξ)

private abbrev Request := Σ N : ℕ, ℕ → Fin N → K

private theorem recurse (e : Index) (a : OmegaOne → Request) (S : OmegaOne → Set I) :
    ∃ p : OmegaOne → Node, ∀ α,
      Stage e (a α).2 (S α) (α := α) (fun i ↦ p i.val) (p α) := by
  classical
  let Valid {α : OmegaOne} (s : Iio α → Node) :=
    Suitable (stretched (oldRows s)) (oldSeq s) ∧ (oldSeq s).Countable ∧
      ∀ w ∈ oldSeq s, Tendsto w atTop (𝓝 0)
  have ex (α : OmegaOne) (s : Iio α → Node) :
      ∃ q, Valid s → Stage e (a α).2 (S α) s q := by
    by_cases h : Valid s
    · obtain ⟨q, hq⟩ := step e s h.1 h.2.1 h.2.2 (a α).2 (S α)
      exact ⟨q, fun _ ↦ hq⟩
    exact ⟨(0,∅), fun hv ↦ (h hv).elim⟩
  obtain ⟨p,hp⟩ := select (E := Node) (fun α s q ↦ Valid s → Stage e (a α).2 (S α) s q) ex
  refine ⟨p, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    let t (β : OmegaOne) (i : Iio β) := p i.val
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    refine hp α ⟨?_, countable_iUnion fun i ↦ (ih i i.property).finite.countable, ?_⟩
    · intro B hb hf
      by_cases h : B.Nonempty
      swap
      · exact suitable_empty _ B (fun x hx ↦ (h ⟨x, hx⟩).elim) hf
      choose i hi using fun w : B ↦ mem_iUnion.mp (hb w.property)
      have : Finite B := hf.to_subtype
      let _ := Fintype.ofFinite B
      obtain ⟨u, hu⟩ := h
      obtain ⟨w, _, hm⟩ := Finset.univ.exists_max_image i ⟨⟨u,hu⟩, Finset.mem_univ _⟩
      have hsub : oldRows (t (i w)) ∪ range (p (i w)).1 ⊆ oldRows (t α) := by
        rintro χ (hc | hc)
        · obtain ⟨j,hj⟩ := mem_iUnion.mp hc
          exact mem_iUnion.mpr ⟨⟨j.val,
            lt_trans (show j.val < (i w).val from j.property) (i w).property⟩,hj⟩
        exact mem_iUnion.mpr ⟨i w,hc⟩
      refine lift_suitable hsub (ih (i w) (i w).property).suitable B ?_ hf
      intro x hx
      let v : B := ⟨x,hx⟩
      rcases (hm v (Finset.mem_univ _)).eq_or_lt with he | hl
      · exact .inr (show x ∈ (p (i w)).2 by rw [← he]; exact hi v)
      exact .inl (mem_iUnion.mpr ⟨⟨(i v).val,hl⟩,hi v⟩)
    · intro w hw
      obtain ⟨i,hi⟩ := mem_iUnion.mp hw
      exact (ih i i.property).null _ hi

private theorem schedule (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (a : OmegaOne → Request) (S : OmegaOne → Set I), Surjective S ∧ Surjective a := by
  let Code := ℕ × (ℕ → ℕ → K) × Set I
  have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
  have hc : #Code ≤ #OmegaOne := by
    simp [Code, K, I, F, hΩ, mk_prod, ZMod.card, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := hc
  let d : OmegaOne → Code := invFun e
  have hd : Surjective d := invFun_surjective e.injective
  refine ⟨fun α ↦ ⟨(d α).1, fun n j ↦ (d α).2.1 n j⟩,fun α ↦ (d α).2.2, ?_, ?_⟩
  · intro S
    obtain ⟨α,hα⟩ := hd (0,0,S)
    exact ⟨α, by simp [hα]⟩
  rintro ⟨N,a⟩
  let b (n j : ℕ) := if h : j < N then a n ⟨j,h⟩ else 0
  obtain ⟨α,hα⟩ := hd (N,b,∅)
  refine ⟨α, ?_⟩
  let r (c : Code) : Request := ⟨c.1,fun n j ↦ c.2.1 n j⟩
  refine (congrArg r hα).trans ?_
  have he : (fun n (j : Fin N) ↦ b n j) = a :=
    funext fun n ↦ funext fun j ↦ by simp [b]
  exact congrArg (Sigma.mk (β := fun n ↦ ℕ → Fin n → K) N) he

private def proj (e : Index) (α : OmegaOne) (v : P) : Base e α :=
  (v.1, fun i ↦ v.2 i)

/-- CH suffices to schedule all finite tuple requests. -/
theorem exists_witness (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ χ, Witness χ := by
  have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
  obtain ⟨e⟩ := Cardinal.eq.mp (show #OmegaOne = #(OmegaOne × ℕ) by simp [hΩ,mk_prod])
  obtain ⟨s,S,hS,hb⟩ := schedule hCH
  obtain ⟨q,hq⟩ := recurse e s S
  let χ (i : OmegaOne) := (q (e i).1).1 (e i).2
  refine ⟨χ, fun i ↦ ((hq _).compatible _).2, ?_, ?_⟩
  · intro A hs
    obtain ⟨α,rfl⟩ := hS A
    have hm (β : OmegaOne) (n j : ℕ) : (S α ∩ visible ((q β).1 n) j).Finite := by
      simpa only [χ,e.apply_symm_apply] using hs (e.symm (β,n)) j
    apply (hq α).detects
    rintro ξ (hc | ⟨n,rfl⟩)
    · obtain ⟨i,n,rfl⟩ := mem_iUnion.mp hc
      exact hm _ _
    exact hm _ _
  intro N a ha
  obtain ⟨α,hα⟩ := hb ⟨N,a⟩
  have hsel := hq α
  rw [hα] at hsel
  let u (v : Fin N → P) := fun b ↦ proj e α (v b)
  have hproj : Continuous (proj e α) :=
    continuous_fst.prodMk (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd)
  have hu : Continuous u := continuous_pi fun b ↦ hproj.comp (continuous_apply b)
  have hm := image_closure_subset_closure_image hu (mem_image_of_mem _ ha)
  rw [← range_comp] at hm
  obtain ⟨t,ht,hf,hg⟩ := hsel.selected hm
  refine ⟨t,fun b ↦ (ht b).fst_nhds.prodMk_nhds (tendsto_pi_nhds.mpr fun i ↦ ?_)⟩
  rcases lt_trichotomy (e i).1 α with hl | he | hl
  · exact tendsto_pi_nhds.mp (ht b).snd_nhds ⟨i,hl⟩
  · have h : Fits (a ∘ t) (χ i) := by unfold χ; rw [he]; exact hf _
    exact tendsto_const_nhds.congr' ((h b).mono fun _ h ↦ h.symm)
  have hsub : oldSeq (α := α) (fun j ↦ q j.val) ∪ (q α).2 ⊆
      oldSeq (α := (e i).1) (fun j ↦ q j.val) := by
    rintro z (h | h)
    · obtain ⟨j,hj⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨⟨j.val,lt_trans (show j.val < α from j.property) hl⟩,hj⟩
    exact mem_iUnion.mpr ⟨⟨α,hl⟩,h⟩
  have h := hg (χ i) (admits_mono hsub ((hq _).compatible _))
  exact tendsto_const_nhds.congr' ((h b).mono fun _ h ↦ h.symm)

end TopologyByExample.OpenProblems.Resolved.FiniteMasks
