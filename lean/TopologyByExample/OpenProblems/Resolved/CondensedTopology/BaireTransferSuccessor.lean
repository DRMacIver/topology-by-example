/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferSubmodel
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The successor stage of the comparison of Hechler iterations

Let `N` be an adequate set for a layered iteration, and let `K` be a filter on a stage which is
generic over `N`. Let `U` be a transitive model which contains `K`, and let `h` be a Hechler real
over `U`. The conditions of the next stage whose earlier part belongs to `K`, whose stem is an
initial segment of `h`, and whose name is dominated by `h` after the stem, as decided by `K`, form
a filter which is generic over `N`.

* `Hechler.GenericIn`: filters generic over a set `N`.
* `Hechler.IsHechlerReal`: the reals which are generic for Hechler forcing over a model.
* `Hechler.Obeys`: a real dominates a name after a stem, as decided by a filter.
* `Hechler.GenericIn.succ`: the successor stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel UniversalBaire

variable {M U : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel U]
  {δ i j h k c s s' τ τ' p q : ZFSet.{u}} {N : Set ZFSet.{u}}

/-- The set `k` is a filter of conditions of `P` in `N` which meets the dense sets in `N`. -/
structure GenericIn (P : ForcingPoset M) (N : Set ZFSet.{u}) (k : ZFSet.{u}) : Prop where
  sub : ∀ p ∈ k, p ∈ P.P ∧ p ∈ N
  one : P.one ∈ k
  upward : ∀ p ∈ k, ∀ q ∈ N, P.Le p q → q ∈ k
  dir : ∀ p ∈ k, ∀ q ∈ k, ∃ r ∈ k, P.Le r p ∧ P.Le r q
  meets : ∀ D ∈ N, DenseIn P.P P.le D → ∃ q ∈ k, q ∈ D

