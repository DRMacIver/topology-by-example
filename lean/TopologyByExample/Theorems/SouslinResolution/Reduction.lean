/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.SouslinResolution.Stage
import TopologyByExample.Theorems.SouslinResolution.Extension

/-!
# A sequence without convergent subsequences

Let `X` be a nonempty compact space of countable tightness, with a list `g` of clopen sets, indexed
by a well-ordered set `Ω` with countable initial segments. Suppose that the clopen sets separate the
points, but that no initial segment of the list determines a point. If `Ω` also lists the infinite
sets of natural numbers, then `X` can be embedded in a compact Hausdorff space of countable
tightness by adding countably many isolated points such that no subsequence of these points
converges.

We choose the traces of the clopen sets on the new points in turn. At each step the new points
remain close to `X`. If a subsequence that was listed before converges as far as the earlier clopen
sets are concerned, and the next clopen set splits the limit, then this set is chosen such that it
splits the subsequence. A subsequence which converged to a point would be split when a clopen set
separates the point from another one with the same initial segment.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

variable {Ω X : Type*} [LinearOrder Ω]

/-- What is required of the trace `v` of the clopen set `g a` on the new points. -/
private structure IsTrace (g : Ω → X → Bool) (B : Ω → Set ℕ) (a : Ω) (h : Ω → ℕ → Bool)
    (v : ℕ → Bool) : Prop where
  close : ∀ s : Finset Ω, ↑s ⊆ Iio a →
    ∀ᶠ n in cofinite, ∃ e, (∀ b ∈ s, g b e = h b n) ∧ g a e = v n
  split : ∀ d < a, (B d).Infinite → ∀ r r', g a r ≠ g a r' →
    (∀ b < a, g b r = g b r' ∧ ∀ᶠ n in cofinite, n ∈ B d → h b n = g b r) →
    ∀ m, {n ∈ B d | v n = m}.Infinite

/-- A strictly increasing choice. -/
private theorem exists_strictMono_choice {Z : Type*} {Q : ℕ → ℕ → Z → Prop}
    (h : ∀ i m, ∃ n > m, ∃ z, Q i n z) :
    ∃ (s : ℕ → ℕ) (r : ℕ → Z), StrictMono s ∧ ∀ i, Q i (s i) (r i) := by
  choose n hn r hr using h
  let s (i : ℕ) : ℕ := i.rec (n 0 0) fun i m ↦ n (i + 1) m
  refine ⟨s, fun i ↦ i.casesOn (r 0 0) fun i ↦ r (i + 1) (s i), strictMono_nat_of_lt_succ
    fun i ↦ hn (i + 1) (s i), fun i ↦ ?_⟩
  cases i with
  | zero => exact hr 0 0
  | succ i => exact hr (i + 1) (s i)

/-- The new points are close to the space. -/
private theorem eventually_close [Nonempty X] {g : Ω → X → Bool} {B : Ω → Set ℕ}
    {h : Ω → ℕ → Bool} (s : Finset Ω) (hs : ∀ a ∈ s, IsTrace g B a h (h a)) :
    ∀ᶠ n in cofinite, ∃ e, ∀ b ∈ s, g b e = h b n := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact Eventually.of_forall fun n ↦ ⟨Classical.arbitrary X, by simp⟩
  have hm := s.max'_mem hne
  refine ((hs _ hm).close (s.erase (s.max' hne)) fun b hb ↦ ?_).mono fun n ⟨e, h1, h2⟩ ↦
    ⟨e, fun b hb ↦ ?_⟩
  · obtain ⟨h1, h2⟩ := Finset.mem_erase.mp (Finset.mem_coe.mp hb)
    exact lt_of_le_of_ne (s.le_max' b h2) h1
  · by_cases hbm : b = s.max' hne
    · rw [hbm, h2]
    · exact h1 b (Finset.mem_erase.mpr ⟨hbm, hb⟩)

/-- **The next trace.** -/
private theorem exists_isTrace [Nonempty X] (g : Ω → X → Bool) (B : Ω → Set ℕ) {a : Ω}
    (hc : (Iio a).Countable) {h : Ω → ℕ → Bool} (hh : ∀ b < a, IsTrace g B b h (h b)) :
    ∃ v, IsTrace g B a h v := by
  classical
  -- finite sets which exhaust the initial segment
  obtain ⟨κ, hκ⟩ := countable_iff_exists_injOn.mp hc
  have hfin (k : ℕ) : {b | b < a ∧ κ b ≤ k}.Finite := by
    refine Finite.of_finite_image ((finite_Iic k).subset ?_) (hκ.mono fun b hb ↦ hb.1)
    rintro _ ⟨b, hb, rfl⟩
    exact hb.2
  let E (k : ℕ) : Finset Ω := (hfin k).toFinset
  have hE {k : ℕ} {b : Ω} : b ∈ E k ↔ b < a ∧ κ b ≤ k := (hfin k).mem_toFinset
  have hEs (s : Finset Ω) (hs : ↑s ⊆ Iio a) : ∃ k, s ⊆ E k := by
    refine ⟨s.sup κ, fun b hb ↦ hE.mpr ⟨hs hb, Finset.le_sup hb⟩⟩
  have hclose (k : ℕ) : ∀ᶠ n in cofinite, ∃ e, ∀ b ∈ E k, g b e = h b n :=
    eventually_close (E k) fun b hb ↦ hh b (hE.mp hb).1
  obtain ⟨l, hl, hlf⟩ := exists_level (S := univ) countable_univ
    (bad := fun k ↦ {n | ¬ ∃ e, ∀ b ∈ E k, g b e = h b n})
    fun k ↦ (eventually_cofinite.mp (hclose k)).subset inter_subset_right
  -- the listed sets which have to be split
  let Act : Set Ω := {d | d < a ∧ (B d).Infinite ∧ ∀ m, ∃ r, g a r = m ∧
    ∀ b < a, ∀ᶠ n in cofinite, n ∈ B d → h b n = g b r}
  have hAct : Act.Countable := hc.mono fun d hd ↦ hd.1
  have := hAct.to_subtype
  obtain ⟨τ, hτ⟩ := exists_surjective_nat (Option Act × Bool × ℕ)
  obtain ⟨s, r, hs, hsr⟩ := exists_strictMono_choice
    (Q := fun i n r ↦ (∀ b ∈ E i, g b r = h b n) ∧
      ∀ d : Act, (τ i).1 = some d → n ∈ B d ∧ g a r = (τ i).2.1) fun i m ↦ by
    rcases hd : (τ i).1 with _ | d
    · obtain ⟨n, ⟨e, he⟩, hn⟩ := ((hclose i).and
        (Nat.cofinite_eq_atTop ▸ eventually_gt_atTop m)).exists
      exact ⟨n, hn, e, he, fun d hd ↦ by simp at hd⟩
    · obtain ⟨-, hdi, hr⟩ := d.property
      obtain ⟨r, hr, hrb⟩ := hr (τ i).2.1
      have h1 : ∀ᶠ n in cofinite, ∀ b ∈ E i, n ∈ B d → h b n = g b r :=
        (Finset.eventually_all (E i)).mpr fun b hb ↦ hrb b (hE.mp hb).1
      obtain ⟨n, hnB, h2, h3⟩ := ((frequently_cofinite_iff_infinite.mpr hdi).and_eventually
        (h1.and (Nat.cofinite_eq_atTop ▸ eventually_gt_atTop m))).exists
      refine ⟨n, h3, r, fun b hb ↦ (h2 b hb hnB).symm, fun d' hd' ↦ ?_⟩
      obtain rfl := Option.some_injective _ hd'
      exact ⟨hnB, hr⟩
  have he (n : ℕ) : ∃ e, ∀ k < l n, ∀ b ∈ E k, g b e = h b n := by
    rcases Nat.eq_zero_or_pos (l n) with h0 | hpos
    · exact ⟨Classical.arbitrary X, by simp [h0]⟩
    · obtain ⟨e, he⟩ := not_not.mp (hl n (mem_univ n) (l n - 1) (by omega))
      exact ⟨e, fun k hk b hb ↦ he b
        (hE.mpr ⟨(hE.mp hb).1, (hE.mp hb).2.trans (by omega)⟩)⟩
  choose e he using he
  let v (n : ℕ) : Bool := if hn : ∃ i, s i = n then g a (r hn.choose) else g a (e n)
  have hv (i : ℕ) : v (s i) = g a (r i) := by
    have hn : ∃ j, s j = s i := ⟨i, rfl⟩
    have : v (s i) = g a (r hn.choose) := dite_eq_left hn
    rw [this, hs.injective hn.choose_spec]
  refine ⟨v, fun t ht ↦ ?_, fun d hd hdB r₁ r₂ hne hr m ↦ ?_⟩
  · obtain ⟨k, hk⟩ := hEs t ht
    have h1 : ∀ᶠ n in cofinite, n ∉ {n ∈ univ | l n ≤ k} ∪ s '' Iio k :=
      ((hlf k).union ((finite_Iio k).image s)).eventually_cofinite_notMem
    filter_upwards [h1] with n hn
    by_cases hns : ∃ i, s i = n
    · obtain ⟨i, rfl⟩ := hns
      have hki : k ≤ i := not_lt.mp fun hik ↦ hn (Or.inr ⟨i, hik, rfl⟩)
      refine ⟨r i, fun b hb ↦ (hsr i).1 b ?_, (hv i).symm⟩
      exact hE.mpr ⟨(hE.mp (hk hb)).1, (hE.mp (hk hb)).2.trans hki⟩
    · have hvn : v n = g a (e n) := dite_eq_right hns
      refine ⟨e n, fun b hb ↦ he n k ?_ b (hk hb), hvn.symm⟩
      exact not_le.mp fun hle ↦ hn (Or.inl ⟨mem_univ n, hle⟩)
  · have hdA : d ∈ Act := by
      refine ⟨hd, hdB, fun m ↦ ?_⟩
      by_cases h1 : g a r₁ = m
      · exact ⟨r₁, h1, fun b hb ↦ (hr b hb).2⟩
      · refine ⟨r₂, ?_, fun b hb ↦ (hr b hb).1 ▸ (hr b hb).2⟩
        revert h1 hne
        cases g a r₁ <;> cases g a r₂ <;> cases m <;> simp
    choose i hi using fun j ↦ hτ (some ⟨d, hdA⟩, m, j)
    refine infinite_of_injective_forall_mem (f := fun j ↦ s (i j)) (fun j j' hj ↦ ?_) fun j ↦ ?_
    · have := congrArg τ (hs.injective hj)
      rw [hi, hi] at this
      exact congrArg (fun p ↦ p.2.2) this
    · obtain ⟨h1, h2⟩ := (hsr (i j)).2 ⟨d, hdA⟩ (by rw [hi])
      exact ⟨h1, (hv _).trans (h2.trans (by rw [hi]))⟩

section Space

variable [TopologicalSpace X] [CompactSpace X] {g : Ω → X → Bool} {h : Ω → ℕ → Bool}

/-- The space `X`, embedded by the clopen sets `g a`, with isolated points which have the traces
`h a`. -/
private def Added (g : Ω → X → Bool) (h : Ω → ℕ → Bool) : Set ((Ω → Bool) × ℕ∞) :=
  range (fun n : ℕ ↦ (fun a ↦ h a n, (n : ℕ∞))) ∪ range fun r ↦ (fun a ↦ g a r, ⊤)

omit [LinearOrder Ω] in
private theorem isClosed_added (hg : ∀ a, Continuous (g a))
    (hh : ∀ s : Finset Ω, ∀ᶠ n in cofinite, ∃ e, ∀ b ∈ s, g b e = h b n) :
    IsClosed (Added g h) := by
  refine isClosed_iff_ultrafilter.mpr fun p 𝓕 h𝓕 hmem ↦ ?_
  have h1 : Tendsto Prod.fst (𝓕 : Filter ((Ω → Bool) × ℕ∞)) (𝓝 p.1) :=
    (continuous_fst.tendsto p).mono_left h𝓕
  have h2 : Tendsto Prod.snd (𝓕 : Filter ((Ω → Bool) × ℕ∞)) (𝓝 p.2) :=
    (continuous_snd.tendsto p).mono_left h𝓕
  by_cases hp : p.2 = ⊤
  · -- the limit belongs to the image of `X`
    have hr : (univ ∩ ⋂ a, {r | g a r = p.1 a}).Nonempty := by
      refine isCompact_univ.inter_iInter_nonempty _
        (fun a ↦ isClosed_eq (hg a) continuous_const) fun s ↦ ?_
      obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ n, N ≤ n → ∃ e, ∀ b ∈ s, g b e = h b n := by
        have := hh s
        rw [Nat.cofinite_eq_atTop] at this
        exact eventually_atTop.mp this
      have h3 : ∀ᶠ q in (𝓕 : Filter ((Ω → Bool) × ℕ∞)), ∀ b ∈ s, q.1 b = p.1 b :=
        (Finset.eventually_all s).mpr fun b _ ↦
          ((continuous_apply b).tendsto p.1 |>.comp h1).eventually
            (isOpen_discrete {p.1 b} |>.mem_nhds rfl)
      have h4 : ∀ᶠ q in (𝓕 : Filter ((Ω → Bool) × ℕ∞)), (N : ℕ∞) < q.2 :=
        h2.eventually (hp ▸ lt_mem_nhds (ENat.natCast_lt_top N))
      obtain ⟨q, hq, h3, h4⟩ := (Eventually.and hmem (h3.and h4)).exists
      have : ∃ e, ∀ b ∈ s, g b e = q.1 b := by
        rcases hq with ⟨n, rfl⟩ | ⟨r, rfl⟩
        · exact hN n (le_of_lt (ENat.natCast_lt_natCast.mp h4))
        · exact ⟨r, fun _ _ ↦ rfl⟩
      obtain ⟨e, he⟩ := this
      exact ⟨e, mem_univ _, mem_iInter₂.mpr fun b hb ↦ (he b hb).trans (h3 b hb)⟩
    obtain ⟨r, -, hr⟩ := hr
    exact Or.inr ⟨r, Prod.ext (funext fun a ↦ mem_iInter.mp hr a) hp.symm⟩
  · -- the limit is a new point
    have h3 : ∀ᶠ q in (𝓕 : Filter ((Ω → Bool) × ℕ∞)), q.2 = p.2 :=
      h2.eventually ((ENat.isOpen_singleton hp).mem_nhds rfl)
    obtain ⟨q, hq, hqp⟩ := (Eventually.and hmem h3).exists
    have h4 : ∀ᶠ q' in (𝓕 : Filter ((Ω → Bool) × ℕ∞)), q' = q := by
      filter_upwards [hmem, h3] with q' hq' hqp'
      have hqt : q'.2 = q.2 := hqp'.trans hqp.symm
      have hqn : q.2 ≠ ⊤ := hqp ▸ hp
      rcases hq with ⟨n, rfl⟩ | ⟨r, rfl⟩
      · rcases hq' with ⟨n', rfl⟩ | ⟨r, rfl⟩
        · obtain rfl : n' = n := ENat.natCast_inj.mp hqt
          rfl
        · exact (hqn hqt.symm).elim
      · exact (hqn rfl).elim
    have : p = q := tendsto_nhds_unique (f := id) h𝓕
      (tendsto_const_nhds.congr' (h4.mono fun _ h ↦ h.symm))
    exact this ▸ hq

omit [LinearOrder Ω] in
private theorem countablyTightSpace_added [CountablyTightSpace X] (hg : ∀ a, Continuous (g a)) :
    CountablyTightSpace (Added g h) := by
  let ι (r : X) : Added g h := ⟨_, Or.inr ⟨r, rfl⟩⟩
  have hι : Continuous ι := ((continuous_pi hg).prodMk continuous_const).subtype_mk _
  have hc : {q : Added g h | q.val.2 ≠ ⊤}.Countable := by
    refine ((countable_range fun n : ℕ ↦ ((fun a ↦ h a n, (n : ℕ∞)) : (Ω → Bool) × ℕ∞)).preimage
      Subtype.val_injective).mono ?_
    rintro ⟨q, hq | ⟨r, rfl⟩⟩ hqt
    · exact hq
    · exact (hqt rfl).elim
  refine ⟨fun A x hx ↦ ?_⟩
  have hA : A = (A ∩ {q | q.val.2 ≠ ⊤}) ∪ ι '' (ι ⁻¹' A) := by
    refine Subset.antisymm (fun q hq ↦ ?_)
      (union_subset inter_subset_left (image_preimage_subset _ _))
    by_cases hqt : q.val.2 = ⊤
    · obtain ⟨q, ⟨n, rfl⟩ | ⟨r, rfl⟩⟩ := q
      · exact (ENat.natCast_ne_top n hqt).elim
      · exact Or.inr ⟨r, hq, rfl⟩
    · exact Or.inl ⟨hq, hqt⟩
  rw [hA, closure_union] at hx
  rcases hx with hx | hx
  · exact ⟨_, inter_subset_left, hc.mono inter_subset_right, hx⟩
  · rw [hι.isClosedMap.closure_image_eq_of_continuous hι] at hx
    obtain ⟨r, hr, rfl⟩ := hx
    obtain ⟨C, hCA, hC, hrC⟩ := CountablyTightSpace.out _ _ hr
    exact ⟨ι '' C, (image_mono hCA).trans (image_preimage_subset _ _), hC.image _,
      image_closure_subset_closure_image hι (mem_image_of_mem _ hrC)⟩

end Space

/-- **Adding a sequence without convergent subsequences.** -/
theorem exists_compact_countablyTight_not_seqCompact {Ω X : Type} [LinearOrder Ω]
    [WellFoundedLT Ω] (hc : ∀ a : Ω, (Iio a).Countable) [TopologicalSpace X] [CompactSpace X]
    [CountablyTightSpace X] [Nonempty X] (g : Ω → X → Bool) (hg : ∀ a, Continuous (g a))
    (hsep : ∀ r r', (∀ a, g a r = g a r') → r = r')
    (hsplit : ∀ r, ∀ d, ∃ r' ≠ r, ∀ a ≤ d, g a r' = g a r) (B : Ω → Set ℕ)
    (hB : ∀ s : Set ℕ, s.Infinite → ∃ d, B d = s) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧ CountablyTightSpace K ∧
      ¬ SeqCompactSpace K := by
  obtain ⟨h, hh⟩ := exists_forall_of_step (IsTrace g B) (fun a h h' v he hv ↦ by
    refine ⟨fun s hs ↦ (hv.close s hs).mono fun n ⟨e, h1, h2⟩ ↦
      ⟨e, fun b hb ↦ (h1 b hb).trans (by rw [he (hs hb)]), h2⟩, fun d hd hdB r r' hne hr ↦
      hv.split d hd hdB r r' hne fun b hb ↦ ?_⟩
    rw [he hb]
    exact hr b hb) fun a h hh ↦ exists_isTrace g B (hc a) hh
  have hcl : IsClosed (Added g h) :=
    isClosed_added hg fun s ↦ eventually_close s fun a _ ↦ hh a
  refine ⟨Added g h, inferInstance, isCompact_iff_compactSpace.mp hcl.isCompact, inferInstance,
    countablyTightSpace_added hg, fun hseq ↦ ?_⟩
  let q (n : ℕ) : Added g h := ⟨_, Or.inl ⟨n, rfl⟩⟩
  obtain ⟨p, φ, hφ, hp⟩ := hseq.tendsto_subseq q
  have hp' : Tendsto (fun i ↦ (q (φ i)).val) atTop (𝓝 p.val) :=
    (continuous_subtypeVal.tendsto p).comp hp
  have hp2 : p.val.2 = ⊤ := tendsto_nhds_unique ((continuous_snd.tendsto _).comp hp')
    (ENat.tendsto_natCast_nhds_top.comp hφ.tendsto_atTop)
  obtain ⟨r, hr⟩ : ∃ r, p.val = (fun a ↦ g a r, ⊤) := by
    rcases p.property with ⟨n, hn⟩ | ⟨r, hr⟩
    · exact (ENat.natCast_ne_top n ((congrArg Prod.snd hn).trans hp2)).elim
    · exact ⟨r, hr.symm⟩
  obtain ⟨d, hd⟩ := hB (range φ) (infinite_range_of_injective hφ.injective)
  have hconv (a : Ω) : ∀ᶠ n in cofinite, n ∈ B d → h a n = g a r := by
    have h1 : Tendsto (fun i ↦ h a (φ i)) atTop (𝓝 (g a r)) := by
      have := ((continuous_apply a).comp continuous_fst).tendsto p.val |>.comp hp'
      rwa [hr] at this
    obtain ⟨N, hN⟩ := eventually_atTop.mp (h1.eventually (isOpen_discrete {g a r} |>.mem_nhds rfl))
    refine ((finite_Iio N).image φ).eventually_cofinite_notMem.mono fun n hn hnB ↦ ?_
    obtain ⟨i, rfl⟩ := hd.subset hnB
    exact hN i (not_lt.mp fun hi ↦ hn ⟨i, hi, rfl⟩)
  obtain ⟨r', hne, hr'⟩ := hsplit r d
  have hex : {a | g a r ≠ g a r'}.Nonempty := by
    by_contra hn
    exact hne (hsep r' r fun a ↦ by
      by_contra h
      exact hn ⟨a, fun h' ↦ h h'.symm⟩)
  let a := wellFounded_lt.min _ hex
  have ha : g a r ≠ g a r' := wellFounded_lt.min_mem _ hex
  have hda : d < a := not_le.mp fun h ↦ ha (hr' a h).symm
  refine (hh a).split d hda (hd ▸ infinite_range_of_injective hφ.injective) r r' ha
    (fun b hb ↦ ⟨?_, hconv b⟩) (!g a r) ((eventually_cofinite.mp (hconv a)).subset ?_)
  · by_contra hn
    exact wellFounded_lt.not_lt_min {a | g a r ≠ g a r'} hn hb
  · rintro n ⟨hn, hv⟩ himp
    rw [himp hn] at hv
    cases h : g a r <;> simp [h] at hv

end TopologyByExample.SouslinResolution
