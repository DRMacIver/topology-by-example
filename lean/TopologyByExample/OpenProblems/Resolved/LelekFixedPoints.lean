/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic

/-!
# A noncompact locally compact path connected space with the fixed-point property

We adapt A. Lelek, Colloquium Mathematicum 24 (1972), 163–168,
doi:10.4064/cm-24-2-163-168. Our construction uses a single planar pseudo-arc.
Its nested charts give a continuous family of arcs from the origin to each
point except the opposite endpoint. The arcs accumulate on the pseudo-arc
as the missing point is approached. Auxiliary coordinates keep their interiors
disjoint. A path avoiding the origin cannot pass between distinct arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section
open Set Topology TopologicalSpace unitInterval Filter
open TopologyByExample.PseudoArcChains TopologyByExample.PseudoArcConstruction

namespace TopologyByExample.OpenProblems.Resolved.LelekFixedPoints

private abbrev E := ℝ × ℝ
private abbrev K := PseudoArcConstruction.Space
private def p : K := ⟨(1, 0), one_mem_carrier⟩
private def q : K := ⟨(0, 0), zero_mem_carrier⟩
private abbrev S (n : ℕ) := (stage n).chain.support
private abbrev c (n : ℕ) := (stage n).chart

private theorem rect_eq (n : ℕ) {δ η : ℝ} (hd : 0 < δ) (hh : 0 < η) :
    (rectangleChain n δ η hd hh).support =
      Ioo (-3 * δ / 4) (δ * n + 3 * δ / 4) ×ˢ Ioo (-η) η := by
  ext ⟨x, y⟩
  constructor
  · intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    change (x, y) ∈ rectangleLink δ η i.val at hi
    have hle : (i.val : ℝ) ≤ n := by exact_mod_cast Nat.le_of_lt_succ i.isLt
    refine ⟨⟨?_, ?_⟩, hi.2⟩
    · dsimp; nlinarith [hi.1.1, Nat.cast_nonneg (α := ℝ) i.val]
    · dsimp; nlinarith [hi.1.2]
  · rintro ⟨⟨h₁, h₂⟩, hy⟩
    dsimp at h₁ h₂
    rcases le_total x 0 with h|h
    · refine mem_iUnion.mpr ⟨⟨0, Nat.succ_pos n⟩, ?_⟩
      change (x, y) ∈ rectangleLink δ η 0
      exact ⟨⟨by dsimp; push_cast; linarith, by dsimp; push_cast; linarith⟩, hy⟩
    rcases le_total x (δ * n) with k|k
    · exact rectangle_subset_support n hd hh ⟨⟨h, k⟩, hy⟩
    refine mem_iUnion.mpr ⟨⟨n, Nat.lt_succ_self n⟩, ?_⟩
    change (x, y) ∈ rectangleLink δ η n
    exact ⟨⟨by dsimp; linarith, h₂⟩, hy⟩

