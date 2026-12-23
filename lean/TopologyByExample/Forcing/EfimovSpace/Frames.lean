/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.StagedStationary

/-!
# Systems of nodes with refinements

A system of nodes *has refinements*, if each stationary family of nodes, for which the places where
the earlier branches leave avoid one side from some level on, has a refinement: sets of places for
stationarily many members which still avoid this side, and which are split at each node, unless the
stage of the node is smaller than that of an earlier member of the family.

* `clubs`: the filter of the sets whose complement is not stationary;
* `IsRefined`: the definition;
* `IsRefined.good`: sets of places which contain the places where earlier branches leave are split
  at all nodes above almost all members, by induction on the stage;
* `IsRefined.exists_hood`: each neighbourhood of almost all members contains all branches which
  leave the member at some place where an earlier branch leaves it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovSpace

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System EfimovTree

/-! ### Almost all countable ordinals -/

theorem not_isStat_empty : ¬ IsStat ∅ := fun h ↦ h.exists_mem.elim fun _ h ↦ h

/-- The filter of the sets whose complement is not stationary. -/
@[expose] def clubs : Filter OmegaOne where
  sets := {B | ¬ IsStat Bᶜ}
  univ_sets := by
    rw [mem_ofPred_eq, compl_univ]
    exact not_isStat_empty
  sets_of_superset h hB h' := h (h'.mono (compl_subset_compl.mpr hB))
  inter_sets {B C} hB hC h := hC ((h.diff hB).mono fun _ hu ↦
    fun hC ↦ hu.1 ⟨not_not.mp hu.2, hC⟩)

theorem eventually_clubs {P : OmegaOne → Prop} : (∀ᶠ u in clubs, P u) ↔ ¬ IsStat {u | ¬ P u} :=
  Iff.rfl

theorem not_eventually_clubs {P : OmegaOne → Prop} :
    ¬ (∀ᶠ u in clubs, P u) ↔ IsStat {u | ¬ P u} := not_not

theorem _root_.TopologyByExample.EfimovTree.IsStat.exists_of_eventually {A : Set OmegaOne}
    {P : OmegaOne → Prop} (hA : IsStat A) (h : ∀ᶠ u in clubs, P u) : ∃ u ∈ A, P u :=
  let ⟨u, hu, h⟩ := (hA.diff h).exists_mem
  ⟨u, hu, not_not.mp h⟩

/-- Diagonal intersections. -/
theorem eventually_diagonal {P : OmegaOne → OmegaOne → Prop} (h : ∀ w, ∀ᶠ u in clubs, P w u) :
    ∀ᶠ u in clubs, ∀ w < u, P w u := by
  refine eventually_clubs.mpr fun hs ↦ ?_
  obtain ⟨w, hw⟩ := IsStat.exists_of_diagonal (N := fun w ↦ {u | ¬ P w u}) (hs.mono fun u hu ↦ by
    simpa only [mem_ofPred_eq, not_forall, exists_prop] using hu)
  exact h w hw

theorem eventually_gt (b : OmegaOne) : ∀ᶠ u in clubs, b < u := eventually_clubs.mpr fun h ↦
  let ⟨_, hu, h⟩ := h.exists_gt b
  hu h

theorem eventually_notMem {A : Set OmegaOne} (hA : A.Countable) : ∀ᶠ u in clubs, u ∉ A :=
  let ⟨b, hb⟩ := exists_forall_lt hA
  (eventually_gt b).mono fun _ hu h ↦ (hb _ h).not_gt hu

instance : clubs.NeBot := ⟨fun h ↦ (empty_mem_iff_bot.mpr h) (by
  rw [compl_empty]
  exact isStat_univ)⟩

/-! ### Systems with refinements -/

