/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableNormalCwh
public import TopologyByExample.Cardinals.Inequalities

/-!
# The singular step of Tall's induction under GCH

Let `κ` be a singular cardinal of uncountable cofinality `θ`, and suppose `2 ^ μ = μ⁺` for every
infinite cardinal `μ`. In a first-countable normal `T₁` space in which every closed discrete set of
size `< κ` is point-separated, every closed discrete set of size `κ` is point-separated
(`isPointSeparated_of_singular_of_gch`). This is Tall's Lemma 2.9 for spaces of countable
character. The proof follows Tall's outline: a *thin* neighbourhood assignment exists by a
diagonal argument against all assignments on small initial parts (this is where GCH enters), and
repeated use of thin assignments lowers the positions of the points in a well-ordered set of
levels until every point has been separated. Positions are recorded as levels in `θ`, which
replaces Tall's reorderings of `κ`.

The combinatorial core is a greedy choice of distinct representatives
(`exists_injective_mem_of_levels`).

Combining this with `FirstCountableCwh.isPointSeparated_of_diamondStat` gives
`isPointSeparated_of_diamondStat_of_gch`: under Fleissner's diamond for stationary systems and GCH
every first-countable normal `T₁` space is collectionwise Hausdorff.

## References

* F. D. Tall, *Normality versus collectionwise normality*, in: *Handbook of Set-Theoretic
  Topology*, North-Holland, 1984, Chapter 15, Lemmas 2.9, 2.11 and 2.12.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Function Order

universe u

namespace TopologyByExample.FirstCountableCwh

