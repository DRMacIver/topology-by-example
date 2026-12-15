/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Order.FixedPoints
public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A meagre space with the fixed-point property that is not a d-space

The space `TopologyByExample.FiberApex`.

Take `ℚ × ℕ∞`, where a neighbourhood of `(x, a)` contains all `(y, b)` with `y` near `x` and
`b ≥ a`, and adjoin an apex whose neighbourhoods contain all but finitely many fibres
`{y} × ℕ∞`. The fibres and the apex are closed nowhere dense sets, so the space is meagre and
not a Baire space. In a fibre the specialisation order is the order of `ℕ∞`: the finite levels
of a fibre form a directed set whose only upper bound is the top of the fibre, which is not in
their closure, so the space is not a d-space. Every neighbourhood of the apex meets every
nonempty open set, so the space is connected. A continuous self-map not fixing the apex sends
it into some fibre; points cannot be sent to other fibres (separate the two fibres by disjoint
strips), so the preimage of the fibre is clopen and the map sends everything into that fibre.
There it is monotone for the order of the complete lattice `ℕ∞`, and the Knaster–Tarski
theorem gives a fixed point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- `ℚ × ℕ∞` with an apex. -/
def FiberApex : Type := Option (ℚ × ℕ∞)

namespace FiberApex

/-- The points of the fibres. -/
def e : ℚ × ℕ∞ → FiberApex := Option.some

/-- The apex. -/
def p : FiberApex := Option.none

theorem e_injective : Function.Injective e := Option.some_injective _

theorem e_ne_p (z : ℚ × ℕ∞) : e z ≠ p := Option.some_ne_none z

theorem eq_p_or_exists (w : FiberApex) : w = p ∨ ∃ x a, w = e (x, a) := by
  cases w with
  | none => exact .inl rfl
  | some z => exact .inr ⟨z.1, z.2, rfl⟩

instance : TopologicalSpace FiberApex where
  IsOpen O := (p ∈ O → ∃ F : Finset ℚ, ∀ x ∉ F, ∀ a, e (x, a) ∈ O) ∧
    ∀ x a, e (x, a) ∈ O → ∃ ε > (0 : ℚ), ∀ y, |y - x| < ε → ∀ b, a ≤ b → e (y, b) ∈ O
  isOpen_univ := ⟨fun _ ↦ ⟨∅, fun _ _ _ ↦ mem_univ _⟩,
    fun _ _ _ ↦ ⟨1, one_pos, fun _ _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter O W hO hW := by
    refine ⟨fun hp ↦ ?_, fun x a hx ↦ ?_⟩
    · obtain ⟨F, hF⟩ := hO.1 hp.1
      obtain ⟨G, hG⟩ := hW.1 hp.2
      exact ⟨F ∪ G, fun x hx a ↦ ⟨hF x (fun h ↦ hx (Finset.mem_union_left _ h)) a,
        hG x (fun h ↦ hx (Finset.mem_union_right _ h)) a⟩⟩
    · obtain ⟨ε, hε, hO'⟩ := hO.2 x a hx.1
      obtain ⟨δ, hδ, hW'⟩ := hW.2 x a hx.2
      exact ⟨min ε δ, lt_min hε hδ, fun y hy b hab ↦
        ⟨hO' y (hy.trans_le (min_le_left _ _)) b hab,
          hW' y (hy.trans_le (min_le_right _ _)) b hab⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨O, hO, hp⟩ ↦ ?_, fun x a ⟨O, hO, hx⟩ ↦ ?_⟩
    · obtain ⟨F, hF⟩ := (hS O hO).1 hp
      exact ⟨F, fun x hx a ↦ ⟨O, hO, hF x hx a⟩⟩
    · obtain ⟨ε, hε, hO'⟩ := (hS O hO).2 x a hx
      exact ⟨ε, hε, fun y hy b hab ↦ ⟨O, hO, hO' y hy b hab⟩⟩

/-- A strip around `x` above level `a`. -/
def strip (x δ : ℚ) (a : ℕ∞) : Set FiberApex := {w | ∃ y b, w = e (y, b) ∧ |y - x| < δ ∧ a ≤ b}