/-- The system has refinements with respect to the stages of the nodes. The set `Δ` consists of all
countable ordinals or of the predecessors of one. In the second case the lengths of the nodes are
at most `γ`. -/
structure IsRefined (S : System) (stage : OmegaOne → Branch → Ordinal.{0}) : Prop where
  /-- A family whose drops avoid the side `i` from the level `n` on has a refinement. -/
  refine : ∀ (Δ : Set OmegaOne) (γ : OmegaOne) (n : ℕ) (i : Bool) (A : Set OmegaOne)
    (a : OmegaOne → OmegaOne) (x : OmegaOne → Branch) (D : OmegaOne → OmegaOne),
    (Δ = univ ∨ ∃ d, Δ = Iio d) → IsStat A → (∀ u ∈ A, ∀ q < u, q ∈ Δ → q < a u) →
    (Δ = univ ∨ ∀ u ∈ A, a u ≤ γ) →
    (∀ u ∈ A, ∀ q ∈ drops A x D u ∩ Δ, n ≤ S.level (x u) (a u) q →
      S.real (a u) (x u) (S.level (x u) (a u) q) ≠ i) →
    ∃ A₁ ⊆ A, IsStat A₁ ∧ ∃ H : OmegaOne → Set OmegaOne,
      (∀ u ∈ A₁, drops A₁ x D u ∩ Δ ⊆ H u) ∧ (∀ u ∈ A₁, ∀ q ∈ H u, q < u ∧ q ∈ Δ) ∧
      (∀ u ∈ A₁, ∀ q ∈ H u, n ≤ S.level (x u) (a u) q →
        S.real (a u) (x u) (S.level (x u) (a u) q) ≠ i) ∧
      ∀ u ∈ A₁, ∀ b ≤ a u, (∀ q < u, q ∈ Δ → q < b) →
        (∃ w < u, w ∈ A ∧ stage b (x u) < stage (a w) (x w)) ∨ GoodOn S (H u) (x u) b
  /-- Some node separates infinitely many terms of a sequence from a point. -/
  separate : ∀ (x : Branch) (y : ℕ → Branch), (∀ n, y n ≠ x) →
    ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a

variable {S : System} {stage : OmegaOne → Branch → Ordinal.{0}} {A T Δ : Set OmegaOne}
  {x : OmegaOne → Branch} {D l : OmegaOne → OmegaOne} {γ δ : OmegaOne}

/-! ### Thick sets of places -/

/-- The set `H` of places is not covered by the places which finitely many nodes of `z` of length
less than `c` put on the wrong side. -/
@[expose] def Thick (S : System) (H : Set OmegaOne) (z : Branch) (c : OmegaOne) : Prop :=
  S.IsLimitAt (flip z '' H) z c

section Thick

