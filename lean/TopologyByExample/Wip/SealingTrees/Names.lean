/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.LowerBound
public import TopologyByExample.Wip.SealingTrees.Boxes

/-!
# Names for sets of traces and free traces

Let `𝒯` be a compact set of nonempty subsets of `ω₁`, the traces. We describe a name for a set of
traces which accumulates at the empty set by the conditions which force that this set meets a given
box. Let `p` be a condition and `E` a finite set of colours. A trace is free if for all boxes around
it the conditions which force that the name meets the box are reachable below `p`.

Suppose that no sequence of traces in the ground model converges to the empty set. Then for each
finite set of ordinals there is a free trace which is disjoint from it.

* `TraceSet`, `Vanishing`: compact sets of traces, and sequences which converge to the empty set;
* `IsName`, `sec`: names for sets of traces;
* `exists_free`: the existence of free traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D E G K R R' S S' W a b h p q r s u v n x z β γ δ θ 𝒟 𝒯 : ZFSet.{u}}

/-- The set `𝒯` consists of nonempty sets of countable ordinals, and its union with the empty set is
compact in the sense of the model. -/
structure TraceSet (V : Set ZFSet.{u}) [TransitiveModel V] (𝒯 : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : 𝒯 ∈ V
  /-- Traces consist of countable ordinals. -/
  sub : ∀ z ∈ 𝒯, z ⊆ aleph1In V
  /-- Traces are not empty. -/
  nonempty : ∀ z ∈ 𝒯, ∃ x, x ∈ z
  /-- A nonempty set all of whose boxes contain traces is a trace. -/
  compact : ∀ z ∈ V, z ⊆ aleph1In V → (∃ x, x ∈ z) → (∀ S ∈ fins V (aleph1In V),
    ∀ R ∈ fins V (aleph1In V), S ⊆ z → (∀ x ∈ R, x ∉ z) → ∃ w ∈ 𝒯, S ⊆ w ∧ ∀ x ∈ R, x ∉ w) → z ∈ 𝒯

/-- Some sequence in the model of members of `𝒯` converges to the empty set. -/
def Vanishing (V : Set ZFSet.{u}) [TransitiveModel V] (𝒯 : ZFSet.{u}) : Prop :=
  ∃ s ∈ V, ZFSet.IsFunc ZFSet.omega 𝒯 s ∧ ∀ β ∈ aleph1In V, ∃ m : ℕ, ∀ j ≥ m,
    β ∉ apply s (zfNat j)

/-- The set `𝒟` of pairs of a condition and a box describes a name for a set of traces which, below
`p`, accumulates at the empty set. -/
structure IsName (V : Set ZFSet.{u}) [TransitiveModel V] (T A 𝒯 𝒟 p : ZFSet.{u}) : Prop where
  /-- The set consists of triples. -/
  eq : ∀ x ∈ 𝒟, ∃ q S R, x = ZFSet.pair q (ZFSet.pair S R)
  /-- The triples consist of a condition and a box. -/
  cond : ∀ {q S R}, ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 → IsCond V T A q ∧
    S ∈ fins V (aleph1In V) ∧ R ∈ fins V (aleph1In V)
  /-- Stronger conditions force the same. -/
  below : ∀ {q S R r}, ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 → IsCond V T A r → Str r q →
    ZFSet.pair r (ZFSet.pair S R) ∈ 𝒟
  /-- The name meets larger boxes. -/
  mono : ∀ {q S R S' R'}, ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 → S' ⊆ S → R' ⊆ R →
    ZFSet.pair q (ZFSet.pair S' R') ∈ 𝒟
  /-- A box which the name may meet contains a trace. -/
  trace : ∀ {q S R}, ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 → ∃ z ∈ 𝒯, S ⊆ z ∧ ∀ x ∈ R, x ∉ z
  /-- The name meets one of the two halves of a box which it meets. -/
  split : ∀ {q S R}, ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 → ∀ x ∈ aleph1In V, ∃ s, Str s q ∧
    (ZFSet.pair s (ZFSet.pair (insert x S) R) ∈ 𝒟 ∨ ZFSet.pair s (ZFSet.pair S (insert x R)) ∈ 𝒟)
  /-- The name accumulates at the empty set. -/
  near : ∀ G ∈ fins V (aleph1In V), ∀ r, IsCond V T A r → Str r p → ∃ s, Str s r ∧
    ∃ β ∈ aleph1In V, ZFSet.pair s (ZFSet.pair {β} G) ∈ 𝒟

/-- A name remains a name below stronger conditions. -/
theorem IsName.of_str (h : IsName V T A 𝒯 𝒟 p) (hqp : Str q p) : IsName V T A 𝒯 𝒟 q :=
  ⟨h.eq, h.cond, h.below, h.mono, h.trace, h.split,
    fun G hG r hr hrq ↦ h.near G hG r hr (hrq.trans hqp)⟩

/-- The conditions which force that the name meets a box. -/
noncomputable def sec (V : Set ZFSet.{u}) [TransitiveModel V] (T A 𝒟 S R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟) (conds V T A)

theorem IsName.mem_sec (h : IsName V T A 𝒯 𝒟 p) (hA : A ∈ V) :
    q ∈ sec V T A 𝒟 S R ↔ ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 := by
  rw [sec, ZFSet.mem_sep, mem_conds hA]
  exact and_iff_right_of_imp fun h' ↦ (h.cond h').1