/-- The real `h` is generic over `U` for Hechler forcing: every dense set of conditions in `U`
contains a condition whose stem is an initial segment of `h` and whose bound is respected by `h`
after the stem. -/
structure IsHechlerReal (U : Set ZFSet.{u}) [TransitiveModel U] (h : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega ZFSet.omega h
  meets : ∀ D ∈ U, (∀ t ∈ natSeqs.{u}, ∀ ψ ∈ funsIn U natSeqs ZFSet.omega, ∃ s ∈ natSeqs.{u},
    ∃ φ ∈ funsIn U natSeqs ZFSet.omega, ZFSet.pair s φ ∈ D ∧ HLe s φ t ψ) →
    ∃ s ∈ natSeqs.{u}, ∃ φ ∈ funsIn U natSeqs ZFSet.omega, ZFSet.pair s φ ∈ D ∧ s ⊆ h ∧
      ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, s ⊆ v → snoc v a ⊆ h → apply φ v ⊆ a

/-- The stem `s` is an initial segment of `h`, and the later values of `h` lie above values of the
name `τ` decided by members of `k`. -/
@[expose] def Obeys (k h s τ : ZFSet.{u}) : Prop :=
  s ⊆ h ∧ ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, s ⊆ v → snoc v a ⊆ h →
    ∃ m ∈ ZFSet.omega.{u}, m ⊆ a ∧ ∃ t ∈ k, ZFSet.pair (ZFSet.pair v m) t ∈ τ

/-- A filter generic over `N` meets the sets in `N` that are dense below one of its members. -/
theorem GenericIn.below {P : ForcingPoset M} (hk : GenericIn P N k)
    (hb : ∀ p ∈ P.P, p ∈ N → ∀ E ∈ N, E ⊆ P.P → ∃ D ∈ N, ∀ q, q ∈ D ↔ q ∈ P.P ∧
      (q ∈ E ∨ ∀ r ∈ P.P, P.Le r q → ¬ P.Le r p)) (hp : p ∈ k) {E : ZFSet.{u}} (hE : E ∈ N)
    (hs : E ⊆ P.P) (hd : P.IsDenseBelow p E) : ∃ q ∈ k, q ∈ N ∧ q ∈ E := by
  obtain ⟨hpP, hpN⟩ := hk.sub p hp
  obtain ⟨D, hDN, hD⟩ := hb p hpP hpN E hE hs
  obtain ⟨q, hq, hqD⟩ := hk.meets D hDN ⟨fun q hq ↦ ((hD q).mp hq).1, fun q hq ↦ by
    by_cases hc : ∃ r ∈ P.P, P.Le r q ∧ P.Le r p
    · obtain ⟨r, hr, hrq, hrp⟩ := hc
      obtain ⟨e, he, her⟩ := hd r hr hrp
      exact ⟨e, (hD e).mpr ⟨hs he, .inl he⟩, her.trans hrq⟩
    push Not at hc
    exact ⟨q, (hD q).mpr ⟨hq, .inr hc⟩, P.le_refl q hq⟩⟩
  refine ⟨q, hq, (hk.sub q hq).2, ((hD q).mp hqD).2.resolve_right fun hn ↦ ?_⟩
  obtain ⟨r, hr, hrq, hrp⟩ := hk.dir q hq p hp
  exact hn r (hk.sub r hr).1 hrq hrp

omit [TransitiveModel M] in
/-- Finite sequences contained in a function are comparable. -/
theorem stems_linear (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h)
    (hs : s ∈ natSeqs) (hs' : s' ∈ natSeqs)
    (h1 : s ⊆ h) (h2 : s' ⊆ h) : s ⊆ s' ∨ s' ⊆ s := by
  have key {s s' : ZFSet.{u}} (hs : s ∈ natSeqs) (hs' : s' ∈ natSeqs) (h1 : s ⊆ h) (h2 : s' ⊆ h)
      (hd : dom s ⊆ dom s') : s ⊆ s' := fun z hz ↦ by
    obtain ⟨n, a, rfl⟩ := (finSeqs_isFunction hs).1 z hz
    obtain ⟨b, hb⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨a, hz⟩))
    exact (isFunction_of_isFunc hh).2 _ _ _ (h1 hz) (h2 hb) ▸ hb
  rcases (isOrdinal_omega.mem (finSeqs_dom_mem_omega hs)).subset_total
    (isOrdinal_omega.mem (finSeqs_dom_mem_omega hs')) with hd | hd
  · exact .inl (key hs hs' h1 h2 hd)
  exact .inr (key hs' hs h2 h1 hd)

variable {P : ForcingPoset M}

/-- The name for the maximum of two names. -/
private theorem meet_spec {σ : ZFSet.{u}} (hσ : IsMeet P.P P.le τ τ' σ) (hn : TotalName P τ)
    (hn' : TotalName P τ') : TotalName P σ ∧ Refines P σ τ ∧ Refines P σ τ' := by
  refine ⟨⟨fun z hz ↦ ?_, fun v hv c hc ↦ ?_⟩, fun v hv m hm t ht hp ↦ ?_,
    fun v hv m hm t ht hp ↦ ?_⟩
  · obtain ⟨v, hv, n, hn, r, hr, rfl, -⟩ := (hσ z).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hn⟩, hr⟩
  · obtain ⟨d, hd, hdc, t, ht, hdt, m, hm, hp⟩ := hn.2 v hv c hc
    obtain ⟨r, hr, hrd, t', ht', hrt, m', hm', hp'⟩ := hn'.2 v hv d hd
    have hrt₁ := P.le_trans hrd hdt
    refine ⟨r, hr, P.le_trans hrd hdc, r, hr, P.le_refl r hr, ?_⟩
    rcases (isOrdinal_omega.mem hm).subset_total (isOrdinal_omega.mem hm') with hmm | hmm
    · exact ⟨m', hm', (hσ _).mpr ⟨v, hv, m', hm', r, hr, rfl, m, hm, m', hm', hmm,
        fun _ h ↦ h, .inr rfl, t, ht, t', ht', hp, hp', hrt₁, hrt⟩⟩
    · exact ⟨m, hm, (hσ _).mpr ⟨v, hv, m, hm, r, hr, rfl, m, hm, m', hm', fun _ h ↦ h, hmm,
        .inl rfl, t, ht, t', ht', hp, hp', hrt₁, hrt⟩⟩
  all_goals
    obtain ⟨v₁, -, n, -, r, -, he, m₁, hm₁, m₂, hm₂, h1, h2, -, t₁, ht₁, t₂, ht₂, h3, h4, h5, h6⟩ :=
      (hσ _).mp hp
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  · exact ⟨m₁, hm₁, h1, t₁, ht₁, h5, h3⟩
  · exact ⟨m₂, hm₂, h2, t₂, ht₂, h6, h4⟩

/-- A filter decides finitely many values of a name at the same time. -/
private theorem exists_follows (hk : GenericIn P N k) (hs : s ∈ natSeqs) (ho : Obeys k h s τ)
    {w : ZFSet.{u}} (hw : w ∈ natSeqs) (hsw : s ⊆ w) (hwh : w ⊆ h) :
    ∃ r ∈ k, Follows P r w s τ := by
  induction hw using finSeqs_induction with
  | h0 =>
    obtain rfl : s = ∅ := hsw.antisymm (ZFSet.empty_subset _)
    exact ⟨_, hk.one, followsOn_refl⟩
  | hs v hv a ha ih =>
    rcases (subset_snoc_iff hs hv ha).mp hsw with rfl | hsv
    · exact ⟨_, hk.one, followsOn_refl⟩
    obtain ⟨r, hr, -, hf⟩ := ih hsv ((subset_snoc _ _).trans hwh)
    obtain ⟨m, hm, hma, t, ht, hp⟩ := ho.2 v hv a ha hsv hwh
    obtain ⟨r', hr', h1, h2⟩ := hk.dir r hr t ht
    refine ⟨r', hr', hsw, fun v' hv' a' ha' hsv' hva ↦ ?_⟩
    rcases (subset_snoc_iff (snoc_mem_finSeqs hv' ha') hv ha).mp hva with he | hva
    · obtain rfl := snoc_left_inj hv' hv ha' ha he
      obtain rfl := snoc_inj hv ha' ha he
      exact ⟨m, hm, hma, t, (hk.sub t ht).1, h2, hp⟩
    obtain ⟨m, hm, hma, t, ht, hrt, hp⟩ := hf v' hv' a' ha' hsv' hva
    exact ⟨m, hm, hma, t, ht, P.le_trans h1 hrt, hp⟩

variable {Q : ForcingPoset M} {L : ZFSet.{u} → ForcingPoset M} {k' : ZFSet.{u}}

/-- A generic filter decides every value of a name. -/
theorem GenericIn.exists_value (hN : Adequate L δ N) (hj : j ∈ δ) (hjN : j ∈ N)
    (hk : GenericIn (L j) N k) (hτ : τ ∈ N) (hn : TotalName (L j) τ) {v : ZFSet.{u}}
    (hv : v ∈ natSeqs) : ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ k, ZFSet.pair (ZFSet.pair v m) t ∈ τ := by
  obtain ⟨T, hT, hT'⟩ := hN.decide j hj hjN τ hτ hn v hv
  obtain ⟨d, hd, hdT⟩ := hk.meets T hT ⟨fun d hd ↦ ((hT' d).mp hd).1, fun p hp ↦ by
    obtain ⟨d, hd, hdp, t, ht, hdt, m, hm, hp⟩ := hn.2 v hv p hp
    exact ⟨d, (hT' d).mpr ⟨hd, m, hm, t, ht, hdt, hp⟩, hdp⟩⟩
  obtain ⟨hdP, m, hm, t, ht, hdt, hp⟩ := (hT' d).mp hdT
  obtain ⟨m', hm', -, t', ht', hdt', hp'⟩ := hN.witness j hj hjN τ hτ hn d hdP (hk.sub d hd).2 v hv
    m hm ⟨m, hm, fun _ h ↦ h, t, ht, hdt, hp⟩
  exact ⟨m', hm', t', hk.upward d hd t' ht' hdt', hp'⟩

/-- The conditions of the next stage that are true for the filter `k` and the real `h`. -/
@[expose] def IsNextFilter (N : Set ZFSet.{u}) (L : ZFSet.{u} → ForcingPoset M)
    (j k h k' : ZFSet.{u}) : Prop :=
  ∀ x, x ∈ k' ↔ x ∈ k ∨ ∃ c ∈ k, ∃ s τ, x = top c j s τ ∧ x ∈ N ∧ x ∈ (L (insert j j)).P ∧
    Obeys k h s τ

/-- The true conditions of the next stage are closed under weaker conditions. -/
private theorem next_upward (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ) (hN : Adequate L δ N)
    (hj : j ∈ δ) (hjN : j ∈ N) (hk : GenericIn (L j) N k)
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h) (hk' : IsNextFilter N L j k h k') :
    ∀ p ∈ k', ∀ q ∈ N, (L (insert j j)).Le p q → q ∈ k' := by
  have hs := succ_stage_mem ho hj
  intro p hp q hq hle
  rcases (hk' p).mp hp with hp | ⟨c, hc, s, τ, rfl, -, hp, hob⟩
  · exact (hk' q).mpr (.inl (hk.upward p hp q hq
      ((hL.le_coherent ho hs (ZFSet.mem_insert _ _) (hk.sub p hp).1).mp hle)))
  obtain ⟨-, hcP, hsF, hτ, hn, h' | ⟨c', hc', s', hs', τ', hτ', hn', rfl, hcc, hf, hr⟩⟩ :=
    (hL.top_le_iff hs).mp hle
  · exact (hk' q).mpr (.inl (hk.upward c hc q hq h'))
  obtain ⟨hcN, h2⟩ := hN.lookup.unpair hq
  obtain ⟨-, h2⟩ := hN.lookup.unpair h2
  obtain ⟨-, hτN⟩ := hN.lookup.unpair h2
  refine (hk' _).mpr (.inr ⟨c', hk.upward c hc c' hcN hcc, s', τ', rfl, hq, hle.mem_right,
    hf.1.trans hob.1, fun v hv a ha hsv hva ↦ ?_⟩)
  have hvaF := snoc_mem_finSeqs hv ha
  have hwit {d} (hd : d ∈ k) (hh : ∃ m ∈ ZFSet.omega.{u}, m ⊆ a ∧ ∃ t ∈ (L j).P, (L j).Le d t ∧
      ZFSet.pair (ZFSet.pair v m) t ∈ τ') : ∃ m ∈ ZFSet.omega.{u}, m ⊆ a ∧ ∃ t ∈ k,
        ZFSet.pair (ZFSet.pair v m) t ∈ τ' := by
    obtain ⟨m, hm, hma, t, ht, hdt, hp⟩ := hN.witness j hj hjN τ' hτN hn' d (hk.sub d hd).1
      (hk.sub d hd).2 v hv a ha hh
    exact ⟨m, hm, hma, t, hk.upward d hd t ht hdt, hp⟩
  have hold (hle : snoc v a ⊆ s) := hwit hc (hf.2 v hv a ha hsv hle)
  rcases stems_linear hh hvaF hsF hva hob.1 with h1 | h1
  · exact hold h1
  rcases (subset_snoc_iff hsF hv ha).mp h1 with h1 | h1
  · exact hold (h1 ▸ fun _ h ↦ h)
  obtain ⟨m, hm, hma, t, ht, hp⟩ := hob.2 v hv a ha h1 hva
  obtain ⟨m', hm', hmm, t', ht', htt, hp'⟩ := hr v hv m hm t (hk.sub t ht).1 hp
  exact hwit ht ⟨m', hm', hmm.trans hma, t', ht', htt, hp'⟩

/-- Two true conditions of the next stage have a common true extension. -/
private theorem next_dir (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ) (hN : Adequate L δ N)
    (hj : j ∈ δ) (hjN : j ∈ N) (hk : GenericIn (L j) N k)
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h) (hk' : IsNextFilter N L j k h k') :
    ∀ p ∈ k', ∀ q ∈ k', ∃ r ∈ k', (L (insert j j)).Le r p ∧ (L (insert j j)).Le r q := by
  have hs := succ_stage_mem ho hj
  have hjs := ZFSet.mem_insert j j
  have key {c s τ q} (hc : c ∈ k) (hpN : top c j s τ ∈ N) (hp : top c j s τ ∈ (L (insert j j)).P)
      (hob : Obeys k h s τ) (hq : q ∈ k) :
      ∃ r ∈ k', (L (insert j j)).Le r (top c j s τ) ∧ (L (insert j j)).Le r q := by
    obtain ⟨r, hr, h1, h2⟩ := hk.dir c hc q hq
    obtain ⟨-, -, hsF, hτ, hn⟩ := hL.of_top_mem hs hp
    have hrP := hk.sub r hr
    exact ⟨top r j s τ, (hk' _).mpr (.inr ⟨r, hr, s, τ, rfl,
      hN.lookup.pair hrP.2 (hN.lookup.unpair hpN).2, hL.top_mem hs hjs hrP.1 hsF hτ hn, hob⟩),
      hL.top_le_top hs hp h1, (hL.top_le_iff hs).mpr ⟨hjs, hrP.1, hsF, hτ, hn, .inl h2⟩⟩
  have key2 {c s τ c' s' τ'} (hc : c ∈ k) (hpN : top c j s τ ∈ N)
      (hp : top c j s τ ∈ (L (insert j j)).P) (hob : Obeys k h s τ) (hc' : c' ∈ k)
      (hqN : top c' j s' τ' ∈ N) (hq : top c' j s' τ' ∈ (L (insert j j)).P)
      (hob' : Obeys k h s' τ') (hss : s ⊆ s') : ∃ r ∈ k',
        (L (insert j j)).Le r (top c j s τ) ∧ (L (insert j j)).Le r (top c' j s' τ') := by
    obtain ⟨-, hcP, hsF, hτ, hn⟩ := hL.of_top_mem hs hp
    obtain ⟨-, hcP', hsF', hτ', hn'⟩ := hL.of_top_mem hs hq
    have hτN := (hN.lookup.unpair (hN.lookup.unpair (hN.lookup.unpair hpN).2).2).2
    have hτN' := (hN.lookup.unpair (hN.lookup.unpair (hN.lookup.unpair hqN).2).2).2
    obtain ⟨σ, hσN, hσ⟩ := hN.meet j hj hjN τ hτN τ' hτN' hn hn'
    obtain ⟨hσn, hr1, hr2⟩ := meet_spec hσ hn hn'
    have hσM := hN.sub σ hσN
    obtain ⟨r₁, hr₁, hf⟩ := exists_follows hk hsF hob hsF' hss hob'.1
    obtain ⟨r₂, hr₂, h1, h2⟩ := hk.dir c hc c' hc'
    obtain ⟨r, hr, h3, h4⟩ := hk.dir r₁ hr₁ r₂ hr₂
    have hrP := hk.sub r hr
    have hf' : Follows (L j) r s' s τ := ⟨hf.1, fun v hv a ha hsv hva ↦ by
      obtain ⟨m, hm, hma, t, ht, hrt, hp⟩ := hf.2 v hv a ha hsv hva
      exact ⟨m, hm, hma, t, ht, (L j).le_trans h3 hrt, hp⟩⟩
    refine ⟨top r j s' σ, (hk' _).mpr (.inr ⟨r, hr, s', σ, rfl, hN.lookup.pair hrP.2
      (hN.lookup.pair hjN (hN.lookup.pair (hN.seq s' hsF') hσN)),
      hL.top_mem hs hjs hrP.1 hsF' hσM hσn, hob'.1, fun v hv a ha hsv hva ↦ ?_⟩),
      (hL.top_le_iff hs).mpr ⟨hjs, hrP.1, hsF', hσM, hσn, .inr ⟨c, hcP, s, hsF, τ, hτ, hn, rfl,
        h4.trans h1, hf', hr1⟩⟩,
      (hL.top_le_iff hs).mpr ⟨hjs, hrP.1, hsF', hσM, hσn, .inr ⟨c', hcP', s', hsF', τ', hτ', hn',
        rfl, h4.trans h2, followsOn_refl, hr2⟩⟩⟩
    obtain ⟨m, hm, hma, t, ht, hp⟩ := hob.2 v hv a ha (hss.trans hsv) hva
    obtain ⟨m', hm', hma', t', ht', hp'⟩ := hob'.2 v hv a ha hsv hva
    obtain ⟨r', hr', h5, h6⟩ := hk.dir t ht t' ht'
    have h7 := (hk.sub t ht).1
    have h8 := (hk.sub t' ht').1
    have h9 := (hk.sub r' hr').1
    rcases (isOrdinal_omega.mem hm).subset_total (isOrdinal_omega.mem hm') with hmm | hmm
    · exact ⟨m', hm', hma', r', hr', (hσ _).mpr ⟨v, hv, m', hm', r', h9, rfl, m, hm, m', hm', hmm,
        fun _ h ↦ h, .inr rfl, t, h7, t', h8, hp, hp', h5, h6⟩⟩
    · exact ⟨m, hm, hma, r', hr', (hσ _).mpr ⟨v, hv, m, hm, r', h9, rfl, m, hm, m', hm',
        fun _ h ↦ h, hmm, .inl rfl, t, h7, t', h8, hp, hp', h5, h6⟩⟩
  intro p hp q hq
  rcases (hk' p).mp hp with hp | ⟨c, hc, s, τ, rfl, hpN, hp, hob⟩
  · rcases (hk' q).mp hq with hq | ⟨c', hc', s', τ', rfl, hqN, hq, hob'⟩
    · obtain ⟨r, hr, h1, h2⟩ := hk.dir p hp q hq
      have hrP := (hk.sub r hr).1
      exact ⟨r, (hk' r).mpr (.inl hr), (hL.le_coherent ho hs hjs hrP).mpr h1,
        (hL.le_coherent ho hs hjs hrP).mpr h2⟩
    obtain ⟨r, hr, h1, h2⟩ := key hc' hqN hq hob' hp
    exact ⟨r, hr, h2, h1⟩
  rcases (hk' q).mp hq with hq | ⟨c', hc', s', τ', rfl, hqN, hq, hob'⟩
  · exact key hc hpN hp hob hq
  have hsF := (hL.of_top_mem hs hp).2.2.1
  have hsF' := (hL.of_top_mem hs hq).2.2.1
  rcases stems_linear hh hsF hsF' hob.1 hob'.1 with hss | hss
  · exact key2 hc hpN hp hob hc' hqN hq hob' hss
  obtain ⟨r, hr, h1, h2⟩ := key2 hc' hqN hq hob' hc hpN hp hob hss
  exact ⟨r, hr, h2, h1⟩

/-- A filter of one stage that is generic over an adequate set `N`, together with a Hechler real
over a model containing the filter, gives a filter of the next stage that is generic over `N`. -/
theorem GenericIn.succ (hL : Layers Q δ L) (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ)
    (hN : Adequate L δ N) (hj : j ∈ δ) (hjN : j ∈ N) (hk : GenericIn (L j) N k) (hMU : M ⊆ U)
    (hkU : k ∈ U) (hNU : ∃ n ∈ U, ∀ x ∈ (L (insert j j)).P, x ∈ n ↔ x ∈ N)
    (hh : IsHechlerReal U h) (hk' : IsNextFilter N L j k h k') :
    GenericIn (L (insert j j)) N k' := by
  have hs := succ_stage_mem ho hj
  have hjs := ZFSet.mem_insert j j
  refine ⟨fun p hp ↦ ?_, ?_, next_upward hL ho hN hj hjN hk hh.func hk',
    next_dir hL ho hN hj hjN hk hh.func hk', fun D hDN hd ↦ ?_⟩
  · rcases (hk' p).mp hp with hp | ⟨c, hc, s, τ, rfl, hpN, hp, hob⟩
    · exact ⟨hL.mono ho hs hjs (hk.sub p hp).1, (hk.sub p hp).2⟩
    exact ⟨hp, hpN⟩
  · rw [hL.one _ hs, ← hL.one j (ZFSet.mem_insert_of_mem _ hj)]
    exact (hk' _).mpr (.inl hk.one)
  obtain ⟨a, haN, b, hbN, S, hS, ht, hS'⟩ := hN.stems j hj hjN D hDN hd
  obtain ⟨n, hnU, hn⟩ := hNU
  have hjU := hMU (trans hδ hj)
  have hDU := hMU (hN.sub D hDN)
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ U := omega_mem
  have hfun : funsIn U natSeqs.{u} ZFSet.omega ∈ U := funsIn_mem hF hw
  -- the Hechler conditions given by the members of `D`
  let E := ZFSet.sep (fun z ↦ ∃ s ∈ natSeqs.{u}, ∃ φ ∈ funsIn U natSeqs.{u} ZFSet.omega.{u},
    z = ZFSet.pair s φ ∧ ∃ c ∈ k, ∃ τ ∈ U, top c j s τ ∈ D ∧ top c j s τ ∈ n ∧
      ∀ v ∈ natSeqs.{u}, ∃ m ∈ ZFSet.omega.{u}, m ⊆ apply φ v ∧ ∃ t ∈ k,
        ZFSet.pair (ZFSet.pair v m) t ∈ τ) (ZFSet.prod natSeqs (funsIn U natSeqs ZFSet.omega))
  have hE : E ∈ U := sep_mem_of_definable (by unfold top; zfdef) (prod_mem hF hfun)
  obtain ⟨s, hsF, φ, hφ, hm, hsh, hdom⟩ := hh.meets E hE fun u hu ψ hψ ↦ by
    obtain ⟨hψU, hψf⟩ := (mem_funsIn hF hw).mp hψ
    obtain ⟨w, hw', c, hc, hcN, hcS, hle⟩ := ht.dense hN.lookup hN.seq haN hbN
      (fun p hp _ E hE hEs hd ↦ hk.below (hN.below j (ZFSet.mem_insert_of_mem _ hj) hjN) hp hE
        hEs hd) ⟨_, hk.one, (hk.sub _ hk.one).2⟩ hψf hu
    obtain ⟨hcP, -, hr⟩ := hS' c w hcS
    obtain ⟨c', hc', τ, hτ, hcc, hcD⟩ := hN.choose j hj hjN D hDN hd.1 c hcP hcN w hw' hr
    obtain ⟨-, hcP', -, hτM, hnτ⟩ := hL.of_top_mem hs (hd.1 hcD)
    have hτU := hMU hτM
    obtain ⟨φ, hφ, hφf, hφv⟩ := exists_selector_of_definable hF hw (M := U)
      (P := fun v n ↦ apply ψ v ⊆ n ∧ ∃ m ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ t ∈ k,
        ZFSet.pair (ZFSet.pair v m) t ∈ τ) (by zfdef) fun v hv ↦ by
          obtain ⟨m, hm, t, ht, hp⟩ := hk.exists_value hN hj hjN hτ hnτ hv
          have hψv := apply_mem_codomain hψf hv
          rcases (isOrdinal_omega.mem hm).subset_total (isOrdinal_omega.mem hψv) with h' | h'
          · exact ⟨_, hψv, fun _ h ↦ h, m, hm, h', t, ht, hp⟩
          exact ⟨m, hm, h', m, hm, fun _ h ↦ h, t, ht, hp⟩
    have hφ' := (mem_funsIn hF hw).mpr ⟨hφ, hφf⟩
    refine ⟨w, hw', φ, hφ', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hw', hφ'⟩, w, hw', φ, hφ',
      rfl, c', hk.upward c hc c' hc' hcc, τ, hτU, hcD, (hn _ (hd.1 hcD)).mpr ?_,
      fun v hv ↦ (hφv v hv).2⟩, hle.1, fun v hv ↦ (hφv v hv).1, hle.2.2⟩
    exact hN.lookup.pair hc' (hN.lookup.pair hjN (hN.lookup.pair (hN.seq w hw') hτ))
  obtain ⟨-, s', -, φ', -, he, c, hc, τ, -, hcD, hcn, hτ⟩ := ZFSet.mem_sep.mp hm
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hcP := hd.1 hcD
  refine ⟨_, (hk' _).mpr (.inr ⟨c, hc, s, τ, rfl, (hn _ hcP).mp hcn, hcP, hsh,
    fun v hv a ha hsv hva ↦ ?_⟩), hcD⟩
  obtain ⟨m, hm, hmφ, t, ht, hp⟩ := hτ v hv
  exact ⟨m, hm, hmφ.trans (hdom v hv a ha hsv hva), t, ht, hp⟩

assert_standard_axioms GenericIn.succ

end TopologyByExample.Forcing.Hechler