private theorem cv (n : ℕ) : Convex ℝ ((c n) ⁻¹' S n) := by
  unfold S ChartChain.chain
  rw [OpenChain.support_map, preimage_image_eq _ (c n).injective, rect_eq]
  exact (convex_Ioo _ _).prod (convex_Ioo _ _)

private def line (n : ℕ) (x : K) (t : I) : E :=
  c n ((t : ℝ) • (c n).symm x.val)

private theorem line_mem (n : ℕ) (x : K) (t : I) : line n x t ∈ S n := by
  have hz : (0 : E) ∈ (c n) ⁻¹' S n := by
    change c n (0, 0) ∈ S n
    rw [(stage n).chart_zero]
    exact (stage n).zero_mem
  have hx : (c n).symm x.val ∈ (c n) ⁻¹' S n := by
    rw [mem_preimage, Homeomorph.apply_symm_apply]
    exact mem_iInter.mp x.property n
  have h := cv n hz hx (sub_nonneg.mpr t.property.2) t.property.1 (by ring)
  rw [smul_zero, zero_add] at h
  exact h

private def strip (n : ℕ) (x : K) (t : I) (u : ℝ) : E :=
  c n ((1 - u) • (c n).symm (line n x t) + u • (c n).symm (line (n + 1) x t))

private theorem strip_mem (n : ℕ) (x : K) (t : I) {u : ℝ} (hu : u ∈ Icc 0 1) :
    strip n x t u ∈ S n := by
  have ha : (c n).symm (line n x t) ∈ (c n) ⁻¹' S n := by
    rw [mem_preimage, Homeomorph.apply_symm_apply]
    exact line_mem n x t
  have hb : (c n).symm (line (n + 1) x t) ∈ (c n) ⁻¹' S n := by
    rw [mem_preimage, Homeomorph.apply_symm_apply]
    exact (stage_closureRefines n).closure_support_subset (subset_closure (line_mem _ x t))
  exact cv n ha hb (sub_nonneg.mpr hu.2) hu.1 (by ring)

private def u (x : K) := (dist x p)⁻¹

private def draw (x : K) (t : I) := strip ⌊u x⌋₊ x t (u x - ⌊u x⌋₊)

private theorem draw_mem (x : K) (t : I) (n : ℕ) (hn : n ≤ u x) : draw x t ∈ S n := by
  have hs : Antitone S :=
    antitone_nat_of_succ_le fun i ↦ subset_closure.trans
      (stage_closureRefines i).closure_support_subset
  have hu : 0 ≤ u x := inv_nonneg.mpr dist_nonneg
  apply hs (Nat.le_floor hn)
  exact strip_mem _ _ _ ⟨sub_nonneg.mpr (Nat.floor_le hu),
    by linarith [Nat.lt_floor_add_one (u x)]⟩

private theorem draw_eq (x : K) (t : I) (n : ℕ) (hn : u x ∈ Icc (n : ℝ) (n + 1)) :
    draw x t = strip n x t (u x - n) := by
  rcases hn.2.eq_or_lt with he | hlt
  · have hk : ⌊(n : ℝ) + 1⌋₊ = n + 1 := by rw [← Nat.cast_add_one, Nat.floor_natCast]
    simp [draw, he, hk, strip]
  · rw [draw, Nat.floor_eq_iff (le_trans (Nat.cast_nonneg _) hn.1) |>.mpr ⟨hn.1, hlt⟩]

private theorem continuous_draw : ContinuousOn (fun z : K × I ↦ draw z.1 z.2)
    {z | z.1 ≠ p} := by
  let A (n : ℕ) := {z : K × I | (n : ℝ) * dist z.1 p ≤ 1 ∧ 1 ≤ (n + 1 : ℝ) * dist z.1 p}
  have hcl (n : ℕ) : IsClosed (A n) :=
    (isClosed_le (show Continuous (fun z : K × I ↦ (n : ℝ) * dist z.1 p) by fun_prop)
      continuous_const).inter (isClosed_le continuous_const
        (show Continuous (fun z : K × I ↦ (n + 1 : ℝ) * dist z.1 p) by fun_prop))
  have hsub (z : K × I) (n : ℕ) (hz : z ∈ A n) : z.1 ≠ p := by
    intro h
    have := hz.2
    norm_num [h] at this
  have hcu (n : ℕ) : ContinuousOn (fun z : K × I ↦ u z.1) (A n) :=
    (continuous_fst.dist continuous_const).continuousOn.inv₀
      (fun z h ↦ dist_ne_zero.mpr (hsub z n h))
  have hpiece (n : ℕ) : ContinuousOn (fun z : K × I ↦ draw z.1 z.2) (A n) := by
    have hc : Continuous (fun z : (K × I) × ℝ ↦ strip n z.1.1 z.1.2 (z.2 - n)) := by
      unfold strip line
      fun_prop
    refine (hc.comp_continuousOn (continuousOn_id.prodMk (hcu n))).congr ?_
    intro z hz
    have hp := dist_pos.mpr (hsub z n hz)
    apply draw_eq
    rw [u, ← one_div]
    exact ⟨(le_div_iff₀ hp).mpr hz.1, (div_le_iff₀ hp).mpr hz.2⟩
  intro z hz
  obtain ⟨N, hN⟩ := exists_nat_gt (u z.1)
  have hp := dist_pos.mpr (show z.1 ≠ p from hz)
  have hnear : {w : K × I | 1 < (N : ℝ) * dist w.1 p} ∈ 𝓝 z := by
    apply (isOpen_lt continuous_const (by fun_prop)).mem_nhds
    rwa [u, ← one_div, div_lt_iff₀ hp] at hN
  have hf := (locallyFinite_of_finite (fun i : Fin N ↦ A i.val)).continuousOn_iUnion
    (fun i ↦ hcl i.val) (fun i ↦ hpiece i.val)
  apply ContinuousAt.continuousWithinAt
  apply hf.continuousAt
  filter_upwards [hnear] with w hw
  change 1 < (N : ℝ) * dist w.1 p at hw
  have hk : 0 < dist w.1 p := by
    by_contra! h
    nlinarith [Nat.cast_nonneg (α := ℝ) N]
  have hu : 0 ≤ u w.1 := inv_nonneg.mpr hk.le
  have hl : u w.1 < N := by rwa [u, ← one_div, div_lt_iff₀ hk]
  refine mem_iUnion.mpr ⟨⟨⌊u w.1⌋₊, (Nat.floor_lt hu).mpr hl⟩, ?_⟩
  have ha := Nat.floor_le hu
  have hb := Nat.lt_floor_add_one (u w.1)
  rw [u, ← one_div, le_div_iff₀ hk, one_div] at ha
  rw [u, ← one_div, div_lt_iff₀ hk, one_div] at hb
  exact ⟨ha, hb.le⟩

private abbrev W := (K × I) × E

private def graph : Set W :=
  {z | (z.1.1 = p ∧ z.2 ∈ carrier) ∨ (z.1.1 ≠ p ∧ z.2 = draw z.1.1 z.1.2)}

private theorem compact_graph : IsCompact graph := by
  have hc : IsClosed graph := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro z hz
    change z ∉ graph at hz
    by_cases he : z.1.1 = p
    · have hn : z.2 ∉ ⋂ n, closure (S n) := by
        rw [← limitSet_eq_iInter_closure (fun n ↦ (stage n).chain) stage_closureRefines]
        exact fun h ↦ hz (Or.inl ⟨he, h⟩)
      obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
      have hnear : {w : W | (n : ℝ) * dist w.1.1 p < 1} ∈ 𝓝 z := by
        apply (isOpen_lt (by fun_prop) continuous_const).mem_nhds
        simp [he]
      filter_upwards [hnear, (isClosed_closure.isOpen_compl.preimage
        (continuous_snd : Continuous (Prod.snd : W → E))).mem_nhds hn] with w hw hnot
      rintro (⟨-, hw'⟩|⟨hw', heq⟩)
      · exact hnot (subset_closure (mem_iInter.mp hw' n))
      · apply hnot
        rw [heq]
        apply subset_closure
        apply draw_mem
        rw [u, ← one_div, le_div_iff₀ (dist_pos.mpr hw')]
        exact le_of_lt hw
    · have ho : IsOpen {w : K × I | w.1 ≠ p} := isOpen_ne_fun continuous_fst continuous_const
      have hd := (continuous_draw.continuousAt (ho.mem_nhds he)).comp
        (continuous_fst : Continuous (Prod.fst : W → K × I)).continuousAt
      have hne : z.2 ≠ draw z.1.1 z.1.2 := fun h ↦ hz (Or.inr ⟨he, h⟩)
      filter_upwards [(ho.preimage continuous_fst).mem_nhds he,
        (continuous_snd.continuousAt.prodMk_nhds hd)
          (isClosed_diagonal.isOpen_compl.mem_nhds hne)] with w hw hw'
      exact fun h ↦ h.elim (fun k ↦ hw k.1) (fun k ↦ hw' k.2)
  have hb : IsCompact (closure (S 0)) :=
    Metric.isCompact_iff_isClosed_bounded.mpr
      ⟨isClosed_closure, initial_hasMesh.isBounded_support.closure⟩
  refine (isCompact_univ.prod hb).of_isClosed_subset hc ?_
  intro z hz
  refine ⟨trivial, subset_closure ?_⟩
  rcases hz with ⟨-, h⟩ | ⟨-, h⟩
  · exact mem_iInter.mp h 0
  · rw [h]
    exact draw_mem _ _ _ (by simp [u])

private abbrev Ambient := E × ℝ × E × ℝ

private def tag (x : K) (t : I) : ℝ :=
  (t : ℝ) * (1 - t) * dist x p * dist x q

private def pack (z : W) : Ambient :=
  let r := tag z.1.1 z.1.2
  (z.2, r, r • z.1.1.val, r * z.1.2)

private def tip (x : K) : Ambient := (x.val, 0, 0, 0)

private def arm (x : K) (t : I) := pack ((x, t), draw x t)

private theorem cont_pack : Continuous pack := by unfold pack tag; fun_prop

private theorem cont_arm {x : K} (hx : x ≠ p) : Continuous (arm x) := by
  have hc : Continuous (fun t ↦ draw x t) :=
    continuous_draw.comp_continuous (continuous_const.prodMk continuous_id) (fun _ ↦ hx)
  exact cont_pack.comp ((continuous_const.prodMk continuous_id).prodMk hc)

private theorem arm_zero (x : K) : arm x 0 = tip q := by
  have h (n : ℕ) : c n (0 : E) = (0, 0) := (stage n).chart_zero
  simp [arm, pack, tag, draw, strip, line, h, tip, q,
    show ∀ n, (c n).symm (0, 0) = 0 from fun n ↦ (c n).symm_apply_eq.mpr (h n).symm]

private theorem arm_one (x : K) : arm x 1 = tip x := by
  simp [arm, pack, tag, draw, strip, line, tip, ← add_smul]

private theorem arm_q (t : I) : arm q t = tip q := by
  have h (n : ℕ) : c n (0 : E) = (0, 0) := (stage n).chart_zero
  simp [arm, pack, tag, draw, strip, line, h, tip, q,
    show ∀ n, (c n).symm (0, 0) = 0 from fun n ↦ (c n).symm_apply_eq.mpr (h n).symm]

private abbrev fan := pack '' graph
private abbrev X := fan \ {tip p}

private theorem tip_in (x : K) : tip x ∈ fan := by
  exact ⟨((p, 0), x.val), Or.inl ⟨rfl, x.property⟩, by simp [pack, tag, tip]⟩

private theorem tip_inj : Function.Injective tip :=
  fun _ _ h ↦ Subtype.ext (congrArg Prod.fst h)

private theorem noncompact : ¬ CompactSpace X := by
  intro h
  have hf : IsClosed ({p}ᶜ : Set K) := by
    have he : tip ⁻¹' X = {p}ᶜ := by
      ext x
      simp only [X, mem_preimage, Set.mem_sdiff, tip_in, mem_singleton_iff, tip_inj.eq_iff,
        mem_compl_iff, true_and]
    rw [← he]
    exact (isCompact_iff_compactSpace.mpr h).isClosed.preimage (by unfold tip; fun_prop)
  have ho : IsOpen ({p} : Set K) := isClosed_compl_iff.mp hf
  have he := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty p)
  have hm : q ∈ ({p} : Set K) := he.symm ▸ mem_univ _
  exact (show (0 : ℝ) ≠ 1 from zero_ne_one)
    (congrArg (fun x : K ↦ x.val.1) (show q = p from hm))

private theorem qp : q ≠ p :=
  fun h ↦ zero_ne_one (congrArg (fun x : K ↦ x.val.1) h)

private theorem tag_zero {x : K} {t : I} (hx : x ≠ p) (h : tag x t = 0) :
    arm x t = tip q ∨ (t = 1 ∧ arm x t = tip x) := by
  by_cases e : x = q
  · exact .inl (e ▸ arm_q t)
  have h' : (t : ℝ) * (1 - t) = 0 :=
    (mul_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (dist_ne_zero.mpr e))).resolve_right
      (dist_ne_zero.mpr hx)
  rcases mul_eq_zero.mp h' with h₁|h₁
  · rw [show t = 0 from Subtype.ext h₁]
    exact Or.inl (arm_zero x)
  · rw [show t = 1 from Subtype.ext (sub_eq_zero.mp h₁).symm]
    exact Or.inr ⟨rfl, arm_one x⟩

private theorem arm_in {x : K} (hx : x ≠ p) (t : I) : arm x t ∈ X := by
  refine ⟨⟨((x, t), draw x t), Or.inr ⟨hx, rfl⟩, rfl⟩, ?_⟩
  intro h
  change arm x t = tip p at h
  rcases tag_zero hx (show tag x t = 0 from congrArg (fun a : Ambient ↦ a.2.1) h)
    with e|⟨-, e⟩
  · exact qp (tip_inj (e.symm.trans h))
  · exact hx (tip_inj (e.symm.trans h))

private theorem all_arms (a : Ambient) (ha : a ∈ X) :
    ∃ x : K, x ≠ p ∧ a ∈ range (arm x) := by
  obtain ⟨⟨⟨⟨x, t⟩, y⟩, h, rfl⟩, hn⟩ := ha
  rcases h with ⟨e, h⟩|⟨e, h⟩
  · change x = p at e
    subst x
    let z : K := ⟨y, h⟩
    have he : pack ((p, t), y) = tip z := by simp [pack, tag, tip, z]
    exact ⟨z, fun k ↦ hn (he.trans (congrArg tip k)), 1, (arm_one z).trans he.symm⟩
  exact ⟨x, e, t, congrArg (fun b ↦ pack ((x, t), b)) h.symm⟩

private def label (a : Ambient) : E := a.2.1⁻¹ • a.2.2.1

private theorem label_eq {x : K} {t : I} (h : (arm x t).2.1 ≠ 0) :
    label (arm x t) = x.val := inv_smul_smul₀ h x.val

private theorem tag_vanish {a : Ambient} (ha : a ∈ X) (h : a.2.1 = 0) :
    a.1 ∈ carrier := by
  obtain ⟨x, hx, t, rfl⟩ := all_arms a ha
  rcases tag_zero hx h with e|⟨-, e⟩
  · rw [e]; exact q.property
  · rw [e]; exact x.property

private theorem join_le {a b : I} (h : a ≤ b) : JoinedIn (Icc a b) a b := by
  refine ⟨⟨⟨fun t ↦ max a (min b t), by fun_prop⟩, ?_, ?_⟩, ?_⟩
  · change max a (min b 0) = a
    exact max_eq_left ((min_le_right _ _).trans bot_le)
  · change max a (min b 1) = b
    rw [min_eq_left (show b ≤ 1 from le_top), max_eq_right h]
  · exact fun t ↦ ⟨le_max_left _ _, max_le h (min_le_left _ _)⟩

private theorem const_on {a b : I} {g : I → E} (hg : ContinuousOn g (Ioo a b))
    (hs : MapsTo g (Ioo a b) carrier) {t v : I} (ht : t ∈ Ioo a b) (hv : v ∈ Ioo a b) :
    g t = g v := by
  have hj : JoinedIn (Ioo a b) t v := by
    rcases le_total t v with h|h
    · exact (join_le h).mono (fun _ hw ↦ ⟨ht.1.trans_le hw.1, hw.2.trans_lt hv.2⟩)
    apply JoinedIn.symm
    exact (join_le h).mono (fun _ hw ↦ ⟨hv.1.trans_le hw.1, hw.2.trans_lt ht.2⟩)
  have hk := ((hj.map hg).mono hs.image_subset).joined_subtype
  exact congrArg Subtype.val (totallyPathDisconnectedSpace.eq_of_joined _ _ hk)

private abbrev away := X \ {tip q}

private theorem gap {g : I → Ambient} (hg : Continuous g) (hs : ∀ t, g t ∈ away) :
    PathLoopErasure.EqualGapEnds (fun t ↦ (g t).1) {t | (g t).2.1 = 0} := by
  intro a ha b hb hab hn
  rcases hab.eq_or_lt with rfl|hab
  · rfl
  have hnt : ∀ t ∈ Ioo a b, (g t).2.1 ≠ 0 := fun t ht h ↦ hn t h ht.1 ht.2
  have hl : ContinuousOn (fun t ↦ label (g t)) (Ioo a b) :=
    (hg.snd.fst.continuousOn.inv₀ hnt).smul hg.snd.snd.fst.continuousOn
  have hsub : MapsTo (fun t ↦ label (g t)) (Ioo a b) carrier := by
    intro t ht
    have h := hnt t ht
    obtain ⟨x, -, v, he⟩ := all_arms _ (hs t).1
    change label (g t) ∈ carrier
    rw [← he] at h ⊢
    rw [label_eq h]
    exact x.property
  obtain ⟨v, hv⟩ := nonempty_Ioo.mpr hab
  let x : K := ⟨_, hsub hv⟩
  have hall (t : I) (ht : t ∈ Ioo a b) :
      x ≠ p ∧ g t ∈ range (arm x) := by
    have he : label (g t) = x.val := const_on hl hsub ht hv
    have h := hnt t ht
    obtain ⟨y, hy, s, hys⟩ := all_arms _ (hs t).1
    rw [← hys] at h he
    have hyx : y = x := Subtype.ext ((label_eq h).symm.trans he)
    exact hyx ▸ And.intro hy (show g t ∈ range (arm y) from ⟨s, hys⟩)
  have hx := (hall v hv).1
  have hmem : Icc a b ⊆ g ⁻¹' range (arm x) := by
    rw [← closure_Ioo hab.ne]
    exact closure_minimal (fun t ht ↦ (hall t ht).2)
      ((isCompact_range (cont_arm hx)).isClosed.preimage hg)
  have htip (t : I) (ht : t ∈ Icc a b) (hz : (g t).2.1 = 0) : g t = tip x := by
    obtain ⟨s, he⟩ := hmem ht
    rw [← he] at hz ⊢
    exact ((tag_zero hx hz).resolve_left fun e ↦ (hs t).2 (he.symm.trans e)).2
  change (g a).1 = (g b).1
  rw [htip a (left_mem_Icc.mpr hab.le) ha, htip b (right_mem_Icc.mpr hab.le) hb]

private theorem tips_equal {x y : K} (h : JoinedIn away (tip x) (tip y)) : x = y := by
  obtain ⟨g, hs⟩ := h
  have hcl := isClosed_eq g.continuous.snd.fst (continuous_const (y := (0 : ℝ)))
  have h₀ : (g 0).2.1 = 0 := by rw [g.source]; rfl
  have h₁ : (g 1).2.1 = 0 := by rw [g.target]; rfl
  obtain ⟨f, hf, he, hsub, -⟩ := PathLoopErasure.exists_continuous_gap_extension
    hcl h₀ h₁ g.continuous.fst (gap g.continuous hs)
  have hk (t : I) : f t ∈ carrier := by
    obtain ⟨s, hs', heq⟩ := hsub (mem_range_self t)
    rw [← heq]
    exact tag_vanish (hs s).1 hs'
  let F : I → K := fun t ↦ ⟨f t, hk t⟩
  have hj : Joined x y := by
    refine ⟨⟨⟨F, hf.subtype_mk _⟩, Subtype.ext ?_, Subtype.ext ?_⟩⟩
    · change f 0 = x.val
      rw [he 0 h₀, g.source]
      rfl
    · change f 1 = y.val
      rw [he 1 h₁, g.target]
      rfl
  exact totallyPathDisconnectedSpace.eq_of_joined x y hj

private theorem tag_cases {x : K} (hp : x ≠ p) (hq : x ≠ q) {t : I}
    (h : tag x t = 0) : t = 0 ∨ t = 1 := by
  have h' : (t : ℝ) * (1 - t) = 0 :=
    (mul_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (dist_ne_zero.mpr hq))).resolve_right
      (dist_ne_zero.mpr hp)
  exact (mul_eq_zero.mp h').imp (fun he ↦ Subtype.ext he)
    (fun he ↦ Subtype.ext (sub_eq_zero.mp he).symm)

private theorem arm_inj {x : K} (hp : x ≠ p) (hq : x ≠ q) :
    Function.Injective (arm x) := by
  intro s t e
  have ht : tag x s = tag x t := congrArg (fun z : Ambient ↦ z.2.1) e
  by_cases h : tag x s = 0
  · have hn : arm x 0 ≠ arm x 1 := by
      rw [arm_zero, arm_one]
      exact fun he ↦ hq (tip_inj he.symm)
    rcases tag_cases hp hq h with rfl|rfl <;>
      rcases tag_cases hp hq (ht.symm.trans h) with rfl|rfl
    · rfl
    · exact (hn e).elim
    · exact (hn e.symm).elim
    · rfl
  have he : tag x s * (s : ℝ) = tag x t * (t : ℝ) := congrArg (fun z : Ambient ↦ z.2.2.2) e
  rw [← ht] at he
  exact Subtype.ext (mul_left_cancel₀ h he)

private theorem to_tip {x : K} (hx : x ≠ p) {a : Ambient} (ha : a ∈ range (arm x))
    (hn : a ≠ tip q) : JoinedIn away a (tip x) := by
  obtain ⟨t, rfl⟩ := ha
  have hq : x ≠ q := fun h ↦ hn (h ▸ arm_q t)
  have ht : t ≠ 0 := fun e ↦ hn (e ▸ arm_zero x)
  have hj := (join_le (show t ≤ 1 from le_top)).map (cont_arm hx).continuousOn
  rw [arm_one] at hj
  apply hj.mono
  rintro _ ⟨s, hs, rfl⟩
  refine ⟨arm_in hx s, fun h ↦ ht ?_⟩
  have he : s = 0 := arm_inj hx hq (h.trans (arm_zero x).symm)
  exact le_antisymm (hs.1.trans he.le) bot_le

private theorem remains {x : K} (hx : x ≠ p) {a b : Ambient} (ha : a ∈ range (arm x))
    (hj : JoinedIn away a b) : b ∈ range (arm x) := by
  obtain ⟨y, hy, hb⟩ := all_arms b hj.target_mem.1
  have he := tips_equal (((to_tip hx ha hj.source_mem.2).symm.trans hj).trans
    (to_tip hy hb hj.target_mem.2))
  exact he.symm ▸ hb

private theorem fixed : FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  let o : X := ⟨tip q, tip_in q, fun h ↦ qp (tip_inj h)⟩
  by_cases ho : f o = o
  · exact ⟨o, ho⟩
  obtain ⟨x, hx, ha⟩ := all_arms _ (f o).property
  have hq : x ≠ q := by
    rintro rfl
    obtain ⟨t, ht⟩ := ha
    exact ho (Subtype.ext (ht.symm.trans (arm_q t)))
  let b : I → X := fun t ↦ ⟨arm x t, arm_in hx t⟩
  let g : I → Ambient := fun t ↦ (f (b t)).val
  have hg : Continuous g := continuous_subtypeVal.comp (hf.comp ((cont_arm hx).subtype_mk _))
  have hstart : g 0 ∈ range (arm x) := by
    change (f (b 0)).val ∈ _
    rwa [show b 0 = o from Subtype.ext (arm_zero x)]
  let H := {t | g t = tip q} ∪ {(1 : I)}
  have hcl : IsClosed H := (isClosed_eq hg continuous_const).union isClosed_singleton
  obtain ⟨s, hs⟩ := hcl.isCompact.exists_isLeast (show H.Nonempty from ⟨1, Or.inr rfl⟩)
  have hm : MapsTo g (Icc 0 s) (range (arm x)) := by
    intro t ht
    by_cases he : g t = tip q
    · exact ⟨0, (arm_zero x).trans he.symm⟩
    apply remains hx hstart
    apply ((join_le ht.1).map hg.continuousOn).mono
    rintro _ ⟨v, hv, rfl⟩
    refine ⟨(f (b v)).property, fun h ↦ he ?_⟩
    have hvt : v = t := le_antisymm hv.2 (ht.2.trans (hs.2 (Or.inl h)))
    exact hvt ▸ (show g v = tip q from h)
  let m := Function.invFun (arm x) ∘ g
  have he (t : I) (ht : t ∈ Icc 0 s) : arm x (m t) = g t := Function.invFun_eq (hm ht)
  have hc : ContinuousOn m (Icc 0 s) :=
    ((cont_arm hx).isClosedEmbedding (arm_inj hx hq)).isEmbedding.isInducing.continuousOn_iff.mpr
      (hg.continuousOn.congr he)
  have hle : m s ≤ s := by
    rcases hs.1 with h|h
    · have h₀ : m s = 0 := arm_inj hx hq
        ((he s ⟨bot_le, le_rfl⟩).trans ((show g s = tip q from h).trans (arm_zero x).symm))
      rw [h₀]
      exact bot_le
    · exact le_top.trans (show (1 : I) ≤ s from (show s = 1 from h).ge)
  obtain ⟨t, ht, hfix⟩ := exists_mem_Icc_isFixedPt hc bot_le bot_le hle
  exact ⟨b t, Subtype.ext ((he t ht).symm.trans (congrArg (arm x) hfix))⟩

private theorem paths : PathPreconnectedSpace X := by
  have hj (a : X) : JoinedIn X (tip q) a.val := by
    obtain ⟨x, hx, t, he⟩ := all_arms _ a.property
    have h := (join_le (show 0 ≤ t from bot_le)).map (cont_arm hx).continuousOn
    rw [arm_zero, he] at h
    exact h.mono (by rintro _ ⟨u, -, rfl⟩; exact arm_in hx u)
  exact ⟨fun a b ↦ ((hj a).symm.trans (hj b)).joined_subtype⟩

/-- Lelek's combination of local compactness, arcwise connectedness and fixed points. -/
public theorem proved : FrontierMined.PolishObstructionRowMUA11595 := by
  have hf : IsClosed fan := (compact_graph.image cont_pack).isClosed
  have ho : IsOpen ({tip p}ᶜ : Set Ambient) := isClosed_singleton.isOpen_compl
  exact ⟨X, inferInstance, (hf.isGδ.inter ho.isGδ).isCompletelyMetrizableSpace,
    inferInstance, paths, fixed, noncompact,
    (hf.isLocallyClosed.inter ho.isLocallyClosed).locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.LelekFixedPoints