theorem isCond_of_mem_sec (hA : A ∈ V) (h : q ∈ sec V T A 𝒟 S R) : IsCond V T A q :=
  (mem_conds hA).mp (ZFSet.mem_sep.mp h).1

theorem sec_mem (hT : IsTree V T A) (hD : 𝒟 ∈ V) (hS : S ∈ V) (hR : R ∈ V) :
    sec V T A 𝒟 S R ∈ V :=
  sep_mem_of_definable (by zfdef) (conds_mem hT.T_mem hT.A_mem)

theorem definable_sec (hT : IsTree V T A) (hD : 𝒟 ∈ V) :
    Definable3 V fun D S R ↦ D = sec V T A 𝒟 S R := by
  have hC := conds_mem hT.T_mem hT.A_mem
  have h : Definable3 V fun D S R ↦ ∀ q ∈ V, q ∈ D ↔ q ∈ conds V T A ∧
      ZFSet.pair q (ZFSet.pair S R) ∈ 𝒟 := by tvdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ?_, fun h q _ ↦ by rw [h, sec, ZFSet.mem_sep]⟩
  ext q
  rw [sec, ZFSet.mem_sep]
  exact ⟨fun hq ↦ (h q (TransitiveModel.trans (hρ 0) hq)).mp hq,
    fun hq ↦ (h q (TransitiveModel.trans hC hq.1)).mpr hq⟩

