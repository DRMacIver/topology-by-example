/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Cardinality
public import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The product of an infinite cardinal with itself

Suppose that a definable relation orders a set `A` of a transitive model in such a way that every
nonempty subset of `A` in the model has a least element. Then either `A` injects into the ordinal
`κ`, or `κ` injects into an initial segment of `A` (`hasInjectionIn_of_segments`). The proof
enumerates `A` in the given order.

For Gödel's order of the pairs of ordinals this gives Hessenberg's theorem in the model: `κ × κ`
injects into `κ` for every infinite cardinal `κ`. Consequently the union and the product of two sets
of size at most `κ` have size at most `κ`. The same is true with an arbitrary infinite set in place
of `κ`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For ordinals `α, β`, `α ∪ β` is their maximum (an ordinal equal to `α` or `β`). -/
theorem ord_union_eq_left_or_right {α β : ZFSet.{u}}
    (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    (α ∪ β = α ∧ β ⊆ α) ∨ (α ∪ β = β ∧ α ⊆ β) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hα hβ with hlt | rfl | hgt
  · right
    have hsub : α ⊆ β := hβ.isTransitive _ hlt
    refine ⟨?_, hsub⟩
    ext z; rw [ZFSet.mem_union]; exact ⟨fun h => h.elim (fun hz => hsub hz) id, Or.inr⟩
  · left
    exact ⟨by ext z; rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩, fun _ h => h⟩
  · left
    have hsub : β ⊆ α := hα.isTransitive _ hgt
    refine ⟨?_, hsub⟩
    ext z; rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id (fun hz => hsub hz), Or.inl⟩

theorem isOrdinal_union {α β : ZFSet.{u}}
    (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) : ZFSet.IsOrdinal (α ∪ β) := by
  rcases ord_union_eq_left_or_right hα hβ with ⟨heq, _⟩ | ⟨heq, _⟩
  · rw [heq]; exact hα
  · rw [heq]; exact hβ

/-- The next value of the enumeration of `A` in the order `R`, after the values of `r`. -/
private noncomputable def nextValue (R : ZFSet.{u} → ZFSet.{u} → Prop) (A r : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun p ↦ p ∉ ran r ∧ ∀ q ∈ A, q ∉ ran r → q = p ∨ R p q) A)

