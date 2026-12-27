/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.LongRay
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.QuotientImplicationsMore
import Mathlib.SetTheory.Cardinal.Regular

/-!
# A long ray of length `ω_ω`

Let `X` be the lexicographic product of the ordinal `ω_ω` and `[0, 1)`, and suppose that a
continuous map `f` of `X` into itself has no fixed point. Then `x < f x` for all `x`. Let
`c = ω_(n + 1)` be larger than `f 0`, and let `x` be the least point with `f x = c`. Then `x < c`,
so `x` is a limit of a set of fewer than `ω_(n + 1)` smaller points, whose images are bounded
below `c`. This contradicts the continuity of `f`. The points `ω_n` are cofinal in `X`, so that
`X` is normal and not countably compact, hence not pseudocompact.

The proof that the order is conditionally complete is the one for the long ray in
`TopologyByExample.Spaces.LongRay`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Prod.Lex
open scoped Ordinal Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LongRayOmega

open FrontierMined

/-! ### Completeness -/

section Complete

variable {A : Type} [ConditionallyCompleteLinearOrderBot A] [SuccOrder A] [NoMaxOrder A]

private theorem exists_isLUB (s : Set (A ×ₗ Ico (0 : ℝ) 1)) (hs : s.Nonempty)
    (hb : BddAbove s) : ∃ x, IsLUB s x := by
  set F : Set A := (fun p : A ×ₗ Ico (0 : ℝ) 1 ↦ (ofLex p).1) '' s
  have hAne : F.Nonempty := hs.image _
  have hAb : BddAbove F := by
    obtain ⟨u, hu⟩ := hb
    exact ⟨(ofLex u).1, by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hu hp)⟩
  set a := sSup F
  have hle (p) (hp : p ∈ s) : (ofLex p).1 ≤ a := le_csSup hAb ⟨p, hp, rfl⟩
  have hge (v : A ×ₗ Ico (0 : ℝ) 1) (hv : v ∈ upperBounds s) : a ≤ (ofLex v).1 :=
    csSup_le hAne (by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hv hp))
  by_cases haA : a ∈ F
  · set T : Set ℝ := {r | ∃ p ∈ s, (ofLex p).1 = a ∧ ((ofLex p).2 : ℝ) = r}
    obtain ⟨p₀, hp₀, hp₀a⟩ := haA
    have hTne : T.Nonempty := ⟨_, p₀, hp₀, hp₀a, rfl⟩
    have hTb : BddAbove T := ⟨1, by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.2.le⟩
    have hτ0 : 0 ≤ sSup T := (ofLex p₀).2.property.1.trans (le_csSup hTb ⟨p₀, hp₀, hp₀a, rfl⟩)
    have hτ1 : sSup T ≤ 1 :=
      csSup_le hTne (by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.2.le)
    -- an upper bound with first coordinate `a` has second coordinate at least `sup T`
    have hτv (w : Ico (0 : ℝ) 1) (hv : toLex (a, w) ∈ upperBounds s) : sSup T ≤ w := by
      refine csSup_le hTne ?_
      rintro _ ⟨p, hp, hpa, rfl⟩
      obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      rcases toLex_le_toLex.1 (hv hp) with h | ⟨-, h⟩
      · exact absurd hpa h.ne
      · exact h
    rcases hτ1.lt_or_eq with hτ1 | hτ1
    · refine ⟨toLex (a, ⟨sSup T, hτ0, hτ1⟩), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        rcases (hle _ hp).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · exact toLex_le_toLex.2 (Or.inr ⟨h, le_csSup hTb ⟨_, hp, h, rfl⟩⟩)
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · change a = y at h
          subst h
          exact toLex_le_toLex.2 (Or.inr ⟨rfl, hτv w hv⟩)
    · refine ⟨toLex (Order.succ a, icoZero), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        exact toLex_le_toLex.2 (Or.inl ((hle _ hp).trans_lt (Order.lt_succ a)))
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex'.2 ⟨Order.succ_le_of_lt h, fun _ ↦ icoZero_le w⟩
        · change a = y at h
          subst h
          exact absurd (hτv w hv) (not_le.2 (by rw [hτ1]; exact w.property.2))
  · refine ⟨toLex (a, icoZero), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
    · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      refine toLex_le_toLex.2 (Or.inl ((hle _ hp).lt_of_ne ?_))
      rintro rfl
      exact haA ⟨_, hp, rfl⟩
    · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
      exact toLex_le_toLex'.2 ⟨hge _ hv, fun _ ↦ icoZero_le w⟩