theorem definable_blocks (hT : T ∈ V) (hp : p ∈ V) (hE : E ∈ V) :
    Definable2 V fun D Z ↦ Blocks V T D p E Z := by
  have hD := dem_mem (V := V)
  have hP := prod_mem (aleph1In_mem (M := V)) hD
  have hav := definable_avoid hT
  have hcp : col p ∈ V := fstOf_mem hp
  have h : Definable2 V fun D Z ↦ Z ⊆ ZFSet.prod (aleph1In V) (Dem V) ∧
      (∀ b ∈ aleph1In V, ∃ b' ∈ aleph1In V, b ∈ b' ∧ ∃ u ∈ Dem V, ZFSet.pair b' u ∈ Z) ∧
      (∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ Z → Avoid T (col p) u) ∧
      (∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ Z → ∀ v ∈ aleph1In V,
        ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → n ∈ E) ∧
      ∀ q ∈ D, Str q p → ¬ ∀ b ∈ aleph1In V, ∃ b' ∈ aleph1In V, b ∈ b' ∧ ∃ u ∈ Dem V,
        ZFSet.pair b' u ∈ Z ∧ Avoid T (col q) u := by
    tvdef [defTerm_col, definable_str, hav]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2, h3, h4, h5⟩ ↦ ⟨h1, h2, fun b u hz ↦ ?_, fun b u hz v n
    hn ↦ ?_, h5⟩, fun h ↦ ⟨h.sub, h.often, fun b _ u _ ↦ h.avoid b u, fun b _ u _ hz v _ n _ ↦
      h.colour b u hz v n, h.not_often⟩⟩
  · obtain ⟨hb, hu⟩ := ZFSet.pair_mem_prod.mp (h1 hz)
    exact h3 b hb u hu hz
  · obtain ⟨hb, hu⟩ := ZFSet.pair_mem_prod.mp (h1 hz)
    exact h4 b hb u hu hz v (pair_mem_dem hu hn).1 n (pair_mem_dem hu hn).2 hn

/-- The empty set of conditions is blocked. -/
theorem blocked_empty : Blocked V T ∅ p E := by
  have hΩ := aleph1In_mem (M := V)
  have h0 : (∅ : ZFSet.{u}) ∈ Dem V := empty_mem_fins nodes_mem
  have hz {b u : ZFSet.{u}} : ZFSet.pair b u ∈ ZFSet.prod (aleph1In V) {∅} ↔
      b ∈ aleph1In V ∧ u = ∅ := by rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  refine ⟨_, prod_mem hΩ (singleton_mem (empty_mem V)), fun z hz' ↦ ?_, fun b hb ↦ ?_,
    fun b u h ↦ ?_, fun b u h v n hn ↦ ?_, fun q hq ↦ (ZFSet.notMem_empty q hq).elim⟩
  · obtain ⟨b, hb, u, hu, rfl⟩ := ZFSet.mem_prod.mp hz'
    exact ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.mem_singleton.mp hu ▸ h0⟩
  · obtain ⟨b', hb', hbb, -⟩ := exists_above hb hb
    exact ⟨b', hb', hbb, ∅, h0, hz.mpr ⟨hb', rfl⟩⟩
  · obtain ⟨-, rfl⟩ := hz.mp h
    exact fun s v n hn ↦ (ZFSet.notMem_empty _ hn).elim
  · obtain ⟨-, rfl⟩ := hz.mp h
    exact (ZFSet.notMem_empty _ hn).elim

/-- A trace is free if the name is reachable for all boxes around it. -/
def Free (V : Set ZFSet.{u}) [TransitiveModel V] (T A 𝒟 p E z : ZFSet.{u}) : Prop :=
  ∀ S ∈ fins V (aleph1In V), ∀ R ∈ fins V (aleph1In V), S ⊆ z → (∀ x ∈ R, x ∉ z) →
    Reach V T (sec V T A 𝒟 S R) p E

/-- If the conditions for some box are not blocked, then the box contains a free trace. -/
theorem IsName.exists_free_of_not_blocked (h : IsName V T A 𝒯 𝒟 p) (hT : IsTree V T A)
    (h𝒯 : TraceSet V 𝒯) (hD : 𝒟 ∈ V) (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega)
    (hβ : β ∈ aleph1In V) (hG : G ∈ fins V (aleph1In V))
    (hb : ¬ Blocked V T (sec V T A 𝒟 {β} G) p E) :
    ∃ z ∈ 𝒯, (∀ x ∈ G, x ∉ z) ∧ Free V T A 𝒟 p E z := by
  have hA := hT.A_mem
  have hΩ := aleph1In_mem (M := V)
  have hEV := TransitiveModel.trans (fin_mem omega_mem) hE
  have hpV : p ∈ V := TransitiveModel.trans (conds_mem hT.T_mem hA) ((mem_conds hA).mpr hp)
  have hsing : ({β} : ZFSet.{u}) ∈ fins V (aleph1In V) := (mem_fin hΩ).mpr
    ⟨fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hβ, (Set.finite_singleton β).subset
      fun y hy ↦ ZFSet.mem_singleton.mp hy⟩
  let Q (S R : ZFSet.{u}) := ¬ Blocked V T (sec V T A 𝒟 S R) p E
  have hQ : Definable2 V Q := by
    have h1 : Definable2 V fun S R ↦ ∀ D ∈ V, D = sec V T A 𝒟 S R →
        ¬ ∃ Z ∈ V, Blocks V T D p E Z := by
      tvdef [definable_sec hT hD, definable_blocks hT.T_mem hpV hEV]
    exact h1.of_iff fun ρ hρ ↦ ⟨fun h ↦ h _ (sec_mem hT hD (hρ 0) (hρ 1)) rfl,
      by rintro h _ - rfl; exact h⟩
  have htr {S R : ZFSet.{u}} (hQ : Q S R) : ∃ z ∈ 𝒯, S ⊆ z ∧ ∀ x ∈ R, x ∉ z := by
    by_contra hno
    refine hQ ((congrArg (fun D ↦ Blocked V T D p E) ?_).mpr blocked_empty)
    refine (ZFSet.eq_empty _).mpr fun q hq ↦ hno ?_
    exact h.trace ((h.mem_sec hA).mp hq)
  obtain ⟨z, hz, hzs, hβz, hGz, hall⟩ := exists_branch hQ
    (fun S R S' R' h1 h2 h3 h4 ↦ h1 (h4.mono fun q hq ↦
      (h.mem_sec hA).mpr (h.mono ((h.mem_sec hA).mp hq) h2 h3)))
    (fun S R h1 x hx hxR ↦ by
      obtain ⟨z, -, h2, h3⟩ := htr h1
      exact h3 x hxR (h2 hx))
    (fun S hS R hR x hx h1 ↦ by
      by_contra! hno
      obtain ⟨h2, h3⟩ := hno
      simp only [Q, not_not] at h2 h3
      refine h1 (blocked_of_cover hT (fun q hq ↦ isCond_of_mem_sec hA hq) hE h2 h3
        fun q hq _ r hr hrq ↦ ?_)
      obtain ⟨s, hsr, hs⟩ := h.split (h.below ((h.mem_sec hA).mp hq) hr hrq) x hx
      refine ⟨s, hs.elim (fun h' ↦ (h.cond h').1) fun h' ↦ (h.cond h').1, hsr,
        hs.imp (h.mem_sec hA).mpr (h.mem_sec hA).mpr⟩) hsing hG hb
  refine ⟨z, h𝒯.compact z hz hzs ⟨β, hβz (ZFSet.mem_singleton.mpr rfl)⟩ fun S hS R hR h1 h2 ↦
    htr (hall S hS R hR h1 h2), hGz, fun S hS R hR h1 h2 ↦ ?_⟩
  exact (reach_or_blocked hT (sec_mem hT hD (TransitiveModel.trans (fin_mem hΩ) hS)
    (TransitiveModel.trans (fin_mem hΩ) hR)) (fun q hq ↦ isCond_of_mem_sec hA hq) hp
      hEV).resolve_right (hall S hS R hR h1 h2)