variable {H H' : Set OmegaOne} {z : Branch} {c e : OmegaOne}

theorem Thick.mono (h : Thick S H z c) (hH : H ⊆ H') : Thick S H' z c :=
  IsLimitAt.mono h (image_mono hH)

private theorem not_agreeBelow_flip (hH : ∀ d ∈ H, d < e) :
    ∀ w ∈ flip z '' H, ¬ AgreeBelow z w e := by
  rintro _ ⟨d, hd, rfl⟩
  exact not_agreeBelow_iff.mpr ⟨d, hH d hd, isDiff_flip z d⟩

theorem thick_of_cofinal (hH : ∀ d ∈ H, d < e) (h : ∀ ξ < e, ∃ d ∈ H, ξ < d)
    (hne : (Iio e).Nonempty) : Thick S H z e :=
  isLimitAt_flip hH h hne (fun _ h₁ h₂ ↦ (h₁.not_gt h₂).elim) le_rfl

/-- A thick set remains thick beyond the nodes which split it. -/
theorem Thick.propagate (h : Thick S H z e) (hH : ∀ d ∈ H, d < e)
    (hg : ∀ b, e ≤ b → b < c → GoodOn S H z b) (hc : e ≤ c) : Thick S H z c := by
  refine isLimitAt_of_good h (not_agreeBelow_flip hH) le_rfl (fun b h₁ h₂ ↦ ?_) hc
  have := hg b h₁ h₂
  unfold GoodOn at this
  rwa [GoodAt, levels_flip hH]

theorem Thick.infinite (h : Thick S H z c) (hH : ∀ d ∈ H, d < e) (hc : e ≤ c) :
    (S.level z c '' H).Infinite := by
  rw [← levels_flip hH]
  exact IsLimitAt.infinite_levels h (not_agreeBelow_flip hH) hc

/-- For a thick set and a neighbourhood of `z` given by nodes of smaller length, all branches which
leave `z` at some place of the set belong to the neighbourhood. -/
theorem Thick.exists_hood (h : Thick S H z c) (F : Finset OmegaOne) (hF : ∀ b ∈ F, b < c) :
    ∃ d ∈ H, ∀ y : Branch, IsDiff z y d → y ∈ hood S z F := by
  obtain ⟨_, ⟨d, hd, rfl⟩, -, h⟩ := h F hF
  exact ⟨d, hd, fun y hy b hb ↦ (side_congr_of_isDiff hy (isDiff_flip _ d)).trans (h b hb)⟩

end Thick

/-! ### The induction on the stage -/

/-- The places where earlier branches leave are thick for almost all members of each part of the
family. The ordinal `l u` is the least upper bound of the places which are considered. -/
@[expose] def Starts (S : System) (Δ A : Set OmegaOne) (x : OmegaOne → Branch)
    (D l : OmegaOne → OmegaOne) : Prop :=
  ∀ T ⊆ A, ∀ᶠ u in clubs, u ∈ T → Thick S (drops T x D u ∩ Δ) (x u) (l u)

private theorem good_aux (hS : IsRefined S stage) (hΔ : Δ = univ ∨ ∃ d, Δ = Iio d)
    (hl : ∀ u ∈ A, ∀ q, q < l u ↔ q < u ∧ q ∈ Δ) (hst : Starts S Δ A x D l) (e : Ordinal.{0}) :
    ∀ T ⊆ A, ∀ H : OmegaOne → Set OmegaOne, (∀ u ∈ T, drops T x D u ∩ Δ ⊆ H u) →
      (∀ u ∈ T, ∀ q ∈ H u, q < l u) → ∀ᶠ u in clubs, u ∈ T → ∀ b, l u ≤ b →
        (Δ = univ ∨ b ≤ γ) → stage b (x u) < e → GoodOn S (H u) (x u) b := by
  induction e using WellFoundedLT.induction with
  | ind e ih =>
  intro T hT H hdH hHl
  by_contra hbad
  rw [not_eventually_clubs] at hbad
  have : Nonempty OmegaOne := ⟨γ⟩
  have hw (u) (hu : u ∈ {u | ¬ (u ∈ T → ∀ b, l u ≤ b → (Δ = univ ∨ b ≤ γ) →
      stage b (x u) < e → GoodOn S (H u) (x u) b)}) : ∃ b, u ∈ T ∧ l u ≤ b ∧
        (Δ = univ ∨ b ≤ γ) ∧ stage b (x u) < e ∧ ∃ (v : Bool) (m : ℕ), ∀ q ∈ H u,
          m ≤ S.level (x u) b q → S.real b (x u) (S.level (x u) b q) ≠ v := by
    simp only [mem_ofPred_eq, GoodOn, Splits, not_forall, not_infinite] at hu
    obtain ⟨hu, b, h₁, h₂, h₃, -, v, hv⟩ := hu
    obtain ⟨m, hm⟩ := hv.bddAbove
    exact ⟨b, hu, h₁, h₂, h₃, v, m + 1, fun q hq hle hv ↦
      (hm ⟨⟨q, hq, rfl⟩, hv⟩).not_gt (Nat.lt_of_succ_le hle)⟩
  choose! b hbT hlb hbγ hbe v m hvm using hw
  obtain ⟨⟨i, n⟩, hT₀⟩ := hbad.exists_fiber fun u ↦ (v u, m u)
  set T₀ := {u ∈ {u | ¬ (u ∈ T → ∀ b, l u ≤ b → (Δ = univ ∨ b ≤ γ) →
      stage b (x u) < e → GoodOn S (H u) (x u) b)} | (v u, m u) = (i, n)}
  have hTT : T₀ ⊆ T := fun u hu ↦ hbT u hu.1
  obtain ⟨T₁, h₁₀, hT₁, H', hdH', hHl', havoid, hgood⟩ := hS.refine Δ γ n i T₀ b x D hΔ hT₀
    (fun u hu q hq hqΔ ↦ ((hl u (hT (hTT hu)) q).mpr ⟨hq, hqΔ⟩).trans_le (hlb u hu.1))
    (or_iff_not_imp_left.mpr fun h u hu ↦ (hbγ u hu.1).resolve_left h) fun u hu q hq hle ↦ by
      have h₁ : v u = i := congrArg Prod.fst hu.2
      have h₂ : m u = n := congrArg Prod.snd hu.2
      rw [← h₁]
      exact hvm u hu.1 q (hdH u (hTT hu) ⟨drops_mono hTT hq.1, hq.2⟩) (h₂.trans_le hle)
  have hTA : T₁ ⊆ A := h₁₀.trans (hTT.trans hT)
  have hHl'' (u) (hu : u ∈ T₁) (q) (hq : q ∈ H' u) : q < l u :=
    (hl u (hTA hu) q).mpr (hHl' u hu q hq)
  have hsmall : ∀ᶠ u in clubs, ∀ w < u, w ∈ T₀ → u ∈ T₁ → ∀ c, l u ≤ c → (Δ = univ ∨ c ≤ γ) →
      stage c (x u) < stage (b w) (x w) → GoodOn S (H' u) (x u) c := by
    refine eventually_diagonal fun w ↦ ?_
    by_cases hw : w ∈ T₀
    · exact (ih _ (hbe w hw.1) T₁ hTA H' hdH' hHl'').mono fun u hu _ ↦ hu
    · exact .of_forall fun u hw' ↦ (hw hw').elim
  obtain ⟨u, hu, h₁, h₂⟩ := hT₁.exists_of_eventually (hsmall.and (hst T₁ hTA))
  have hu₀ := (h₁₀ hu).1
  have hg (c) (hlc : l u ≤ c) (hcb : c ≤ b u) : GoodOn S (H' u) (x u) c := by
    refine (hgood u hu c hcb fun q hq hqΔ ↦
      ((hl u (hTA hu) q).mpr ⟨hq, hqΔ⟩).trans_le hlc).elim (fun ⟨w, hwu, hw, hlt⟩ ↦ ?_) id
    exact h₁ w hwu hw hu c hlc ((hbγ u hu₀).imp_right hcb.trans) hlt
  have hth := ((h₂ hu).mono (hdH' u hu)).propagate (hHl'' u hu)
    (fun c h h' ↦ hg c h h'.le) (hlb u hu₀)
  obtain ⟨_, ⟨⟨q, hq, rfl⟩, hv⟩, hn⟩ :=
    (hg (b u) (hlb u hu₀) le_rfl (hth.infinite (hHl'' u hu) (hlb u hu₀)) i).exists_gt n
  exact havoid u hu q hq hn.le hv

/-- Sets of places which contain the places where earlier branches leave are split at all nodes
above almost all members. -/
theorem IsRefined.good (hS : IsRefined S stage) (hΔ : Δ = univ ∨ ∃ d, Δ = Iio d)
    (hl : ∀ u ∈ A, ∀ q, q < l u ↔ q < u ∧ q ∈ Δ) (hst : Starts S Δ A x D l) (hT : T ⊆ A)
    (γ : OmegaOne) : ∀ᶠ u in clubs, u ∈ T → ∀ b, l u ≤ b → (Δ = univ ∨ b ≤ γ) →
      GoodOn S (drops T x D u ∩ Δ) (x u) b := by
  obtain ⟨e, he⟩ : ∃ e, ∀ p : OmegaOne × Branch, stage p.1 p.2 < e := by
    obtain ⟨e, he⟩ := (Ordinal.bddAbove_of_small :
      BddAbove (range fun p : OmegaOne × Branch ↦ stage p.1 p.2))
    exact ⟨Order.succ e, fun p ↦ Order.lt_succ_of_le (he ⟨p, rfl⟩)⟩
  exact (good_aux hS hΔ hl hst e T hT _ (fun _ _ ↦ subset_rfl) fun u hu q hq ↦
    (hl u (hT hu) q).mpr ⟨lt_of_mem_drops hq.1, hq.2⟩).mono fun u h hu b hb hγ ↦
      h hu b hb hγ (he (b, x u))

/-- If the places where earlier branches leave are thick for almost all members, then each
neighbourhood of almost all members contains all branches which leave the member at one of these
places. -/
theorem IsRefined.exists_hood (hS : IsRefined S stage) (hst : Starts S univ A x D id) :
    ∀ᶠ u in clubs, u ∈ A → ∀ F : Finset OmegaOne, ∃ d ∈ drops A x D u,
      ∀ z : Branch, IsDiff (x u) z d → z ∈ hood S (x u) F := by
  obtain ⟨o, -⟩ := exists_forall_lt countable_empty
  filter_upwards [hS.good (.inl rfl) (fun u _ q ↦ (and_iff_left (mem_univ q)).symm) hst subset_rfl
    o, hst A subset_rfl] with u h₁ h₂ hu F
  obtain ⟨c, hc⟩ := exists_forall_lt (F.countable_toSet.insert u)
  have h := (h₂ hu).propagate (c := c) (fun d hd ↦ lt_of_mem_drops hd.1)
    (fun b hb _ ↦ h₁ hu b hb (.inl rfl)) (hc u (mem_insert _ _)).le
  obtain ⟨d, hd, hz⟩ := h.exists_hood F fun b hb ↦ hc b (mem_insert_of_mem _ hb)
  exact ⟨d, hd.1, hz⟩

/-- The places are thick, if they are unbounded for each stationary part of the family. -/
theorem _root_.TopologyByExample.EfimovTree.Recurrent.starts (h : Recurrent A x D) :
    Starts S univ A x D id := fun T hT ↦ by
  obtain ⟨o, -⟩ := exists_forall_lt countable_empty
  filter_upwards [eventually_clubs.mpr (not_not_intro (h.mono hT).not_isStat |> not_not.mp |>
    fun h h' ↦ h (h'.mono fun u hu ↦ not_not.mp hu)), eventually_gt o] with u h₁ h₂ hu
  rw [inter_univ]
  refine thick_of_cofinal (fun _ ↦ lt_of_mem_drops) ?_ ⟨o, h₂⟩
  by_contra h'
  exact h₁ ⟨hu, h'⟩

/-! ### Families which first differ at one ordinal -/

variable {y : OmegaOne → Branch}

private theorem exists_section_on {β : Type*} (φ : OmegaOne → β) (h : (range φ).Countable)
    (T : Set OmegaOne) : ∃ B ⊆ T, B.Countable ∧ ∀ u ∈ T, ∃ v ∈ B, φ v = φ u := by
  obtain ⟨B, hB, hb⟩ := SurjOn.exists_bijOn_subset (surjOn_image φ T)
  exact ⟨B, hB, hb.mapsTo.countable_of_injOn hb.injOn (h.mono (image_subset_range _ _)),
    fun u hu ↦ hb.surjOn (mem_image_of_mem φ hu)⟩

/-- The places where the members leave each other are unbounded in `δ`. -/
private theorem cofinal_of_apart (hy : ∀ b < δ, Thin y b) (hd : Apart y δ) (hT : T ⊆ Ioi δ) :
    ∀ᶠ u in clubs, u ∈ T → ∀ ξ < δ, ∃ q ∈ drops T y D u ∩ Iio δ, ξ < q := by
  choose! B hBT hB hBs using fun ξ (hξ : ξ < δ) ↦ exists_section_on _ (hy ξ hξ).upTo T
  have hc : (⋃ ξ ∈ Iio δ, B ξ).Countable := (countable_Iio δ).biUnion hB
  obtain ⟨c, hc⟩ := exists_forall_lt hc
  filter_upwards [eventually_gt c] with u hu huT ξ hξ
  obtain ⟨w, hw, he⟩ := hBs ξ hξ u huT
  have hwu : w < u := (hc w (mem_biUnion (mem_Iio.mpr hξ) hw)).trans hu
  obtain ⟨q, hq, hdiff⟩ := not_agreeBelow_iff.mp (hd u w hwu.ne')
  obtain ⟨h₁, h₂⟩ := upTo_eq.mp he
  have hwδ : δ < w := hT (hBT ξ hξ hw)
  refine ⟨q, ⟨⟨(hq.trans hwδ).trans hwu, w, hBT ξ hξ hw, hwu, .inl ⟨hq.trans hwδ, hdiff⟩⟩, hq⟩, ?_⟩
  rcases lt_trichotomy ξ q with h | rfl | h
  exacts [h, (hdiff.2 h₂).elim, (hdiff.2 (h₁ q h)).elim]

/-- All neighbourhoods of almost all members of the family contain all branches which leave the
member at some place below `δ` in the direction of another member. -/
theorem IsRefined.exists_isDiff_hood (hS : IsRefined S stage) (hy : ∀ b < δ, Thin y b)
    (hd : Apart y δ) : ∀ᶠ u in clubs, ∀ F : Finset OmegaOne, ∃ v, ∃ d < δ,
      IsDiff (y u) (y v) d ∧ ∀ z : Branch, IsDiff (y u) z d → z ∈ hood S (y u) F := by
  have hne : (Iio δ).Nonempty := by
    by_contra! h
    obtain ⟨c, hc⟩ := exists_gt' δ
    exact hd δ c hc.ne fun b hb ↦ (h.subset hb).elim
  have h₁ : Starts S (Iio δ) (Ioi δ) y (fun _ ↦ δ) fun _ ↦ δ := fun T hT ↦
    (cofinal_of_apart hy hd hT).mono fun u h hu ↦ thick_of_cofinal (fun _ h ↦ h.2) (h hu) hne
  have h₂ : Starts S univ (Ioi δ) y (fun _ ↦ δ) id := fun T hT ↦ by
    have hg := eventually_diagonal fun γ ↦ hS.good (.inr ⟨δ, rfl⟩) (fun u (hu : δ < u) q ↦
      ⟨fun h ↦ ⟨h.trans hu, h⟩, fun h ↦ h.2⟩) h₁ hT γ
    filter_upwards [hg, h₁ T hT] with u h₃ h₄ hu
    exact ((h₄ hu).propagate (fun _ h ↦ h.2) (fun b hb hbu ↦ h₃ b hbu hu b hb (.inr le_rfl))
      (hT hu).le).mono (inter_subset_inter_right _ (subset_univ _))
  filter_upwards [hS.exists_hood h₂, eventually_gt δ] with u h₃ h₄ F
  obtain ⟨d, ⟨-, w, hw, hwu, h | h⟩, hz⟩ := h₃ h₄ F
  · obtain ⟨q, hq, hdiff⟩ := not_agreeBelow_iff.mp (hd u w hwu.ne')
    exact ⟨w, d, h.2.unique hdiff ▸ hq, h.2, hz⟩
  · exact (h.2.1.not_gt hw).elim

end TopologyByExample.EfimovSpace