end Complete

/-! ### The space -/

/-- The ordinals below `ω_ω`. -/
private abbrev A : Type := (ω_ ω : Ordinal.{0}).ToType

private def toOrd (a : A) : Ordinal.{0} := (Ordinal.ToType.mk.symm a).val

private theorem toOrd_lt (a : A) : toOrd a < ω_ ω := (Ordinal.ToType.mk.symm a).property

private theorem toOrd_lt_iff {a b : A} : toOrd a < toOrd b ↔ a < b :=
  (Ordinal.ToType.mk (o := (ω_ ω : Ordinal.{0}))).symm.lt_iff_lt

private def ofOrd (o : Ordinal.{0}) (h : o < ω_ ω) : A := Ordinal.ToType.mk ⟨o, h⟩

private theorem toOrd_ofOrd {o : Ordinal.{0}} (h : o < ω_ ω) : toOrd (ofOrd o h) = o := by
  simp [toOrd, ofOrd]

private theorem omega_lt (n : ℕ) : ω_ (n + 1) < (ω_ ω : Ordinal.{0}) := by
  refine Ordinal.omega_lt_omega.mpr ?_
  exact_mod_cast Ordinal.natCast_lt_omega0 (n + 1)

private theorem exists_lt_omega (a : A) : ∃ n : ℕ, toOrd a < ω_ (n + 1) := by
  obtain ⟨b, hb, h⟩ := (Ordinal.isNormal_omega.lt_iff_exists_lt Ordinal.isSuccLimit_omega0).mp
    (toOrd_lt a)
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp hb
  exact ⟨n, h.trans (Ordinal.omega_lt_omega.mpr (lt_add_one _))⟩

private instance : NoMaxOrder A where
  exists_gt a := by
    obtain ⟨n, hn⟩ := exists_lt_omega a
    exact ⟨ofOrd _ (omega_lt n), toOrd_lt_iff.mp (by rwa [toOrd_ofOrd])⟩

private instance : Nonempty A := ⟨ofOrd _ (omega_lt 0)⟩

private instance : OrderBot A := WellFoundedLT.toOrderBot A

private instance : ConditionallyCompleteLinearOrderBot A :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot A

private instance : SuccOrder A := SuccOrder.ofLinearWellFoundedLT A

private abbrev X : Type := A ×ₗ Ico (0 : ℝ) 1

private instance : OrderBot X where
  bot := toLex (⊥, icoZero)
  bot_le p := by
    obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
    exact toLex_le_toLex'.2 ⟨bot_le, fun _ ↦ icoZero_le t⟩

private instance : ConditionallyCompleteLinearOrderBot X :=
  conditionallyCompleteLinearOrderBotOfExistsIsLUB X exists_isLUB

private instance : TopologicalSpace X := Preorder.topology _

private instance : OrderTopology X := ⟨rfl⟩

private def c (n : ℕ) : X := toLex (ofOrd _ (omega_lt n), icoZero)

private theorem lt_c {x : X} {n : ℕ} : x < c n ↔ toOrd (ofLex x).1 < ω_ (n + 1) := by
  obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective x
  rw [c, toLex_lt_toLex]
  have h1 : a < ofOrd _ (omega_lt n) ↔ toOrd a < ω_ (n + 1) := by
    rw [← toOrd_lt_iff, toOrd_ofOrd]
  refine ⟨fun h ↦ ?_, fun h ↦ .inl (h1.mpr h)⟩
  rcases h with h | h
  · exact h1.mp h
  · exact absurd h.2 (icoZero_le t).not_gt