/-- Let `R` be a definable relation such that each nonempty subset of `A` in the model has an
`R`-least element. If an ordinal `κ` does not inject into any initial segment of `A`, then `A`
injects into `κ`. -/
theorem hasInjectionIn_of_segments {A κ : ZFSet.{u}} (hA : A ∈ M) (hκ : κ ∈ M)
    (ho : ZFSet.IsOrdinal κ) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (ha : ∀ p q, R p q → ¬ R q p)
    (hmin : ∀ S ∈ M, S ⊆ A → S.Nonempty → ∃ p ∈ S, ∀ q ∈ S, q = p ∨ R p q)
    (hseg : ∀ a ∈ A, ¬ HasInjectionIn M κ (ZFSet.sep (R · a) A)) : HasInjectionIn M A κ := by
  let G (_ r : ZFSet.{u}) := nextValue R A r
  have hGd : Definable3 M fun x r y ↦ y = G x r := by
    simp only [G, nextValue]; zfdef [hR]
  have hGm : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M := fun _ _ r hr ↦ sUnion_mem
    (sep_mem_of_definable (have := ran_mem hr; by zfdef [hR]) hA)
  -- the value at a set which does not exhaust `A`
  have hG (r : ZFSet.{u}) (hr : r ∈ M) (h : ∃ a ∈ A, a ∉ ran r) :
      nextValue R A r ∈ A ∧ nextValue R A r ∉ ran r ∧
        ∀ q ∈ A, q ∉ ran r → q = nextValue R A r ∨ R (nextValue R A r) q := by
    have hS : ZFSet.sep (fun p ↦ p ∉ ran r) A ∈ M :=
      sep_mem_of_definable (have := ran_mem hr; by zfdef) hA
    obtain ⟨p, hp, hl⟩ := hmin _ hS ZFSet.sep_subset (h.imp fun a h ↦ ZFSet.mem_sep.mpr h)
    obtain ⟨hpA, hpr⟩ := ZFSet.mem_sep.mp hp
    have hl' : ∀ q ∈ A, q ∉ ran r → q = p ∨ R p q := fun q hq h ↦ hl q (ZFSet.mem_sep.mpr ⟨hq, h⟩)
    have he : nextValue R A r = p := by
      rw [nextValue, show ZFSet.sep _ A = {p} from ZFSet.ext fun q ↦ ?_, ZFSet.sUnion_singleton]
      rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      refine ⟨fun ⟨hq, hqr, h⟩ ↦ ?_, fun e ↦ e ▸ ⟨hpA, hpr, hl'⟩⟩
      exact (hl' q hq hqr).resolve_right fun hpq ↦
        (h p hpA hpr).elim (fun e ↦ ha p q hpq (e ▸ hpq)) (ha p q hpq)
    exact he ▸ ⟨hpA, hpr, hl'⟩
  have hgm {ξ : ZFSet.{u}} (hξ : ξ ∈ M) : wfRecGraph G ξ ∈ M := wfRecGraph_mem hGm hGd hξ
  have hr {ξ y : ZFSet.{u}} : y ∈ ran (wfRecGraph G ξ) ↔ ∃ η ∈ ξ, y = wfRec G η := by
    simp only [mem_ran, mem_wfRecGraph]
    exact ⟨fun ⟨x, η, hη, e⟩ ↦ ⟨η, hη, (ZFSet.pair_inj.mp e).2⟩,
      fun ⟨η, hη, e⟩ ↦ ⟨η, η, hη, e ▸ rfl⟩⟩
  -- a set of values which exhausts `A` gives the injection
  have hend {ξ : ZFSet.{u}} (hξ : ξ ∈ M) (h : ∀ a ∈ A, a ∈ ran (wfRecGraph G ξ)) :
      HasInjectionIn M A ξ := by
    have hf := isFunction_wfRecGraph G ξ
    have hd : dom (wfRecGraph G ξ) = ξ := ZFSet.ext fun x ↦ by
      simp only [mem_dom, mem_wfRecGraph]
      exact ⟨fun ⟨_, _, h, e⟩ ↦ (ZFSet.pair_inj.mp e).1 ▸ h, fun h ↦ ⟨_, x, h, rfl⟩⟩
    refine hasInjectionIn_trans hA (ran_mem (hgm hξ)) hξ (hasInjectionIn_of_subset hA h) ?_
    exact hasInjectionIn_ran_of_func hξ (hgm hξ) (hd ▸ hf.isFunc_dom_ran)
  by_contra hno
  have hv {ξ : ZFSet.{u}} (hξ : ξ ∈ κ) : wfRec G ξ ∈ A ∧ wfRec G ξ ∉ ran (wfRecGraph G ξ) ∧
      ∀ q ∈ A, q ∉ ran (wfRecGraph G ξ) → q = wfRec G ξ ∨ R (wfRec G ξ) q := by
    have hξM := trans hκ hξ
    rw [wfRec_eq G ξ]
    refine hG _ (hgm hξM) ?_
    by_contra! h
    exact hno (hasInjectionIn_trans hA hξM hκ (hend hξM h)
      (hasInjectionIn_of_subset hξM (ho.isTransitive _ hξ)))
  obtain ⟨a, haA, h⟩ : ∃ a ∈ A, a ∉ ran (wfRecGraph G κ) := by
    by_contra! h
    exact hno (hend hκ h)
  refine hseg a haA (hasInjectionIn_of_selector (P := fun ξ y ↦ y = wfRec G ξ) hκ
    (sep_mem_of_definable (have := trans hA haA; by zfdef [hR]) hA) (wfRec_definable hGm hGd) ?_ ?_)
  · intro ξ hξ
    have hn : a ∉ ran (wfRecGraph G ξ) := fun h' ↦ h (hr.mpr
      ((hr.mp h').imp fun η h ↦ ⟨ho.isTransitive _ hξ h.1, h.2⟩))
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(hv hξ).1, ((hv hξ).2.2 a haA hn).resolve_left
      fun e ↦ h (hr.mpr ⟨ξ, hξ, e⟩)⟩, rfl⟩
  · rintro ξ hξ η hη _ - rfl e
    obtain h | h | h := (ho.mem hξ).mem_trichotomous (ho.mem hη)
    · exact ((hv hη).2.1 (hr.mpr ⟨ξ, h, e.symm⟩)).elim
    · exact h
    · exact ((hv hξ).2.1 (hr.mpr ⟨η, h, e⟩)).elim

/-- Gödel's order on pairs of ordinals: by the maximum, then by the first coordinate, then by the
second. -/
private def GodelLt (p q : ZFSet.{u}) : Prop :=
  ∃ α ∈ dom {p}, ∃ β ∈ ran {p}, ∃ γ ∈ dom {q}, ∃ δ ∈ ran {q},
    p = ZFSet.pair α β ∧ q = ZFSet.pair γ δ ∧
      (α ∪ β ∈ γ ∪ δ ∨ α ∪ β = γ ∪ δ ∧ (α ∈ γ ∨ α = γ ∧ β ∈ δ))

private theorem godelLt_iff {α β γ δ : ZFSet.{u}} :
    GodelLt (ZFSet.pair α β) (ZFSet.pair γ δ) ↔
      α ∪ β ∈ γ ∪ δ ∨ α ∪ β = γ ∪ δ ∧ (α ∈ γ ∨ α = γ ∧ β ∈ δ) := by
  simp [GodelLt, mem_dom, mem_ran, ZFSet.pair_inj]

/-- **Hessenberg's theorem**: `κ × κ` injects into an infinite cardinal `κ`. -/
theorem hasInjectionIn_card_prod_self {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hκInf : ZFSet.omega ⊆ κ) :
    HasInjectionIn M (ZFSet.prod κ κ) κ := by
  induction κ using ZFSet.inductionOn with | _ κ ih
  have hu {α β δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (hα : α ∈ δ) (hβ : β ∈ δ) : α ∪ β ∈ δ :=
    union_mem_of_isOrdinal hδ hα hβ
  have ho := hκCard.1
  obtain rfl | hω := (isOrdinal_omega.subset_iff_eq_or_mem ho).mp hκInf
  · exact hasInjectionIn_omega_prod_omega
  have hκκ := prod_mem hκM hκM
  refine hasInjectionIn_of_segments (R := GodelLt) hκκ hκM ho
    (by unfold GodelLt; zfdef) ?_ ?_ ?_
  · rintro p q ⟨α, -, β, -, γ, -, δ, -, rfl, rfl, h⟩ h'
    have := godelLt_iff.mp h'
    grind [ZFSet.mem_asymm, ZFSet.mem_irrefl]
  · intro S hS hSκ hne
    have hS {α β : ZFSet.{u}} (h : ZFSet.pair α β ∈ S) : ZFSet.IsOrdinal α ∧ ZFSet.IsOrdinal β :=
      (ZFSet.pair_mem_prod.mp (hSκ h)).imp ho.mem ho.mem
    let key (z : ZFSet.{u} × ZFSet.{u}) : Ordinal.{u} ×ₗ Ordinal.{u} ×ₗ Ordinal.{u} :=
      toLex ((z.1 ∪ z.2).rank, toLex (z.1.rank, z.2.rank))
    obtain ⟨⟨α, β⟩, hp, hl⟩ := (InvImage.wf key wellFounded_lt).has_min
      {z | ZFSet.pair z.1 z.2 ∈ S} (by
        obtain ⟨p, hp⟩ := hne
        obtain ⟨α, -, β, -, rfl⟩ := ZFSet.mem_prod.mp (hSκ hp)
        exact ⟨(α, β), hp⟩)
    refine ⟨_, hp, fun q hq ↦ ?_⟩
    obtain ⟨γ, -, δ, -, rfl⟩ := ZFSet.mem_prod.mp (hSκ hq)
    have h := hl (γ, δ) hq
    obtain ⟨hα, hβ⟩ := hS hp
    obtain ⟨hγ, hδ⟩ := hS hq
    simp only [InvImage, key, not_lt, Prod.Lex.toLex_le_toLex,
      (isOrdinal_union hα hβ).rank_lt_iff_mem (isOrdinal_union hγ hδ),
      (isOrdinal_union hα hβ).rank_inj (isOrdinal_union hγ hδ), hα.rank_lt_iff_mem hγ,
      hα.rank_inj hγ, hβ.rank_le_iff_subset hδ, hβ.subset_iff_eq_or_mem hδ] at h
    rw [godelLt_iff, ZFSet.pair_inj]
    grind
  · intro a ha hi
    obtain ⟨γ, hγ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp ha
    have hm := hu ho hγ hδ
    -- the segment is contained in the square of a smaller infinite ordinal
    have hn := hu ho ((isLimitOrdinal_of_isCardinalIn hκM hκCard hκInf).2.2 _ hm) hω
    have hs {α : ZFSet.{u}} (hα : α ∈ κ) (h : α.rank ≤ (γ ∪ δ).rank) :
        α ∈ insert (γ ∪ δ) (γ ∪ δ) ∪ ZFSet.omega := by
      rw [ZFSet.mem_union, ZFSet.mem_insert_iff]
      exact .inl (((ho.mem hα).rank_le_iff_subset (ho.mem hm)).mp h |>
        ((ho.mem hα).subset_iff_eq_or_mem (ho.mem hm)).mp)
    set n := insert (γ ∪ δ) (γ ∪ δ) ∪ ZFSet.omega
    have hnM := trans hκM hn
    obtain ⟨μ, hμ, hμM, hc, hωμ, hnμ⟩ := exists_infinite_cardinal_mem hκM ho hn
      fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)
    have hsub : ZFSet.sep (GodelLt · (ZFSet.pair γ δ)) (ZFSet.prod κ κ) ⊆ ZFSet.prod n n := by
      intro z hz
      obtain ⟨hz, h⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨α, hα, β, hβ, rfl⟩ := ZFSet.mem_prod.mp hz
      have hr : (α ∪ β).rank ≤ (γ ∪ δ).rank := (godelLt_iff.mp h).elim
        (fun h ↦ (ZFSet.rank_lt_of_mem h).le) fun h ↦ h.1 ▸ le_rfl
      rw [ZFSet.rank_union, max_le_iff] at hr
      exact ZFSet.pair_mem_prod.mpr ⟨hs hα hr.1, hs hβ hr.2⟩
    obtain ⟨f, hf, hi⟩ := hi
    exact hκCard.2 μ hμ (hasInjectionIn_trans hκM (prod_mem hnM hnM) hμM
      ⟨f, hf, isInjection_of_subset hi hsub⟩
      (hasInjectionIn_trans (prod_mem hnM hnM) (prod_mem hμM hμM) hμM
        (hasInjectionIn_prod_map hnM hnM hμM hμM hnμ hnμ) (ih μ hμ hμM hc hωμ)))

/-- Two sets injecting into the same infinite cardinal have product of size
at most that cardinal, with all witnesses internal to the model. -/
theorem hasInjectionIn_prod_of_bounds {κ A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hA : A ∈ M) (hB : B ∈ M)
    (ha : HasInjectionIn M A κ) (hb : HasInjectionIn M B κ) :
    HasInjectionIn M (ZFSet.prod A B) κ :=
  hasInjectionIn_trans (TransitiveModel.prod_mem hA hB) (TransitiveModel.prod_mem hκM hκM) hκM
    (hasInjectionIn_prod_map hA hB hκM hκM ha hb) (hasInjectionIn_card_prod_self hκM hκ hωκ)

/-- Binary union of two sets of size `≤ κ` has size `≤ κ` (for an infinite cardinal `κ ∈ M`). -/
theorem hasInjectionIn_union_of_card
    {κ a b : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (ha : a ∈ M) (hb : b ∈ M)
    (haκ : HasInjectionIn M a κ) (hbκ : HasInjectionIn M b κ) :
    HasInjectionIn M (a ∪ b) κ := by
  obtain ⟨f, hf, hfn, hfi⟩ := haκ
  obtain ⟨g, hg, hgn, hgi⟩ := hbκ
  have h0 : zfNat.{u} 0 ∈ κ := hWκ (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ κ := hWκ (zfNat_mem_omega 1)
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ by simpa using zfNat_injective h
  have hκκ := prod_mem hκM hκM
  refine hasInjectionIn_trans (union_mem ha hb) hκκ hκM
    (hasInjectionIn_of_selector (P := fun x z ↦ ∃ i ∈ κ, (ZFSet.pair x i ∈ f ∧
      z = ZFSet.pair (zfNat 0) i) ∨ (ZFSet.pair x i ∈ g ∧ z = ZFSet.pair (zfNat 1) i))
      (union_mem ha hb) hκκ (by zfdef) ?_ ?_) (hasInjectionIn_card_prod_self hκM hκCard hWκ)
  · intro x hx
    obtain hx | hx := ZFSet.mem_union.mp hx
    · obtain ⟨i, h, -⟩ := hfn.2 x hx
      have hi := (ZFSet.pair_mem_prod.mp (hfn.1 h)).2
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨h0, hi⟩, i, hi, .inl ⟨h, rfl⟩⟩
    · obtain ⟨i, h, -⟩ := hgn.2 x hx
      have hi := (ZFSet.pair_mem_prod.mp (hgn.1 h)).2
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨h1, hi⟩, i, hi, .inr ⟨h, rfl⟩⟩
  · rintro x - y - z - ⟨i, hi, ⟨h, rfl⟩ | ⟨h, rfl⟩⟩ ⟨j, -, ⟨k, he⟩ | ⟨k, he⟩⟩ <;>
      obtain ⟨e, rfl⟩ := ZFSet.pair_inj.mp he
    · exact hfi x (ZFSet.pair_mem_prod.mp (hfn.1 h)).1 y (ZFSet.pair_mem_prod.mp (hfn.1 k)).1 i
        hi h k
    · exact (h01 e).elim
    · exact (h01 e.symm).elim
    · exact hgi x (ZFSet.pair_mem_prod.mp (hgn.1 h)).1 y (ZFSet.pair_mem_prod.mp (hgn.1 k)).1 i
        hi h k

/-- If `X` and `Y` inject into an infinite set, then so does their product. -/
theorem hasInjectionIn_prod_of_infinite {A X Y : ZFSet.{u}} (hA : A ∈ M)
    (hω : HasInjectionIn M ZFSet.omega A)
    (hX : X ∈ M) (hY : Y ∈ M) (hXA : HasInjectionIn M X A) (hYA : HasInjectionIn M Y A) :
    HasInjectionIn M (ZFSet.prod X Y) A := by
  have hc := cardIn_mem hA
  have hi := hasInjectionIn_cardIn hA
  exact hasInjectionIn_trans (prod_mem hX hY) hc hA
    (hasInjectionIn_prod_of_bounds hc (isCardinalIn_cardIn hA) (omega_subset_cardIn hA hω) hX hY
      (hasInjectionIn_trans hX hA hc hXA hi) (hasInjectionIn_trans hY hA hc hYA hi))
    (hasInjectionIn_cardIn_rev hA)

/-- If two sets inject into an infinite set `A`, then so does their union. -/
theorem hasInjectionIn_union_of_infinite {A X Y : ZFSet.{u}} (hA : A ∈ M)
    (hω : HasInjectionIn M ZFSet.omega A) (hX : X ∈ M) (hY : Y ∈ M) (hXA : HasInjectionIn M X A)
    (hYA : HasInjectionIn M Y A) : HasInjectionIn M (X ∪ Y) A := by
  have hκ := cardIn_mem hA
  have h := hasInjectionIn_cardIn hA
  exact hasInjectionIn_trans (union_mem hX hY) hκ hA (hasInjectionIn_union_of_card hκ
    (isCardinalIn_cardIn hA) (omega_subset_cardIn hA hω) hX hY (hasInjectionIn_trans hX hA hκ hXA h)
    (hasInjectionIn_trans hY hA hκ hYA h)) (hasInjectionIn_cardIn_rev hA)

/-- One more element does not increase the size of an infinite set. -/
theorem hasInjectionIn_insert_of_infinite {A X y : ZFSet.{u}} (hA : A ∈ M)
    (hω : HasInjectionIn M ZFSet.omega A) (hX : X ∈ M) (hy : y ∈ M) (hXA : HasInjectionIn M X A) :
    HasInjectionIn M (insert y X) A := by
  obtain ⟨f, -, hf⟩ := id hω
  rw [ZFSet.insert_eq]
  exact hasInjectionIn_union_of_infinite hA hω (singleton_mem hy) hX
    (hasInjectionIn_singleton hy hA (apply_mem_codomain hf.1 ZFSet.omega_zero)) hXA

/-- An infinite cardinal `κ ∈ M` absorbs a single extra element: `insert y κ ↪ κ` inside `M`. -/
theorem hasInjectionIn_insert_card {κ y : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hy : y ∈ M) : HasInjectionIn M (insert y κ) κ :=
  hasInjectionIn_insert_of_infinite hκM (hasInjectionIn_of_subset omega_mem hWκ) hκM hy
    (hasInjectionIn_refl hκM)

/-- An infinite ordinal times `ω` injects into the ordinal. -/
theorem hasInjectionIn_infinite_ord_prod_omega {α : ZFSet.{u}} (hαM : α ∈ M)
    (_ : ZFSet.IsOrdinal α) (hinf : ZFSet.omega ⊆ α) :
    HasInjectionIn M (ZFSet.prod α ZFSet.omega) α :=
  have h := hasInjectionIn_of_subset omega_mem hinf
  hasInjectionIn_prod_of_infinite hαM h hαM omega_mem (hasInjectionIn_refl hαM) h

end TopologyByExample.Forcing