/-! ### Sequences of traces from blocked boxes -/

/-- The boxes `{β}`, `G` are blocked by a set of demands whose nodes fit `a`. -/
def Late (V : Set ZFSet.{u}) [TransitiveModel V] (T A 𝒟 p E G δ h a β : ZFSet.{u}) : Prop :=
  ∃ W ∈ V, Blocks V T (sec V T A 𝒟 {β} G) p E W ∧ ∀ b ∈ aleph1In V, ∀ u ∈ Dem V,
    ZFSet.pair b u ∈ W → ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u →
      Fits T δ h v a

theorem Late.mono (h' : Late V T A 𝒟 p E G δ h a β) (hs : a ⊆ b) :
    Late V T A 𝒟 p E G δ h b β := by
  obtain ⟨W, hW, h1, h2⟩ := h'
  exact ⟨W, hW, h1, fun c hc u hu hcu v hv n hn hvn ↦ (h2 c hc u hu hcu v hv n hn hvn).mono hs⟩

theorem definable_late (hT : IsTree V T A) (hD : 𝒟 ∈ V) (hp : p ∈ V) (hE : E ∈ V) (hG : G ∈ V)
    (hδ : δ ∈ V) (hh : h ∈ V) : Definable2 V (Late V T A 𝒟 p E G δ h) := by
  have hDm := dem_mem (V := V)
  have h1 : Definable2 V fun a β ↦ ∃ W ∈ V, ∃ D ∈ V, ∃ S ∈ V,
      (∀ x ∈ V, x ∈ S ↔ x = β) ∧ D = sec V T A 𝒟 S G ∧ Blocks V T D p E W ∧
        ∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W →
        ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → Fits T δ h v a := by
    tvdef [definable_sec hT hD, definable_blocks hT.T_mem hp hE,
      definable_fits hT.T_mem hδ hh]
  refine h1.of_iff fun ρ hρ ↦ exists_congr fun W ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, -, S, hS, h3, rfl, h⟩
    have : S = {ρ 1} := by
      ext x
      rw [ZFSet.mem_singleton]
      exact ⟨fun hx ↦ (h3 x (TransitiveModel.trans hS hx)).mp hx,
        by rintro rfl; exact (h3 _ (hρ 1)).mpr rfl⟩
    exact this ▸ h
  · have hs := singleton_mem (hρ 1)
    exact ⟨_, sec_mem hT hD hs hG, _, hs, fun _ _ ↦ ZFSet.mem_singleton, rfl, h⟩

/-- Each blocked box is blocked by demands whose nodes fit some ordinal below `δ`. -/
theorem Rich.exists_late (hK : Rich V T A θ K) (hT : IsTree V T A)
    (hh : IsBound V T (Model.height V K) h) (hb : Blocked V T (sec V T A 𝒟 {β} G) p E) :
    ∃ a ∈ Model.height V K, Late V T A 𝒟 p E G (Model.height V K) h a β := by
  obtain ⟨Z, hZ, hZb⟩ := hb
  have hδ := hK.model.height_mem
  have hδV := TransitiveModel.trans aleph1In_mem hδ
  have hDm := dem_mem (V := V)
  have hfit := definable_fits hT.T_mem hδV hh.mem
  let Q (a b u : ZFSet.{u}) := ZFSet.pair b u ∈ Z ∧ ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
    ZFSet.pair v n ∈ u → Fits T (Model.height V K) h v a
  have hQ : Definable3 V Q := by tvdef [hfit]
  have hex (b u) (hu : u ∈ Dem V) (hbu : ZFSet.pair b u ∈ Z) :
      ∃ a ∈ Model.height V K, Q a b u := by
    obtain ⟨D, hD, hDm⟩ := exists_dom aleph1In_mem hu
    obtain ⟨hDΩ, hDf⟩ := (mem_fin aleph1In_mem).mp hD
    have hfits (v) (hv : v ∈ D) := hh.fits v (hDΩ hv)
    choose! g hgδ hgf using hfits
    obtain ⟨a, ha, hga⟩ := exists_bound_height hK (hDf.image g) (by
      rintro _ ⟨v, hv, rfl⟩
      exact hgδ v hv)
    refine ⟨a, ha, hbu, fun v _ n _ hn ↦ ?_⟩
    have hvD := (hDm v).mpr ⟨n, hn⟩
    exact (hgf v hvD).mono (hga _ ⟨v, hvD, rfl⟩)
  obtain ⟨a, ha, ho⟩ : ∃ a ∈ Model.height V K, Often V (Q a) := by
    by_contra! hno
    have hno' (a) (ha : a ∈ Model.height V K) : ∃ b ∈ aleph1In V, ∀ b' ∈ aleph1In V, b ∈ b' →
        ∀ u ∈ Dem V, ¬ Q a b' u := by
      have := hno a ha
      unfold Often at this
      push Not at this
      exact this
    obtain ⟨g, hg, hgf, hgQ⟩ := exists_selector_of_definable hδV aleph1In_mem
      (P := fun a b ↦ ∀ b' ∈ aleph1In V, b ∈ b' → ∀ u ∈ Dem V, ¬ Q a b' u) (by tvdef [hQ]) hno'
    have hran := ran_mem hg
    obtain ⟨b, hb, hbg⟩ := exists_bound_of_isCountableIn_aleph1 hran
      (fun x hx ↦ (ZFSet.pair_mem_prod.mp (hgf.1 (mem_ran.mp hx).choose_spec)).2)
      (isCountableIn_of_hasInjectionIn hran hδV
        (hasInjectionIn_ran_of_func hδV hg hgf) (isCountableIn_of_mem_aleph1In hδ))
    obtain ⟨b', hb', hbb, u, hu, hbu⟩ := hZb.often b hb
    obtain ⟨a, ha, hab⟩ := hex b' u hu hbu
    exact hgQ a ha b' hb' (mem_of_mem hb' (hbg _ (mem_ran.mpr ⟨a, pair_apply_mem
      (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ ha)⟩)) hbb) u hu hab
  have haV := TransitiveModel.trans hδV ha
  have hW {b u : ZFSet.{u}} : ZFSet.pair b u ∈ ZFSet.pairSep (Q a) (aleph1In V) (Dem V) ↔
      b ∈ aleph1In V ∧ u ∈ Dem V ∧ Q a b u := TreePoset.pair_mem_sep
  refine ⟨a, ha, _, pairSep_mem (by tvdef [hQ]) aleph1In_mem hDm, ⟨fun z hz ↦ ?_,
    ho.mono fun b hb u hu h ↦ hW.mpr ⟨hb, hu, h⟩, fun b u h ↦ hZb.avoid b u (hW.mp h).2.2.1,
      fun b u h ↦ hZb.colour b u (hW.mp h).2.2.1, fun q hq hqp h ↦ hZb.not_often q hq hqp
        (h.mono fun b _ u _ h ↦ ⟨(hW.mp h.1).2.2.1, h.2⟩)⟩, fun b _ u _ h ↦ (hW.mp h).2.2.2⟩
  obtain ⟨b, hb, u, hu, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hb, hu⟩