/-- A sum of cardinals bounded by `a` is at most the number of terms times `a`. -/
theorem sum_le_mk_mul {ι : Type u} {f : ι → Cardinal.{u}} {a : Cardinal.{u}} (h : ∀ i, f i ≤ a) :
    sum f ≤ #ι * a :=
  (sum_le_sum _ _ h).trans_eq (sum_const' _ _)

/-- Counting the elements of a sigma type whose first coordinate satisfies a predicate. -/
theorem mk_sigma_subtype_le {ι : Type u} (β : ι → Type u) (P : ι → Prop) {a : Cardinal.{u}}
    (h : ∀ i, P i → #(β i) ≤ a) : #{p : Σ i, β i // P p.1} ≤ #{i // P i} * a := by
  rw [Cardinal.mk_congr (Equiv.subtypeSigmaEquiv β P), Cardinal.mk_sigma]
  exact sum_le_mk_mul fun i ↦ h i.val i.property

/-- **Greedy distinct representatives.** If every index `t` has a level `lev t ≥ ℵ₀` with
`lev t < #(A t)`, fewer than `lev t` indices of smaller level, and at most `ν⁺` indices of each
level `ν`, then the sets `A t` have an injective choice function. -/
theorem exists_injective_mem_of_levels {T Y : Type u} (lev : T → Cardinal.{u}) (A : T → Set Y)
    (h0 : ∀ t, ℵ₀ ≤ lev t) (hA : ∀ t, lev t < #(A t))
    (hlt : ∀ t, #{t' // lev t' < lev t} ≤ lev t)
    (heq : ∀ ν, #{t' // lev t' = ν} ≤ Order.succ ν) :
    ∃ δ : T → Y, Injective δ ∧ ∀ t, δ t ∈ A t := by
  classical
  have hι : ∀ ν : Cardinal.{u}, ∃ ι : T → Ordinal.{u},
      (∀ t, lev t = ν → ι t < (Order.succ ν).ord) ∧
      ∀ t t', lev t = ν → lev t' = ν → ι t = ι t' → t = t' := by
    intro ν
    have hle : #{t' // lev t' = ν} ≤ #(Order.succ ν).ord.ToType := by
      rw [Cardinal.mk_toType, Cardinal.card_ord]; exact heq ν
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
    refine ⟨fun t ↦ if h : lev t = ν then (Ordinal.ToType.mk.symm (e ⟨t, h⟩) : Ordinal) else 0,
      fun t h ↦ ?_, fun t t' h h' hEq ↦ ?_⟩
    · simp only [dite_eq_left h]
      exact (Ordinal.ToType.mk.symm _).property
    · simp only [dite_eq_left h, dite_eq_left h'] at hEq
      have := e.injective (Ordinal.ToType.mk.symm.injective (Subtype.ext hEq))
      exact congrArg Subtype.val this
  choose ι hιlt hιinj using hι
  let key : T → Cardinal.{u} ×ₗ Ordinal.{u} := fun t ↦ toLex (lev t, ι (lev t) t)
  have hkey_inj : Injective key := by
    intro t t' h
    have h1 : lev t = lev t' := congrArg (fun p ↦ (ofLex p).1) h
    have h2 : ι (lev t) t = ι (lev t') t' := congrArg (fun p ↦ (ofLex p).2) h
    rw [← h1] at h2
    exact hιinj (lev t) t t' rfl h1.symm h2
  have hpred : ∀ t, #{t' // key t' < key t} < #(A t) := by
    intro t
    let ν := lev t
    have hsame : #{t' // lev t' = ν ∧ ι ν t' < ι ν t} ≤ ν := by
      have hinj : Injective fun p : {t' // lev t' = ν ∧ ι ν t' < ι ν t} ↦
          Ordinal.ToType.mk (o := ι ν t) ⟨ι ν p.val, p.property.2⟩ := by
        intro p q hpq
        have := congrArg Subtype.val (Ordinal.ToType.mk.injective hpq)
        exact Subtype.ext (hιinj ν p.val q.val p.property.1 q.property.1 this)
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      rw [Cardinal.mk_toType]
      exact Order.lt_succ_iff.1 (Cardinal.lt_ord.1 (hιlt ν t rfl))
    have hsplit : #{t' // key t' < key t} ≤
        #({t' // lev t' < ν} ⊕ {t' // lev t' = ν ∧ ι ν t' < ι ν t}) := by
      refine Cardinal.mk_le_of_injective (f := fun p ↦
        if h : lev p.val < ν then Sum.inl ⟨p.val, h⟩ else Sum.inr ⟨p.val, ?_⟩) ?_
      · have hp := p.property
        simp only [key, Prod.Lex.toLex_lt_toLex] at hp
        rcases hp with hp | ⟨hp1, hp2⟩
        · exact (h hp).elim
        · rw [hp1] at hp2
          exact ⟨hp1, hp2⟩
      · intro p q hpq
        by_cases hp : lev p.val < ν <;> by_cases hq : lev q.val < ν <;>
          simp only [hp, hq, dite_true, dite_false, reduceCtorEq, Sum.inl.injEq,
            Sum.inr.injEq] at hpq
        · exact Subtype.ext (by simpa using hpq)
        · exact Subtype.ext (by simpa using hpq)
    calc #{t' // key t' < key t}
        ≤ #({t' // lev t' < ν} ⊕ {t' // lev t' = ν ∧ ι ν t' < ι ν t}) := hsplit
      _ = #{t' // lev t' < ν} + #{t' // lev t' = ν ∧ ι ν t' < ι ν t} := Cardinal.mk_sum _ _ |>.trans
          (by simp only [Cardinal.lift_id])
      _ ≤ ν + ν := add_le_add (hlt t) hsame
      _ = ν := Cardinal.add_eq_self (h0 t)
      _ < #(A t) := hA t
  have wf : WellFounded fun a b : T ↦ key a < key b := InvImage.wf key wellFounded_lt
  have hne : ∀ t (prev : ∀ t', key t' < key t → Y),
      (A t \ range fun p : {t' // key t' < key t} ↦ prev p.val p.property).Nonempty := by
    intro t prev
    rw [sdiff_nonempty]
    intro hsub
    exact (Cardinal.mk_le_mk_of_subset hsub |>.trans Cardinal.mk_range_le).not_gt (hpred t)
  let F : ∀ t, (∀ t', key t' < key t → Y) → Y := fun t prev ↦ (hne t prev).some
  let δ : T → Y := wf.fix F
  have hδ : ∀ t, δ t = F t fun t' _ ↦ δ t' := wf.fix_eq F
  have hδmem : ∀ t, δ t ∈ A t ∧ ∀ t', key t' < key t → δ t ≠ δ t' := by
    intro t
    rw [hδ t]
    have hs := (hne t fun t' _ ↦ δ t').some_mem
    exact ⟨hs.1, fun t' ht' hEq ↦ hs.2 ⟨⟨t', ht'⟩, hEq.symm⟩⟩
  refine ⟨δ, fun t t' hEq ↦ ?_, fun t ↦ (hδmem t).1⟩
  by_contra hne'
  rcases lt_or_gt_of_ne (hkey_inj.ne hne') with h | h
  · exact (hδmem t').2 t h hEq.symm
  · exact (hδmem t).2 t' h hEq

section Thin

variable {X : Type u} [TopologicalSpace X] {Λ : Type u} [LinearOrder Λ] (N : X → ℕ → Set X)

/-- The union of the neighbourhoods `N z (f z)` of the points `z ∈ S` of level `ℓ z < ξ`. -/
def lowUnion (S : Set X) (ℓ : X → Λ) (f : X → ℕ) (ξ : Λ) : Set X :=
  ⋃ z ∈ S, ⋃ (_ : ℓ z < ξ), N z (f z)

/-- The points of `S` of level at least `ξ` lying in the closure of `lowUnion N S ℓ f ξ`. -/
def excess (S : Set X) (ℓ : X → Λ) (f : X → ℕ) (ξ : Λ) : Set X :=
  {y | y ∈ S ∧ ξ ≤ ℓ y ∧ y ∈ closure (lowUnion N S ℓ f ξ)}

/-- **Thin assignments exist** (Tall, Lemma 2.12). Let `S` be a set all of whose subsets are
closed in a normal space, with levels `ℓ` in a well-order `Λ` such that fewer than `c ζ` points lie
below each level `ζ`, where `2 ^ c ζ = (c ζ)⁺`. Then some assignment `f` of basic neighbourhoods is
thin: for every `ξ`, at most `c ξ` points of level `≥ ξ` lie in the closure of the neighbourhoods
assigned to the points below `ξ`. -/
theorem exists_thin [NormalSpace X] [WellFoundedLT Λ] (c : Λ → Cardinal.{u})
    (hNbase : ∀ x O, IsOpen O → x ∈ O → ∃ n, N x n ⊆ O)
    {S : Set X} (hScl : ∀ t ⊆ S, IsClosed t) {ℓ : X → Λ}
    (hrank : ∀ ζ, #{z | z ∈ S ∧ ℓ z < ζ} ≤ c ζ) (hc0 : ∀ ζ, ℵ₀ ≤ c ζ) (hΛ : ∀ ζ, #Λ ≤ c ζ)
    (hgch : ∀ ζ, 2 ^ c ζ = Order.succ (c ζ)) :
    ∃ f : X → ℕ, ∀ ξ, #(excess N S ℓ f ξ) ≤ c ξ := by
  classical
  let Tk (ξ : Λ) : Type u := {z : X // z ∈ S ∧ ℓ z < ξ}
  let Task : Type u := Σ ξ : Λ, (Tk ξ → ℕ)
  let Wt (t : Task) : Set X := ⋃ z : Tk t.fst, N z.val (t.snd z)
  let Et (t : Task) : Set X := {y | y ∈ S ∧ t.fst ≤ ℓ y ∧ y ∈ closure (Wt t)}
  let Big : Type u := {t : Task // c t.fst < #(Et t)}
  have hTk (ξ : Λ) : #(Tk ξ → ℕ) ≤ Order.succ (c ξ) := by
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_aleph0, Cardinal.lift_uzero]
    calc ℵ₀ ^ #(Tk ξ) ≤ ℵ₀ ^ c ξ := Cardinal.power_le_power_left aleph0_ne_zero (hrank ξ)
      _ = 2 ^ c ξ := Cardinal.power_eq_two_power (hc0 ξ) Cardinal.ofNat_lt_aleph0.le (hc0 ξ)
      _ = Order.succ (c ξ) := hgch ξ
  have hcount (P : Λ → Prop) (a : Cardinal.{u}) (h : ∀ ξ, P ξ → Order.succ (c ξ) ≤ a) :
      #{b : Big // P b.val.fst} ≤ #{ξ // P ξ} * a := by
    refine (Cardinal.mk_le_of_injective (f := fun b : {b : Big // P b.val.fst} ↦
      (⟨b.val.val, b.property⟩ : {t : Task // P t.fst})) fun b₁ b₂ h ↦ ?_).trans
      (mk_sigma_subtype_le _ P fun ξ hξ ↦ (hTk ξ).trans (h ξ hξ))
    have h' := Subtype.ext_iff.1 h
    exact Subtype.ext (Subtype.ext h')
  have hlt (b : Big) : #{b' : Big // c b'.val.fst < c b.val.fst} ≤ c b.val.fst :=
    (hcount (fun ξ ↦ c ξ < c b.val.fst) _ fun ξ hξ ↦ Order.succ_le_of_lt hξ).trans
      ((mul_le_mul_left (Cardinal.mk_subtype_le _ |>.trans (hΛ _)) _).trans_eq
        (Cardinal.mul_eq_self (hc0 _)))
  have heq (ν : Cardinal.{u}) : #{b' : Big // c b'.val.fst = ν} ≤ Order.succ ν := by
    refine (hcount (fun ξ ↦ c ξ = ν) _ fun ξ hξ ↦ by rw [hξ]).trans ?_
    rcases isEmpty_or_nonempty {ξ // c ξ = ν} with he | ⟨⟨ξ, hξ⟩⟩
    · simp
    · have hν : ℵ₀ ≤ Order.succ ν := (hξ ▸ hc0 ξ).trans (Order.le_succ ν)
      calc #{ξ // c ξ = ν} * Order.succ ν ≤ Order.succ ν * Order.succ ν :=
            mul_le_mul_left ((Cardinal.mk_subtype_le _).trans ((hΛ ξ).trans
              (hξ ▸ Order.le_succ ν))) _
        _ = Order.succ ν := Cardinal.mul_eq_self hν
  obtain ⟨δ, hδinj, hδmem⟩ := exists_injective_mem_of_levels (T := Big)
    (fun b ↦ c b.val.fst) (fun b ↦ Et b.val) (fun b ↦ hc0 _) (fun b ↦ b.property) hlt heq
  have hle (b : Big) : b.val.fst ≤ ℓ (δ b) := (hδmem b).2.1
  have wfℓ : WellFounded fun a b : X ↦ ℓ a < ℓ b := InvImage.wf ℓ wellFounded_lt
  let recCol (y : X) (prev : ∀ z, ℓ z < ℓ y → Bool) : Bool :=
    if h : ∃ b : Big, δ b = y then
      decide (y ∈ closure (⋃ (z : Tk h.choose.val.fst)
        (_ : prev z.val (lt_of_lt_of_le z.property.2
          ((hle h.choose).trans_eq (congrArg ℓ h.choose_spec))) = false),
        N z.val (h.choose.val.snd z)))
    else false
  let col : X → Bool := wfℓ.fix recCol
  have hcol_eq (y : X) : col y = recCol y (fun z _ ↦ col z) := wfℓ.fix_eq recCol y
  let WH (b : Big) : Set X := ⋃ (z : Tk b.val.fst) (_ : col z.val = false), N z.val (b.val.snd z)
  let WK (b : Big) : Set X := ⋃ (z : Tk b.val.fst) (_ : col z.val = true), N z.val (b.val.snd z)
  have hcolδ (b : Big) : col (δ b) = decide (δ b ∈ closure (WH b)) := by
    have hex : ∃ b', δ b' = δ b := ⟨b, rfl⟩
    have hb : hex.choose = b := hδinj hex.choose_spec
    rw [hcol_eq]
    simp only [recCol, dite_eq_left hex]
    have key : ∀ b₁ b₂ : Big, b₁ = b₂ →
        (⋃ (z : Tk b₁.val.fst) (_ : col z.val = false), N z.val (b₁.val.snd z)) = WH b₂ := by
      rintro _ _ rfl; rfl
    rw [key _ _ hb]
  have hsplit (b : Big) : Wt b.val = WH b ∪ WK b := by
    ext y
    simp only [Wt, WH, WK, mem_iUnion, mem_union, exists_prop]
    constructor
    · rintro ⟨z, hy⟩
      cases hc : col z.val
      · exact Or.inl ⟨z, hc, hy⟩
      · exact Or.inr ⟨z, hc, hy⟩
    · rintro (⟨z, _, hy⟩ | ⟨z, _, hy⟩) <;> exact ⟨z, hy⟩
  let H : Set X := {y | y ∈ S ∧ col y = false}
  let K : Set X := {y | y ∈ S ∧ col y = true}
  have hHK : Disjoint H K := disjoint_left.2 fun y hH hK ↦ Bool.false_ne_true (hH.2.symm.trans hK.2)
  obtain ⟨U, V, hUo, hVo, hHU, hKV, hUV⟩ :=
    normal_separation (hScl H fun _ h ↦ h.1) (hScl K fun _ h ↦ h.1) hHK
  let Ucol (b : Bool) : Set X := if b then V else U
  have hUcol (z : X) (hz : z ∈ S) : IsOpen (Ucol (col z)) ∧ z ∈ Ucol (col z) := by
    cases hc : col z
    · exact ⟨hUo, hHU ⟨hz, hc⟩⟩
    · exact ⟨hVo, hKV ⟨hz, hc⟩⟩
  have hfex (z : X) (hz : z ∈ S) : ∃ n, N z n ⊆ Ucol (col z) :=
    hNbase z _ (hUcol z hz).1 (hUcol z hz).2
  let f (z : X) : ℕ := if hz : z ∈ S then (hfex z hz).choose else 0
  have hf (z : X) (hz : z ∈ S) : N z (f z) ⊆ Ucol (col z) := by
    simp only [f, dite_eq_left hz]
    exact (hfex z hz).choose_spec
  refine ⟨f, fun ξ ↦ le_of_not_gt fun hξ ↦ ?_⟩
  let t : Task := ⟨ξ, fun z ↦ f z.val⟩
  have hW : Wt t = lowUnion N S ℓ f ξ := by
    ext y
    simp only [Wt, lowUnion, t, Tk, mem_iUnion, exists_prop, Subtype.exists]
    constructor
    · rintro ⟨z, ⟨hzS, hzξ⟩, hy⟩; exact ⟨z, hzS, hzξ, hy⟩
    · rintro ⟨z, hzS, hzξ, hy⟩; exact ⟨z, ⟨hzS, hzξ⟩, hy⟩
  have hE : Et t = excess N S ℓ f ξ := by simp only [Et, excess, hW]; rfl
  let b : Big := ⟨t, by rw [hE]; exact hξ⟩
  have hy : δ b ∈ Et t := hδmem b
  have hcl : δ b ∈ closure (WH b) ∪ closure (WK b) := by
    rw [← closure_union, ← hsplit b]; exact hy.2.2
  cases hc : col (δ b)
  · have hnot : δ b ∉ closure (WH b) := by
      have := hcolδ b; rw [hc] at this
      exact of_decide_eq_false this.symm
    have hK' := hcl.resolve_left hnot
    obtain ⟨w, hwU, hwK⟩ := mem_closure_iff.1 hK' U hUo (hHU ⟨hy.1, hc⟩)
    obtain ⟨z, hzc, hwz⟩ := mem_iUnion₂.1 hwK
    have hwV : w ∈ V := by
      have := hf z.val z.property.1 hwz
      simpa only [Ucol, hzc, ite_true] using this
    exact disjoint_left.1 hUV hwU hwV
  · have hH' : δ b ∈ closure (WH b) := by
      have := hcolδ b; rw [hc] at this
      exact of_decide_eq_true this.symm
    obtain ⟨w, hwV, hwH⟩ := mem_closure_iff.1 hH' V hVo (hKV ⟨hy.1, hc⟩)
    obtain ⟨z, hzc, hwz⟩ := mem_iUnion₂.1 hwH
    have hwU : w ∈ U := by
      have := hf z.val z.property.1 hwz
      simpa only [Ucol, hzc, Bool.false_eq_true, ite_false] using this
    exact disjoint_left.1 hUV hwU hwV

/-- **Lowering the levels.** Given a thin assignment `f`, the points of the excess sets
`excess N S ℓ f ξ` can be given new levels, each strictly below the old one, so that fewer than
`c ζ` of them lie below each level `ζ`. The new level of a point is chosen below the least `ξ`
whose excess set contains it, spreading the at most `c ξ ≤ Σ_{η < ξ} d η` points of that class
over the levels `η < ξ` with at most `d η` at each. -/
theorem exists_lower_levels [WellFoundedLT Λ] (c d : Λ → Cardinal.{u})
    (hc0 : ∀ ζ, ℵ₀ ≤ c ζ) (hΛ : ∀ ζ, #Λ ≤ c ζ) (hd : ∀ ξ ζ, ξ < ζ → d ξ ≤ c ζ)
    (hcap : ∀ ζ, (Iio ζ).Nonempty → c ζ ≤ sum fun ξ : Iio ζ ↦ d ξ)
    {S : Set X} {ℓ : X → Λ} {f : X → ℕ} (hthin : ∀ ξ, #(excess N S ℓ f ξ) ≤ c ξ) :
    ∃ ℓ' : X → Λ, (∀ ζ, #{z | z ∈ (⋃ ξ, excess N S ℓ f ξ) ∧ ℓ' z < ζ} ≤ c ζ) ∧
      ∀ y ∈ ⋃ ξ, excess N S ℓ f ξ, ℓ' y < ℓ y := by
  classical
  let E := excess N S ℓ f
  let Q (ξ : Λ) : Type u := (d ξ).out
  let P (ζ : Λ) : Set X := {y | y ∈ E ζ ∧ ∀ ξ, y ∈ E ξ → ζ ≤ ξ}
  have hPemb (ζ : Λ) : Nonempty (P ζ ↪ Σ ξ : Iio ζ, Q ξ) := by
    rw [← Cardinal.le_def, Cardinal.mk_sigma]
    simp only [Q, Cardinal.mk_out]
    rcases (P ζ).eq_empty_or_nonempty with h | ⟨y, hy⟩
    · rw [h]; simp
    · have hne : (Iio ζ).Nonempty := by
        obtain ⟨-, -, hcl⟩ := hy.1
        obtain ⟨w, hw⟩ := closure_nonempty_iff.1 ⟨y, hcl⟩
        simp only [lowUnion, mem_iUnion, exists_prop] at hw
        obtain ⟨z, -, hz, -⟩ := hw
        exact ⟨ℓ z, hz⟩
      exact (Cardinal.mk_le_mk_of_subset (show P ζ ⊆ E ζ from fun y hy ↦ hy.1)).trans
        ((hthin ζ).trans (hcap ζ hne))
  let emb (ζ : Λ) : P ζ ↪ Σ ξ : Iio ζ, Q ξ := (hPemb ζ).some
  have hzetaP (y : X) (h : ∃ ξ, y ∈ E ξ) : y ∈ P (WellFoundedLT.min {ξ : Λ | y ∈ E ξ} h) :=
    ⟨wellFounded_lt.min_mem {ξ : Λ | y ∈ E ξ} h,
      fun _ hξ ↦ WellFoundedLT.min_le (s := {ξ : Λ | y ∈ E ξ}) hξ⟩
  let ℓ' (y : X) : Λ :=
    if h : ∃ ξ, y ∈ E ξ then (emb _ ⟨y, hzetaP y h⟩).fst.val else ℓ y
  have hℓ' (ζ : Λ) (y : X) (hy : y ∈ P ζ) : ℓ' y = (emb ζ ⟨y, hy⟩).fst.val := by
    have h : ∃ ξ, y ∈ E ξ := ⟨ζ, hy.1⟩
    have hz : WellFoundedLT.min {ξ : Λ | y ∈ E ξ} h = ζ :=
      le_antisymm (WellFoundedLT.min_le (s := {ξ : Λ | y ∈ E ξ}) hy.1)
        (hy.2 _ (wellFounded_lt.min_mem {ξ : Λ | y ∈ E ξ} h))
    have key : ∀ (ζ₁ ζ₂ : Λ) (_ : ζ₁ = ζ₂) (p₁ : y ∈ P ζ₁) (p₂ : y ∈ P ζ₂),
        (emb ζ₁ ⟨y, p₁⟩).fst.val = (emb ζ₂ ⟨y, p₂⟩).fst.val := by
      rintro _ _ rfl _ _; rfl
    simp only [ℓ', dite_eq_left h]
    exact key _ _ hz _ _
  refine ⟨ℓ', fun ζ ↦ ?_, fun y hy ↦ ?_⟩
  · have hsub : {z | z ∈ (⋃ ξ, E ξ) ∧ ℓ' z < ζ} ⊆ ⋃ ζ' : Λ, {z | z ∈ P ζ' ∧ ℓ' z < ζ} := by
      rintro z ⟨hz, hzζ⟩
      have h : ∃ ξ, z ∈ E ξ := mem_iUnion.1 hz
      exact mem_iUnion.2 ⟨_, hzetaP z h, hzζ⟩
    have hpiece (ζ' : Λ) : #{z | z ∈ P ζ' ∧ ℓ' z < ζ} ≤ #Λ * c ζ := by
      have hinj : Injective fun z : {z | z ∈ P ζ' ∧ ℓ' z < ζ} ↦
          (⟨emb ζ' ⟨z.val, z.property.1⟩, by
            rw [← hℓ' ζ' z.val z.property.1]; exact z.property.2⟩ :
            {p : Σ ξ : Iio ζ', Q ξ // p.fst.val < ζ}) := by
        intro z₁ z₂ h
        have h' := (emb ζ').injective (Subtype.ext_iff.1 h)
        have h'' := Subtype.ext_iff.1 h'
        exact Subtype.ext h''
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      refine (mk_sigma_subtype_le (fun ξ : Iio ζ' ↦ Q ξ) (fun ξ ↦ ξ.val < ζ)
        fun ξ hξ ↦ by simp only [Q, Cardinal.mk_out]; exact hd _ _ hξ).trans ?_
      exact mul_le_mul_left ((Cardinal.mk_subtype_le _).trans (Cardinal.mk_set_le _)) _
    calc #{z | z ∈ (⋃ ξ, E ξ) ∧ ℓ' z < ζ}
        ≤ #(⋃ ζ' : Λ, {z | z ∈ P ζ' ∧ ℓ' z < ζ}) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ sum fun ζ' : Λ ↦ #{z | z ∈ P ζ' ∧ ℓ' z < ζ} := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #Λ * (#Λ * c ζ) := sum_le_mk_mul hpiece
      _ ≤ c ζ * (c ζ * c ζ) := mul_le_mul' (hΛ ζ) (mul_le_mul_left (hΛ ζ) _)
      _ = c ζ := by rw [Cardinal.mul_eq_self (hc0 ζ), Cardinal.mul_eq_self (hc0 ζ)]
  · have h : ∃ ξ, y ∈ E ξ := mem_iUnion.1 hy
    have hP := hzetaP y h
    rw [hℓ' _ y hP]
    exact lt_of_lt_of_le (emb _ ⟨y, hP⟩).fst.property hP.1.2.1

end Thin

section Singular

variable {X : Type u} [TopologicalSpace X]

/-- **Tall's Lemma 2.9** for first-countable spaces: let `κ` be singular of uncountable cofinality
and assume `2 ^ μ = μ⁺` for all infinite `μ`. In a first-countable normal space in which all
closed discrete sets of size `< κ` are point-separated, every closed discrete set of size `≤ κ` is
point-separated. -/
theorem isPointSeparated_of_singular_of_gch
    (hgch : ∀ μ : Cardinal.{u}, ℵ₀ ≤ μ → 2 ^ μ = Order.succ μ)
    {κ : Cardinal.{u}} (hsg : κ.IsSingular) (hcof : ℵ₀ < κ.ord.cof)
    [NormalSpace X] [FirstCountableTopology X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {Y : Set X} (hYc : IsClosed Y) (hYd : IsDiscrete Y) (hY : #Y ≤ κ) : IsPointSeparated Y := by
  classical
  -- Levels: the well-order `Λ` of type `θ = cf κ`, and the cardinals `c ζ`.
  let θ : Cardinal.{u} := κ.ord.cof
  let Λ : Type u := θ.ord.ToType
  have hΛcard : #Λ = θ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hθκ : θ < κ := hsg.cof_ord_lt
  have : NoMaxOrder Λ := CompactHausdorff.noMaxOrder_ord_toType_wf hcof.le
  have : Nonempty Λ := Cardinal.mk_ne_zero_iff.1 (hΛcard ▸ (aleph0_pos.trans hcof).ne')
  let I : Type u := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq I
  rw [Ordinal.cof_toType] at hscard
  obtain ⟨eΛ⟩ : Nonempty (Λ ≃ s) := Cardinal.eq.1 (hΛcard.trans hscard.symm)
  let g (ξ : Λ) : I := (eΛ ξ).val
  let m (ξ : Λ) : Cardinal.{u} := #(Iic (g ξ))
  have hm (ξ : Λ) : m ξ < κ := CompactHausdorff.mk_Iic_ord_lt_wf hsg.aleph0_le _
  let c (ζ : Λ) : Cardinal.{u} := θ ⊔ ⨆ ξ : Iio ζ, m ξ
  let d (ξ : Λ) : Cardinal.{u} := θ ⊔ m ξ
  have hc0 (ζ : Λ) : ℵ₀ ≤ c ζ := hcof.le.trans le_sup_left
  have hΛ (ζ : Λ) : #Λ ≤ c ζ := hΛcard.le.trans le_sup_left
  have hbdd (ζ : Λ) : BddAbove (range fun ξ : Iio ζ ↦ m ξ) :=
    Cardinal.bddAbove_of_small
  have hmc (ξ ζ : Λ) (h : ξ < ζ) : m ξ ≤ c ζ :=
    (le_ciSup (hbdd ζ) ⟨ξ, h⟩).trans le_sup_right
  have hd (ξ ζ : Λ) (h : ξ < ζ) : d ξ ≤ c ζ := sup_le le_sup_left (hmc ξ ζ h)
  have hcap (ζ : Λ) (hne : (Iio ζ).Nonempty) : c ζ ≤ sum fun ξ : Iio ζ ↦ d ξ := by
    obtain ⟨ξ₀, hξ₀⟩ := hne
    refine sup_le ((le_sup_left : θ ≤ d ξ₀).trans
      (Cardinal.le_sum (fun ξ : Iio ζ ↦ d ξ) ⟨ξ₀, hξ₀⟩)) ?_
    exact ciSup_le' fun ξ ↦ (le_sup_right : m ξ ≤ d ξ).trans (Cardinal.le_sum _ ξ)
  have hgch' (ζ : Λ) : 2 ^ c ζ = Order.succ (c ζ) := hgch _ (hc0 ζ)
  have hblock (ξ : Λ) : ∃ ζ, ξ < ζ ∧ c ζ < κ := by
    obtain ⟨ζ, hζ⟩ := exists_gt ξ
    refine ⟨ζ, hζ, sup_lt_iff.2 ⟨hθκ, ?_⟩⟩
    exact Cardinal.iSup_lt_of_lt_cof_ord (CompactHausdorff.mk_Iio_ord_lt_wf ζ) fun ξ ↦ hm ξ
  -- Neighbourhood bases.
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let N (x : X) (n : ℕ) : Set X := interior (B x n)
  have hNo (x : X) (n : ℕ) : IsOpen (N x n) := isOpen_interior
  have hNmem (x : X) (n : ℕ) : x ∈ N x n := mem_interior_iff_mem_nhds.2 ((hB x).mem n)
  have hNbase (x : X) (O : Set X) (hO : IsOpen O) (hx : x ∈ O) : ∃ n, N x n ⊆ O := by
    obtain ⟨n, hn⟩ := (hB x).mem_iff.1 (hO.mem_nhds hx)
    exact ⟨n, interior_subset.trans hn⟩
  have hScl (t : Set X) (ht : t ⊆ Y) : IsClosed t := isClosed_of_subset_of_isDiscrete hYc hYd ht
  -- The starting levels.
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hY : #Y ≤ #I)
  have hex0 (y : Y) : ∃ ξ, inj y ≤ g ξ := by
    obtain ⟨b, hb, hle⟩ := hs (inj y)
    exact ⟨eΛ.symm ⟨b, hb⟩, by simpa [g] using hle⟩
  let ℓ0 (y : X) : Λ := if h : y ∈ Y then WellFoundedLT.min {ξ | inj ⟨y, h⟩ ≤ g ξ} (hex0 ⟨y, h⟩)
    else Classical.arbitrary Λ
  have hrank0 (ζ : Λ) : #{z | z ∈ Y ∧ ℓ0 z < ζ} ≤ c ζ := by
    have hsub : {z | z ∈ Y ∧ ℓ0 z < ζ} ⊆
        ⋃ ξ : Iio ζ, Subtype.val '' {y : Y | inj y ≤ g ξ} := by
      rintro z ⟨hz, hzζ⟩
      have hmin := wellFounded_lt.min_mem {ξ | inj ⟨z, hz⟩ ≤ g ξ} (hex0 ⟨z, hz⟩)
      simp only [ℓ0, dite_eq_left hz] at hzζ
      exact mem_iUnion.2 ⟨⟨_, hzζ⟩, ⟨z, hz⟩, hmin, rfl⟩
    have hpiece (ξ : Iio ζ) : #(Subtype.val '' {y : Y | inj y ≤ g ξ}) ≤ c ζ := by
      refine Cardinal.mk_image_le.trans ?_
      refine (Cardinal.mk_le_of_injective (f := fun y : {y : Y | inj y ≤ g ξ} ↦
        (⟨inj y.val, y.property⟩ : Iic (g ξ))) fun y₁ y₂ h ↦ ?_).trans (hmc _ _ ξ.property)
      have h' := Subtype.ext_iff.1 h
      exact Subtype.ext (inj.injective h')
    calc #{z | z ∈ Y ∧ ℓ0 z < ζ} ≤ #(⋃ ξ : Iio ζ, Subtype.val '' {y : Y | inj y ≤ g ξ}) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ sum fun ξ : Iio ζ ↦ #(Subtype.val '' {y : Y | inj y ≤ g ξ}) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #(Iio ζ) * c ζ := sum_le_mk_mul hpiece
      _ ≤ c ζ * c ζ := mul_le_mul_left ((Cardinal.mk_set_le _).trans (hΛ ζ)) _
      _ = c ζ := Cardinal.mul_eq_self (hc0 ζ)
  -- The stages.
  let Stage : Type u := {p : Set X × (X → Λ) // p.1 ⊆ Y ∧ ∀ ζ, #{z | z ∈ p.1 ∧ p.2 z < ζ} ≤ c ζ}
  have hthin (p : Stage) := exists_thin N c hNbase (fun t ht ↦ hScl t (ht.trans p.property.1))
    p.property.2 hc0 hΛ hgch'
  let fS (p : Stage) : X → ℕ := (hthin p).choose
  have hlow (p : Stage) := exists_lower_levels N c d hc0 hΛ hd hcap (hthin p).choose_spec
  let next (p : Stage) : Stage :=
    ⟨(⋃ ξ, excess N p.val.1 p.val.2 (fS p) ξ, (hlow p).choose),
      (iUnion_subset fun ξ ↦ show excess N p.val.1 p.val.2 (fS p) ξ ⊆ p.val.1 from
        fun _ hy ↦ hy.1).trans p.property.1, (hlow p).choose_spec.1⟩
  let st (i : ℕ) : Stage := next^[i] ⟨(Y, ℓ0), subset_rfl, hrank0⟩
  let S (i : ℕ) : Set X := (st i).val.1
  let ℓ (i : ℕ) : X → Λ := (st i).val.2
  let f (i : ℕ) : X → ℕ := fS (st i)
  have hstsucc (i : ℕ) : st (i + 1) = next (st i) := Function.iterate_succ_apply' next i _
  have hSsucc (i : ℕ) : S (i + 1) = ⋃ ξ, excess N (S i) (ℓ i) (f i) ξ := by
    simp only [S, hstsucc]; rfl
  have hℓsucc (i : ℕ) (y : X) (hy : y ∈ S (i + 1)) : ℓ (i + 1) y < ℓ i y := by
    have h := (hlow (st i)).choose_spec.2 y (by rw [← hSsucc]; exact hy)
    simpa only [ℓ, hstsucc] using h
  have hSsub (i : ℕ) : S (i + 1) ⊆ S i := by
    rw [hSsucc]; exact iUnion_subset fun ξ y hy ↦ hy.1
  have hS0 : S 0 = Y := rfl
  have hSY (i : ℕ) : S i ⊆ Y := (st i).property.1
  have hthin_i (i : ℕ) (ξ : Λ) : #(excess N (S i) (ℓ i) (f i) ξ) ≤ c ξ :=
    (hthin (st i)).choose_spec ξ
  have hrank_i (i : ℕ) (ζ : Λ) : #{z | z ∈ S i ∧ ℓ i z < ζ} ≤ c ζ := (st i).property.2 ζ
  -- Every point leaves the stages.
  have hleave (y : X) : ∃ i, y ∉ S (i + 1) := by
    by_contra hall
    push Not at hall
    have hmem (i : ℕ) : y ∈ S i := by
      cases i with
      | zero => exact hSsub 0 (hall 0)
      | succ i => exact hall i
    let A : Set Λ := range fun i ↦ ℓ i y
    obtain ⟨i, hi⟩ := wellFounded_lt.min_mem A ⟨_, 0, rfl⟩
    exact wellFounded_lt.not_lt_min A ⟨i + 1, rfl⟩
      (lt_of_lt_of_eq (hℓsucc i y (hall i)) hi)
  let lev (y : X) : ℕ := Nat.find (hleave y)
  have hlevS (y : X) (hy : y ∈ Y) : y ∈ S (lev y) := by
    rcases hk : lev y with _ | k
    · exact hy
    · have := Nat.find_min (hleave y) (show k < lev y by omega)
      exact not_not.1 this
  have hlevnot (y : X) : y ∉ S (lev y + 1) := Nat.find_spec (hleave y)
  -- The pieces `{lev = i}`, separated from one another by normality.
  let Dn (i : ℕ) : Set X := {y | y ∈ Y ∧ lev y = i}
  have hDnY (i : ℕ) : Dn i ⊆ Y := fun _ hy ↦ hy.1
  have hDndisj : Pairwise fun i j ↦ Disjoint (Dn i) (Dn j) := fun i j hij ↦
    disjoint_left.2 fun y hi hj ↦ hij (hi.2.symm.trans hj.2)
  obtain ⟨V, hVo, hDV, hVdisc⟩ :=
    CompactHausdorff.normal_discrete_expansion_of_countable_union (K := Dn)
    (fun i ↦ hScl _ (hDnY i)) (discrete_family_of_subset hYc hYd hDnY hDndisj)
    (P := fun n ↦ {n}) (iUnion_eq_univ_iff.2 fun n ↦ ⟨n, rfl⟩)
    fun n ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _,
      fun a b hab ↦ (hab (Subtype.ext (a.property.trans b.property.symm))).elim⟩
  have hVdisj : Pairwise fun m n ↦ Disjoint (V m) (V n) := by
    intro m n hmn
    rw [disjoint_left]
    intro x hxm hxn
    obtain ⟨W, _, hxW, hsub⟩ := hVdisc x
    exact hmn (hsub ⟨x, hxm, hxW⟩ ⟨x, hxn, hxW⟩)
  -- Each point avoids the closure of the neighbourhoods of the lower levels of its piece.
  have hnotcl (y : X) (hy : y ∈ Y) :
      y ∉ closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)) := by
    intro hcl
    apply hlevnot y
    rw [hSsucc]
    exact mem_iUnion.2 ⟨ℓ (lev y) y, hlevS y hy, le_rfl, hcl⟩
  have hnsel (y : X) (hy : y ∈ Y) : ∃ n, N y n ⊆
      (closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)))ᶜ :=
    hNbase y _ isClosed_closure.isOpen_compl (hnotcl y hy)
  let nsel (y : X) : ℕ := if hy : y ∈ Y then (hnsel y hy).choose else 0
  have hnsel' (y : X) (hy : y ∈ Y) : N y (nsel y) ⊆
      (closure (lowUnion N (S (lev y)) (ℓ (lev y)) (f (lev y)) (ℓ (lev y) y)))ᶜ := by
    simp only [nsel, dite_eq_left hy]; exact (hnsel y hy).choose_spec
  -- The blocks, separated by the induction hypothesis.
  let Blk (i : ℕ) (ξ : Λ) : Set X := {y | y ∈ Y ∧ lev y = i ∧ ℓ i y = ξ}
  have hBlkY (i : ℕ) (ξ : Λ) : Blk i ξ ⊆ Y := fun _ hy ↦ hy.1
  have hBlk (i : ℕ) (ξ : Λ) : IsPointSeparated (Blk i ξ) := by
    obtain ⟨ζ, hξζ, hζκ⟩ := hblock ξ
    refine h_lt _ (hScl _ (hBlkY i ξ)) (hYd.mono (hBlkY i ξ)) ?_
    refine lt_of_le_of_lt (Cardinal.mk_le_mk_of_subset ?_) ((hrank_i i ζ).trans_lt hζκ)
    rintro y ⟨hy, hlev, hℓ⟩
    exact ⟨hlev ▸ hlevS y hy, hℓ ▸ hξζ⟩
  choose sep hsep hsepdisj using hBlk
  refine ⟨fun y ↦ N y (f (lev y) y) ∩ N y (nsel y) ∩ sep (lev y) (ℓ (lev y) y) y ∩ V (lev y),
    fun y hy ↦ ?_, fun y hy y' hy' hne ↦ ?_⟩
  · have hyB : y ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy, rfl, rfl⟩
    exact ⟨(((hNo _ _).inter (hNo _ _)).inter (hsep _ _ y hyB).1).inter (hVo _),
      ⟨⟨hNmem _ _, hNmem _ _⟩, (hsep _ _ y hyB).2⟩, hDV _ ⟨hy, rfl⟩⟩
  · simp only [Function.onFun]
    by_cases hl : lev y = lev y'
    · -- The same piece: compare the levels.
      have hcross : ∀ a ∈ Y, ∀ b ∈ Y, lev a = lev b → ℓ (lev a) a < ℓ (lev a) b →
          Disjoint (N a (f (lev a) a)) (N b (nsel b)) := by
        intro a ha b hb hab hlt
        have hsub : N a (f (lev a) a) ⊆
            closure (lowUnion N (S (lev b)) (ℓ (lev b)) (f (lev b)) (ℓ (lev b) b)) := by
          rw [← hab]
          refine subset_closure.trans' ?_
          exact subset_iUnion₂_of_subset a (hlevS a ha) (subset_iUnion_of_subset hlt subset_rfl)
        exact disjoint_left.2 fun x hxa hxb ↦ hnsel' b hb hxb (hsub hxa)
      rcases lt_trichotomy (ℓ (lev y) y) (ℓ (lev y) y') with hlt | heq | hgt
      · exact (hcross y hy y' hy' hl hlt).mono
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_left))
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_right))
      · have hyB : y ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy, rfl, rfl⟩
        have hyB' : y' ∈ Blk (lev y) (ℓ (lev y) y) := ⟨hy', hl.symm, heq.symm⟩
        have hdisj := hsepdisj _ _ hyB hyB' hne
        simp only [Function.onFun] at hdisj
        have hrw : sep (lev y') (ℓ (lev y') y') y' = sep (lev y) (ℓ (lev y) y) y' := by
          rw [← hl, ← heq]
        rw [hrw]
        exact hdisj.mono (inter_subset_left.trans inter_subset_right)
          (inter_subset_left.trans inter_subset_right)
      · have hgt' : ℓ (lev y') y' < ℓ (lev y') y := by rw [← hl]; exact hgt
        exact (hcross y' hy' y hy hl.symm hgt').symm.mono
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_right))
          (inter_subset_left.trans (inter_subset_left.trans inter_subset_left))
    · exact (hVdisj hl).mono inter_subset_right inter_subset_right

/-- **Tall's theorem for first-countable spaces**: under Fleissner's diamond for stationary systems
and GCH, every closed discrete set in a first-countable normal `T₁` space is point-separated, that
is, such spaces are collectionwise Hausdorff. -/
theorem isPointSeparated_of_diamondStat_of_gch
    (hdiam : OrdinalCombinatorics.DiamondForStationarySystemsUniv.{u}) (hgch : Cardinals.GCH.{u})
    [NormalSpace X] [T1Space X] [FirstCountableTopology X]
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) : IsPointSeparated D :=
  isPointSeparated_of_diamondStat hdiam
    (fun _ hsg hcof h_lt _ hYc hYd hY ↦
      isPointSeparated_of_singular_of_gch hgch hsg hcof h_lt hYc hYd hY) hDc hDd

end Singular

end TopologyByExample.FirstCountableCwh