theorem isOpen_strip (x δ : ℚ) (a : ℕ∞) : IsOpen (strip x δ a) := by
  refine ⟨fun ⟨y, b, h, _⟩ ↦ (e_ne_p _ h.symm).elim, fun y b ⟨y', b', h, hy, hb⟩ ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (e_injective h)
  refine ⟨δ - |y - x|, by linarith, fun z hz c hc ↦ ⟨z, c, rfl, ?_, hb.trans hc⟩⟩
  calc |z - x| = |(z - y) + (y - x)| := by ring_nf
    _ ≤ |z - y| + |y - x| := abs_add_le _ _
    _ < δ := by linarith

theorem mem_strip {x δ : ℚ} {a : ℕ∞} {y : ℚ} {b : ℕ∞} :
    e (y, b) ∈ strip x δ a ↔ |y - x| < δ ∧ a ≤ b := by
  constructor
  · rintro ⟨y', b', h, hy, hb⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (e_injective h)
    exact ⟨hy, hb⟩
  · exact fun h ↦ ⟨y, b, rfl, h⟩

theorem p_notMem_strip (x δ : ℚ) (a : ℕ∞) : p ∉ strip x δ a :=
  fun ⟨_, _, h, _⟩ ↦ e_ne_p _ h.symm

/-- Every open set containing a fibre point contains top points of fibres outside any finite
set. -/
theorem exists_top_mem {O : Set FiberApex} (hO : IsOpen O) {x : ℚ} {a : ℕ∞}
    (hx : e (x, a) ∈ O) (F : Finset ℚ) : ∃ y ∉ F, e (y, ⊤) ∈ O := by
  obtain ⟨ε, hε, hO'⟩ := hO.2 x a hx
  let g : ℕ → ℚ := fun k ↦ x + ε / (k + 2)
  have hg : Function.Injective g := by
    intro k l h
    have h' : ε / ((k : ℚ) + 2) = ε / ((l : ℚ) + 2) := by simpa [g] using h
    rw [div_eq_div_iff (by positivity) (by positivity)] at h'
    have : (k : ℚ) = l := by nlinarith
    exact_mod_cast this
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ :=
    ((infinite_range_of_injective hg).sdiff F.finite_toSet).nonempty
  refine ⟨g k, hk, hO' _ ?_ ⊤ le_top⟩
  have hpos : 0 < ε / ((k : ℚ) + 2) := by positivity
  have hlt : ε / ((k : ℚ) + 2) < ε := div_lt_self hε (by linarith [k.cast_nonneg (α := ℚ)])
  simp only [g, add_sub_cancel_left, abs_of_pos hpos]
  exact hlt

theorem preconnectedSpace : PreconnectedSpace FiberApex := by
  have key : ∀ C : Set FiberApex, IsClopen C → p ∈ C → C = univ := by
    intro C hC hpC
    obtain ⟨F, hF⟩ := hC.isOpen.1 hpC
    rw [eq_univ_iff_forall]
    intro w
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · exact hpC
    · by_contra hw
      obtain ⟨y, hy, hyC⟩ := exists_top_mem hC.compl.isOpen (show e (x, a) ∈ Cᶜ from hw) F
      exact hyC (hF y hy ⊤)
  rw [preconnectedSpace_iff_clopen]
  intro C hC
  by_cases hpC : p ∈ C
  · exact Or.inr (key C hC hpC)
  · left
    simpa using key Cᶜ hC.compl hpC

/-- The fibre over `q`. -/
def fiber (q : ℚ) : Set FiberApex := range fun a ↦ e (q, a)

theorem isClosed_fiber (q : ℚ) : IsClosed (fiber q) := by
  refine ⟨fun _ ↦ ⟨{q}, fun x hx a ⟨b, hb⟩ ↦ ?_⟩, fun x a hx ↦ ?_⟩
  · exact hx (Finset.mem_singleton.2 (Prod.ext_iff.1 (e_injective hb)).1.symm)
  · have hxq : x ≠ q := fun h ↦ hx ⟨a, by rw [h]⟩
    refine ⟨|x - q|, abs_pos.2 (sub_ne_zero.2 hxq), fun y hy b _ ⟨c, hc⟩ ↦ ?_⟩
    have := (Prod.ext_iff.1 (e_injective hc)).1
    simp only at this
    subst this
    rw [abs_sub_comm] at hy
    exact lt_irrefl _ hy

theorem isClosed_p : IsClosed ({p} : Set FiberApex) :=
  ⟨fun h ↦ (h rfl).elim, fun _ _ _ ↦ ⟨1, one_pos, fun _ _ _ _ h ↦ e_ne_p _ h⟩⟩