/-- Families of fewer than `ω_(n + 1)` points are bounded below `ω_(n + 1)`. -/
private theorem bounded {ι : Type} (n : ℕ) (hι : #ι ≤ ℵ_ n) (g : ι → X) (hg : ∀ i, g i < c n) :
    ∃ b < c n, ∀ i, g i < b := by
  have h1 : ⨆ i, toOrd (ofLex (g i)).1 + 1 < ω_ (n + 1) := by
    refine Ordinal.iSup_add_one_lt_of_lt_cof ?_ fun i ↦ lt_c.mp (hg i)
    rw [Cardinal.cof_omega_add_one]
    exact hι.trans_lt (Cardinal.aleph_lt_aleph.mpr (lt_add_one _))
  refine ⟨toLex (ofOrd _ (h1.trans (omega_lt n)), icoZero), lt_c.mpr ?_, fun i ↦ ?_⟩
  · change toOrd (ofOrd _ _) < _
    rwa [toOrd_ofOrd]
  · obtain ⟨⟨a, t⟩, h⟩ := toLex.surjective (g i)
    rw [← h]
    refine toLex_lt_toLex.mpr (.inl (toOrd_lt_iff.mp ?_))
    rw [toOrd_ofOrd]
    have h2 : toOrd a + 1 ≤ ⨆ i, toOrd (ofLex (g i)).1 + 1 := by
      have h3 := le_ciSup
        (Ordinal.bddAbove_of_small (s := range fun i ↦ toOrd (ofLex (g i)).1 + 1)) i
      rw [← h] at h3
      exact h3
    exact (lt_add_one _).trans_le h2

/-- The points with rational second coordinate. -/
private def pt (a : A) (r : ℚ) : X :=
  toLex (a, if h : (r : ℝ) ∈ Ico (0 : ℝ) 1 then ⟨r, h⟩ else icoZero)

private theorem exists_pt {l x : X} (h : l < x) : ∃ r, l < pt (ofLex l).1 r ∧
    pt (ofLex l).1 r < x := by
  obtain ⟨⟨a, s⟩, rfl⟩ := toLex.surjective l
  obtain ⟨⟨b, t⟩, rfl⟩ := toLex.surjective x
  have key : ∀ u : ℝ, s.val < u → u ≤ 1 → ∃ r : ℚ, ∃ hr : (r : ℝ) ∈ Ico (0 : ℝ) 1,
      s < ⟨r, hr⟩ ∧ (r : ℝ) < u := by
    intro u hsu hu
    obtain ⟨r, h1, h2⟩ := exists_rat_btwn hsu
    exact ⟨r, ⟨s.property.1.trans h1.le, h2.trans_le hu⟩, h1, h2⟩
  rcases toLex_lt_toLex.mp h with h | ⟨h, h'⟩
  · obtain ⟨r, hr, h1, -⟩ := key 1 s.property.2 le_rfl
    refine ⟨r, toLex_lt_toLex.mpr (.inr ⟨rfl, ?_⟩), toLex_lt_toLex.mpr (.inl h)⟩
    change s < if h : _ then _ else _
    rwa [dite_eq_left hr]
  · obtain ⟨r, hr, h1, h2⟩ := key t h' t.property.2.le
    refine ⟨r, toLex_lt_toLex.mpr (.inr ⟨rfl, ?_⟩), toLex_lt_toLex.mpr (.inr ⟨h, ?_⟩)⟩
    · change s < if h : _ then _ else _
      rwa [dite_eq_left hr]
    · change (if h : _ then _ else _) < t
      rw [dite_eq_left hr]
      exact h2

/-- A point below `ω_(n + 1)` is the limit of at most `ℵ_n` smaller points. -/
private theorem exists_dense {x : X} {n : ℕ} (hx : x < c n) (hbot : x ≠ ⊥) :
    ∃ D : Set X, #D ≤ ℵ_ n ∧ D ⊆ Iio x ∧ x ∈ closure D := by
  let o : Ordinal.{0} := toOrd (ofLex x).1 + 1
  have ho : o < ω_ (n + 1) :=
    (Cardinal.isSuccLimit_omega (n + 1)).add_one_lt (lt_c.mp hx)
  have hle (i : o.ToType) : (Ordinal.ToType.mk.symm i).val < ω_ ω :=
    ((Ordinal.ToType.mk.symm i).property.trans ho).trans (omega_lt n)
  let e (p : o.ToType × ℚ) : X := pt (ofOrd _ (hle p.1)) p.2
  refine ⟨range e ∩ Iio x, ?_, inter_subset_right, ?_⟩
  · refine (Cardinal.mk_le_mk_of_subset inter_subset_left).trans (Cardinal.mk_range_le.trans ?_)
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_toType]
    refine Cardinal.mul_le_of_le (Cardinal.aleph0_le_aleph _) ?_
      (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_aleph _))
    rw [← Order.lt_succ_iff, Cardinal.succ_aleph]
    exact Cardinal.lt_omega_iff_card_lt.mp ho
  · refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨⊥, bot_lt_iff_ne_bot.mpr hbot⟩
    obtain ⟨r, h1, h2⟩ := exists_pt hl
    refine ⟨_, hlU ⟨h1, h2.le⟩, ?_, h2⟩
    have h3 : toOrd (ofLex l).1 < o := by
      refine Order.lt_add_one_iff.mpr (not_lt.mp fun h ↦ ?_)
      exact hl.not_ge (toLex_le_toLex.mpr (.inl (toOrd_lt_iff.mp h)))
    refine ⟨(Ordinal.ToType.mk ⟨_, h3⟩, r), ?_⟩
    simp [e, ofOrd, toOrd]