/-- A trace which avoids finitely many ordinals whose boxes are blocked. -/
theorem IsName.exists_trace (h' : IsName V T A 𝒯 𝒟 p) (hT : IsTree V T A)
    (hE : E ∈ fins V ZFSet.omega)
    (hq : ZFSet.pair q (ZFSet.pair {γ} G) ∈ 𝒟) (hqp : Str q p) (hR : R ∈ fins V (aleph1In V))
    (hW : ∀ β ∈ R, ∃ W ∈ V, Blocks V T (sec V T A 𝒟 {β} G) p E W ∧
      ∀ b u, ZFSet.pair b u ∈ W → Avoid T (col q) u) :
    ∃ z ∈ 𝒯, γ ∈ z ∧ ∀ x ∈ R, x ∉ z := by
  have hA := hT.A_mem
  have hRs := ((mem_fin aleph1In_mem).mp hR).1
  have hRf := ((mem_fin aleph1In_mem).mp hR).2
  choose! W hW hWb hWq using hW
  obtain ⟨r, hr, hrq, hWr, -⟩ := exists_promises hT (h'.cond hq).1 hE (hRf.image W) (by
    rintro _ ⟨β, hβ, rfl⟩
    exact ⟨hW β hβ, (hWb β hβ).sub, (hWb β hβ).often, fun b u hbu ↦
      ⟨hWq β hβ b u hbu, (hWb β hβ).colour b u hbu⟩⟩)
  have key {F : Set ZFSet.{u}} (hF : F.Finite) (hFR : F ⊆ {x | x ∈ R}) : ∃ s, Str s r ∧ ∃ R',
      G ⊆ R' ∧ (∀ x ∈ F, x ∈ R') ∧ ZFSet.pair s (ZFSet.pair {γ} R') ∈ 𝒟 := by
    induction F, hF using Set.Finite.induction_on with
    | empty => exact ⟨r, .refl, G, fun _ h ↦ h, fun _ h ↦ h.elim, h'.below hq hr hrq⟩
    | @insert β F _ _ ih =>
      obtain ⟨s, hsr, R', hGR, hFR', hs⟩ := ih fun x hx ↦ hFR (.inr hx)
      have hβ : β ∈ R := hFR (.inl rfl)
      obtain ⟨t, hts, ht | ht⟩ := h'.split hs β (hRs hβ)
      · have ht' := h'.mono ht (S' := {β}) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸
          ZFSet.mem_insert _ _) hGR
        have htr := hts.trans hsr
        exact ((hWb β hβ).notMem (h'.cond ht).1 (htr.trans (hrq.trans hqp))
          (htr.2.2 (hWr _ ⟨β, hβ, rfl⟩)) hA ((h'.mem_sec hA).mpr ht')).elim
      · refine ⟨t, hts.trans hsr, _, fun x hx ↦ ZFSet.mem_insert_of_mem _ (hGR hx), ?_, ht⟩
        rintro x (rfl | hx)
        exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (hFR' x hx)]
  obtain ⟨s, -, R', -, hR', hs⟩ := key hRf fun _ h ↦ h
  obtain ⟨z, hz, h1, h2⟩ := h'.trace hs
  exact ⟨z, hz, h1 (ZFSet.mem_singleton.mpr rfl), fun x hx ↦ h2 x (hR' x hx)⟩

end TopologyByExample.Forcing.SealingTree