theorem isMeagre_univ : IsMeagre (univ : Set FiberApex) := by
  have hcover : (univ : Set FiberApex) ⊆ {p} ∪ ⋃ q, fiber q := by
    intro w _
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_iUnion.2 ⟨x, a, rfl⟩)
  refine IsMeagre.mono hcover (IsMeagre.union ?_ (isMeagre_iUnion fun q ↦ ?_))
  · refine IsNowhereDense.isMeagre (isClosed_p.isNowhereDense_iff.2 ?_)
    rw [interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
    intro O hO ⟨w, hw⟩
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · obtain ⟨F, hF⟩ := hO.1 hw
      obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset F
      exact ⟨e (x, 0), hF x hx 0, e_ne_p _⟩
    · exact ⟨e (x, a), hw, e_ne_p _⟩
  · refine IsNowhereDense.isMeagre ((isClosed_fiber q).isNowhereDense_iff.2 ?_)
    rw [interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
    intro O hO ⟨w, hw⟩
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · exact ⟨p, hw, fun ⟨a, ha⟩ ↦ e_ne_p _ ha⟩
    · obtain ⟨y, hy, hyO⟩ := exists_top_mem hO hw {q}
      refine ⟨e (y, ⊤), hyO, fun ⟨b, hb⟩ ↦ hy ?_⟩
      exact Finset.mem_singleton.2 (Prod.ext_iff.1 (e_injective hb)).1.symm

theorem not_baireSpace : ¬ BaireSpace FiberApex := fun _ ↦
  not_isMeagre_of_isOpen isOpen_univ ⟨p, mem_univ _⟩ isMeagre_univ

theorem specLE_e {x y : ℚ} {a b : ℕ∞} (h : SpecLE (e (x, a)) (e (y, b))) : x = y ∧ a ≤ b := by
  rw [specLE_iff_forall_isOpen] at h
  by_cases hxy : x = y
  · refine ⟨hxy, ?_⟩
    have := h _ (isOpen_strip x 1 a) (mem_strip.2 ⟨by simp, le_rfl⟩)
    exact (mem_strip.1 this).2
  · exfalso
    have := h _ (isOpen_strip x |y - x| a)
      (mem_strip.2 ⟨by simpa using sub_ne_zero.2 (Ne.symm hxy), le_rfl⟩)
    exact lt_irrefl _ (mem_strip.1 this).1

theorem specLE_e_of_le {x : ℚ} {a b : ℕ∞} (h : a ≤ b) : SpecLE (e (x, a)) (e (x, b)) := by
  rw [specLE_iff_forall_isOpen]
  intro O hO hx
  obtain ⟨ε, hε, hO'⟩ := hO.2 x a hx
  exact hO' x (by simpa using hε) b h

theorem not_dSpace : ¬ DSpace FiberApex := by
  intro h
  let D : Set FiberApex := range fun n : ℕ ↦ e (0, (n : ℕ∞))
  obtain ⟨s, ⟨hub, -⟩, hs⟩ := h.exists_lub_and_mem_closure D ⟨_, ⟨0, rfl⟩⟩ (by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    refine ⟨e (0, ((max m n : ℕ) : ℕ∞)), ⟨max m n, rfl⟩, specLE_e_of_le ?_, specLE_e_of_le ?_⟩
    · exact_mod_cast le_max_left m n
    · exact_mod_cast le_max_right m n)
  rcases eq_p_or_exists s with rfl | ⟨y, b, rfl⟩
  · have := (specLE_iff_forall_isOpen.1 (hub _ ⟨0, rfl⟩)) _ (isOpen_strip 0 1 0)
      (mem_strip.2 ⟨by simp, le_rfl⟩)
    exact p_notMem_strip _ _ _ this
  · have hb : ∀ n : ℕ, (n : ℕ∞) ≤ b := fun n ↦ (specLE_e (hub _ ⟨n, rfl⟩)).2
    have hy : (0 : ℚ) = y := (specLE_e (hub _ ⟨0, rfl⟩)).1
    subst hy
    have hbtop : b = ⊤ := by
      by_contra hne
      obtain ⟨m, rfl⟩ := ENat.ne_top_iff_exists.1 hne
      have := hb (m + 1)
      norm_cast at this
      omega
    subst hbtop
    obtain ⟨_, hn, ⟨n, rfl⟩⟩ := mem_closure_iff.1 hs _ (isOpen_strip 0 1 ⊤)
      (mem_strip.2 ⟨by simp, le_rfl⟩)
    exact ENat.natCast_ne_top n (top_le_iff.1 (mem_strip.1 hn).2)

theorem fixedPointProperty : FixedPointProperty FiberApex := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases eq_p_or_exists (f p) with hfp | ⟨q, α, hq⟩
  · exact ⟨p, hfp⟩
  have himage : ∀ w, f w = p ∨ f w ∈ fiber q := by
    intro w
    rcases eq_p_or_exists (f w) with h | ⟨y, b, hy⟩
    · exact Or.inl h
    by_cases hyq : y = q
    · exact Or.inr ⟨b, by rw [hy, hyq]⟩
    exfalso
    set δ := |y - q| / 2
    have hδ : 0 < δ := by positivity
    have hpU : p ∈ f ⁻¹' strip q δ 0 := by
      change f p ∈ strip q δ 0
      rw [hq]
      exact mem_strip.2 ⟨by simpa using hδ, zero_le⟩
    obtain ⟨F, hF⟩ := ((isOpen_strip q δ 0).preimage hf).1 hpU
    have hwV : f w ∈ strip y δ 0 := hy ▸ mem_strip.2 ⟨by simpa using hδ, zero_le⟩
    rcases eq_p_or_exists w with rfl | ⟨x, a, rfl⟩
    · rw [hq] at hy
      exact hyq (Prod.ext_iff.1 (e_injective hy)).1.symm
    obtain ⟨z, hz, hzV⟩ := exists_top_mem ((isOpen_strip y δ 0).preimage hf) hwV F
    have hzU := hF z hz ⊤
    obtain ⟨⟨z₁, c₁⟩, hzeq⟩ : ∃ zc, f (e (z, ⊤)) = e zc := by
      rcases eq_p_or_exists (f (e (z, ⊤))) with h | ⟨z₁, c₁, h⟩
      · exact (p_notMem_strip q δ 0 (h ▸ hzU)).elim
      · exact ⟨(z₁, c₁), h⟩
    have h₁ := (mem_strip.1 (show e (z₁, c₁) ∈ strip q δ 0 from hzeq ▸ hzU)).1
    have h₂ := (mem_strip.1 (show e (z₁, c₁) ∈ strip y δ 0 from hzeq ▸ hzV)).1
    have : |y - q| ≤ |z₁ - q| + |z₁ - y| := by
      calc |y - q| = |(z₁ - q) - (z₁ - y)| := by ring_nf
        _ ≤ |z₁ - q| + |z₁ - y| := abs_sub _ _
    have hδdef : δ = |y - q| / 2 := rfl
    linarith
  have hclopen : IsClopen (f ⁻¹' fiber q) := by
    refine ⟨(isClosed_fiber q).preimage hf, ?_⟩
    have : f ⁻¹' fiber q = (f ⁻¹' {p})ᶜ := by
      ext w
      simp only [mem_preimage, mem_singleton_iff, mem_compl_iff]
      rcases himage w with h | h
      · rw [h]
        exact ⟨fun ⟨a, ha⟩ ↦ (e_ne_p _ ha).elim, fun h' ↦ (h' rfl).elim⟩
      · obtain ⟨a, ha⟩ := h
        rw [← ha]
        exact ⟨fun _ ↦ e_ne_p _, fun _ ↦ ⟨a, rfl⟩⟩
    rw [this]
    exact (isClosed_p.preimage hf).isOpen_compl
  have := preconnectedSpace
  have huniv := hclopen.eq_univ ⟨p, α, hq.symm⟩
  have hfib : ∀ a : ℕ∞, f (e (q, a)) ∈ fiber q := by
    intro a
    have : e (q, a) ∈ f ⁻¹' fiber q := by
      rw [huniv]
      exact mem_univ _
    exact this
  choose g hg using hfib
  have hmono : Monotone g := by
    intro a b hab
    have := (specLE_e_of_le (x := q) hab)
    rw [specLE_iff_specializes] at this
    have h' := this.map hf
    rw [← specLE_iff_specializes, ← hg a, ← hg b] at h'
    exact (specLE_e h').2
  let G : ℕ∞ →o ℕ∞ := ⟨g, hmono⟩
  refine ⟨e (q, OrderHom.lfp G), ?_⟩
  rw [← hg]
  congr 2
  exact OrderHom.map_lfp G

end FiberApex

end TopologyByExample