private theorem fixedPointProperty : TopologyByExample.FixedPointProperty X where
  out f hf := by
    by_contra! hn
    have h1 : ∀ x, x < f x := by
      have h2 : IsClopen {x | x < f x} := by
        refine ⟨?_, isOpen_lt continuous_id hf⟩
        convert isClosed_le continuous_id hf using 1
        ext x
        exact ⟨fun h ↦ (show x < f x from h).le, fun h ↦ lt_of_le_of_ne h (hn x).symm⟩
      have h3 := h2.eq_univ ⟨⊥, bot_lt_iff_ne_bot.mpr (hn ⊥)⟩
      exact fun x ↦ h3.symm.subset (mem_univ x)
    obtain ⟨n, hn⟩ : ∃ n, f ⊥ < c n := (exists_lt_omega _).imp fun n h ↦ lt_c.mpr h
    -- the least point that is mapped to `c n`
    have h2 : (f ⁻¹' {c n}).Nonempty := by
      obtain ⟨x, -, hx⟩ := intermediate_value_Icc (bot_le : ⊥ ≤ c n) hf.continuousOn
        ⟨hn.le, (h1 _).le⟩
      exact ⟨x, hx⟩
    have h3 : f (sInf (f ⁻¹' {c n})) = c n :=
      (isClosed_singleton.preimage hf).csInf_mem h2 (OrderBot.bddBelow _)
    set x := sInf (f ⁻¹' {c n})
    have hlt : ∀ y < x, f y < c n := by
      intro y hy
      by_contra! h
      obtain ⟨z, hz, hz'⟩ := intermediate_value_Icc (bot_le : ⊥ ≤ y) hf.continuousOn ⟨hn.le, h⟩
      exact (hz.2.trans_lt hy).not_ge (csInf_le (OrderBot.bddBelow _) hz')
    have hbot : x ≠ ⊥ := fun h ↦ hn.ne (h ▸ h3)
    obtain ⟨D, hD, hDx, hx⟩ := exists_dense (h3 ▸ h1 x) hbot
    obtain ⟨b, hb, h⟩ := bounded n hD (fun d ↦ f d.val) fun d ↦ hlt _ (hDx d.property)
    have h4 : f x ∈ closure (f '' D) := image_closure_subset_closure_image hf ⟨x, hx, rfl⟩
    have h5 : closure (f '' D) ⊆ Iic b := by
      refine closure_minimal ?_ isClosed_Iic
      rintro _ ⟨d, hd, rfl⟩
      exact (h ⟨d, hd⟩).le
    exact (h3 ▸ h5 h4 : c n ≤ b).not_gt hb

/-- The long ray of length `ω_ω` is a linearly ordered space with the fixed-point property which is
not pseudocompact. -/
public theorem op9398 : Curated100Frontier9398 := by
  refine ⟨X, inferInstance, fixedPointProperty, ⟨inferInstance, inferInstance⟩, fun h ↦ ?_⟩
  have h1 := QuotientImplications.countablyCompactSpace_of_normal_pseudocompact (X := X)
  obtain ⟨F, hF⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).elim_finite_subcover
    (U := fun n ↦ Iio (c n)) (fun n ↦ isOpen_Iio) fun x _ ↦
      mem_iUnion.mpr ((exists_lt_omega (ofLex x).1).imp fun n h ↦ lt_c.mpr h)
  obtain ⟨M, hM⟩ := F.bddAbove
  obtain ⟨n, hn, h⟩ := mem_iUnion₂.mp (hF (mem_univ (c M)))
  have h2 := lt_c.mp h
  change toOrd (ofOrd _ (omega_lt M)) < _ at h2
  rw [toOrd_ofOrd, Ordinal.omega_lt_omega] at h2
  have h3 : M + 1 < n + 1 := by exact_mod_cast h2
  have := hM hn
  omega

end TopologyByExample.OpenProblems.Resolved.LongRayOmega
