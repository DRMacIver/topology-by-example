/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Promise
public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.FarRelationRows.ToPoints
public import TopologyByExample.Forcing.FarRelationRows.Ultra
public import TopologyByExample.Forcing.SymmetricSystems.FarData
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SequentialModels.FreeTransfer

/-!
# Relations of being far after adding a generic tower

Let `U` be a generic filter for the infinite sets of natural numbers modulo finite sets, let `Q` be
a splitting relation of being far in the ground model with its list of ultrafilters, and suppose
that the relation has no free sequence. The results are the analogues without a tree of those in
`SymmetricSystems.Decide` and `SymmetricSystems.FarData`.

* `UltraList.isFreeSequenceOn`: a criterion for free sequences.
* `exists_close_wide`: if a set `H` of ultrafilters in the extension meets each member of `U`, then
  `H` has a countable subset in the ground model whose closure contains a member of `U`. The
  ultrafilters are listed by an arbitrary set; `exists_close` is the case of a list of length `ω₁`.
* `exists_tower`: under the continuum hypothesis `U` has a decreasing base of length `ω₁`.
* `exists_setting`: the extension satisfies all hypotheses of `PointSetting.totallyProper`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset SymmetricSystems
open CompactPoints (PointSetting Pointed Close)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B C D H J R a b k y ξ : ZFSet.{u}}

/-! ### Free sequences given by ultrafilters -/

/-- A finite family of members of an ultrafilter of the list has a member of the ultrafilter below
it. -/
theorem UltraList.exists_finite (L : UltraList V J k) (hξ : ξ ∈ J) {s : Set ZFSet.{u}}
    (hs : s.Finite) {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ x ∈ s, In k ξ (F x)) :
    ∃ E, In k ξ E ∧ ∀ x ∈ s, E ⊆ F x := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    refine ⟨ZFSet.omega, (L.ultra hξ omega_reals).resolve_right fun h ↦ ?_, fun _ h ↦ h.elim⟩
    obtain ⟨n, hn, -⟩ := (L.infinite h).2 _ ZFSet.omega_zero
    exact (mem_co.mp hn).2 (mem_co.mp hn).1
  | @insert a s _ _ ih =>
    obtain ⟨E, hE, h⟩ := ih fun x hx ↦ hF x (.inr hx)
    refine ⟨E ∩ F a, L.inter hE (hF a (.inl rfl)), fun x hx n hn ↦ ?_⟩
    obtain ⟨hn, hn'⟩ := ZFSet.mem_inter.mp hn
    rcases hx with rfl | hx
    exacts [hn', h x hx hn]

/-- **A criterion for free sequences.** -/
theorem UltraList.isFreeSequenceOn (L : UltraList V J k) {T : Set ZFSet.{u}} {A B : ZFSet.{u}}
    (hA : ZFSet.IsFunc (aleph1In V) (reals V) A) (hB : ZFSet.IsFunc (aleph1In V) (reals V) B)
    (hR : ∀ ξ ∈ aleph1In V, ZFSet.pair (apply A ξ) (apply B ξ) ∈ R)
    (h : ∀ η ∈ aleph1In V, ∃ x ∈ J, ∀ ξ ∈ aleph1In V,
      (ξ ⊆ η → In k x (apply B ξ)) ∧ (η ∈ ξ → In k x (apply A ξ))) :
    IsFreeSequenceOn T (aleph1In V) (reals V) ZFSet.omega R A B := by
  have hp {F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc (aleph1In V) (reals V) F) (hξ : ξ ∈ aleph1In V) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hξ)
  refine ⟨hA, hB, fun ξ hξ a _ b _ ha hb ↦ ?_, fun η hη s _ t _ hs ht hsη htη ↦ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hA) ha,
      ← apply_eq_of_mem (isFunction_of_isFunc hB) hb]
    exact hR ξ hξ
  obtain ⟨x, hx, hxs⟩ := h η hη
  obtain ⟨E, hE, hEs⟩ := L.exists_finite hx (FarRel.finite_of_part hs) (F := apply B) fun ξ hξ ↦
    (hxs ξ (hs.1 hξ)).1 (hsη ξ hξ)
  obtain ⟨E', hE', hEt⟩ := L.exists_finite hx (FarRel.finite_of_part ht) (F := apply A) fun ξ hξ ↦
    (hxs ξ (ht.1 hξ)).2 (htη ξ hξ)
  have hi := L.infinite (L.inter hE hE')
  obtain ⟨n, hn, -⟩ := hi.2 _ ZFSet.omega_zero
  obtain ⟨hnE, hnE'⟩ := ZFSet.mem_inter.mp hn
  exact ⟨n, hi.1 hn, fun ξ hξ ↦ ⟨_, apply_mem_codomain hB (hs.1 hξ), hp hB (hs.1 hξ),
    hEs ξ hξ hnE⟩, fun ξ hξ ↦ ⟨_, apply_mem_codomain hA (ht.1 hξ), hp hA (ht.1 hξ),
      hEt ξ hξ hnE'⟩⟩

/-! ### The dense set -/

/-- The set `b` decides the family given by the relation `D` between ultrafilters and conditions:
no smaller condition puts an ultrafilter containing `b` into the family, or `b` puts into it
countably many ultrafilters whose closure contains `b`. -/
private def Settles (V : Set ZFSet.{u}) [TransitiveModel V] (R J k D b : ZFSet.{u}) : Prop :=
  (∀ q ∈ infs V, AlmostSubset q b → ∀ ξ ∈ J, ZFSet.pair ξ q ∈ D → ZFSet.pair ξ b ∉ k) ∨
    ∃ c ∈ V, c ⊆ J ∧ IsCountableIn V c ∧ (∀ ξ ∈ c, ZFSet.pair ξ b ∈ D) ∧
      ∀ a ∈ infs V, a ⊆ b → ∀ A ∈ reals V, (∀ ξ ∈ c, ZFSet.pair ξ A ∈ k) → ZFSet.pair A a ∉ R

private theorem definable_settles (S : FarRel V R) (L : UltraList V J k) (hJ : J ∈ V)
    (hD : D ∈ V) : Definable1 V (Settles V R J k D) := by
  have h1 := S.rel_mem
  have h2 := L.filt_mem
  have h3 := reals_mem (V := V)
  have h4 := infs_mem (V := V)
  have h5 := definable2_almostSubset (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  unfold Settles IsCountableIn HasInjectionIn IsInjection
  zfdef [h5]

private noncomputable abbrev left (y : ZFSet.{u}) : ZFSet.{u} := fst (fst y)
private noncomputable abbrev right (y : ZFSet.{u}) : ZFSet.{u} := snd (fst y)
private noncomputable abbrev point (y : ZFSet.{u}) : ZFSet.{u} := fst (snd y)
private noncomputable abbrev below (y : ZFSet.{u}) : ZFSet.{u} := snd (snd y)

/-- The states of the recursion. -/
private noncomputable def states (V : Set ZFSet.{u}) [TransitiveModel V] (J : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (reals V) (infs V)) (ZFSet.prod J (infs V))

private theorem states_mem (hJ : J ∈ V) : states V J ∈ V :=
  prod_mem (prod_mem reals_mem infs_mem) (prod_mem hJ infs_mem)

private theorem mem_states (h : y ∈ states V J) :
    left y ∈ reals V ∧ right y ∈ infs V ∧ point y ∈ J ∧ below y ∈ infs V := by
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
  obtain ⟨c, hc, d, hd, rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨e, he, f, hf, rfl⟩ := ZFSet.mem_prod.mp hb
  simp only [left, right, point, below, fst_pair, snd_pair]
  exact ⟨hc, hd, he, hf⟩

/-- One step of the recursion. -/
private def Step (V : Set ZFSet.{u}) [TransitiveModel V] (R J k D b α r y : ZFSet.{u}) : Prop :=
  (ZFSet.pair (left y) (right y) ∈ R ∧ ZFSet.pair (point y) (right y) ∈ k ∧
    ZFSet.pair (point y) (below y) ∈ D ∧ AlmostSubset (below y) (right y) ∧
      AlmostSubset (right y) b) ∧
    ∀ v ∈ α, ∀ z ∈ states V J, ZFSet.pair v z ∈ r →
      ZFSet.pair (point z) (left y) ∈ k ∧ AlmostSubset (right y) (below z)

private theorem definable_step (S : FarRel V R) (L : UltraList V J k) (hJ : J ∈ V) (hD : D ∈ V)
    (hb : b ∈ V) : Definable3 V (Step V R J k D b) := by
  have h5 := definable2_almostSubset (M := V)
  have hl {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ left (ρ n) := defTerm_fst (defTerm_fst (.var n))
  have hr {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ right (ρ n) :=
    defTerm_snd (defTerm_fst (.var n))
  have hp {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ point (ρ n) :=
    defTerm_fst (defTerm_snd (.var n))
  have hq {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ below (ρ n) :=
    defTerm_snd (defTerm_snd (.var n))
  exact .and (.and (.mem' (.pair hl hr) (.const S.rel_mem)) (.and
    (.mem' (.pair hp hr) (.const L.filt_mem)) (.and (.mem' (.pair hp hq) (.const hD))
      (.and (h5.app hq hr) (h5.app hr (.const hb))))))
    (.ball' (.var 0) (.ball' (.const (states_mem hJ)) (.imp
      (.mem' (.pair (.var 1) (.var 0)) (.var 3))
      (.and (.mem' (.pair hp hl) (.const L.filt_mem)) (h5.app hr hq)))))

/-- **Density.** Each condition has a stronger one which settles the family. -/
private theorem exists_settles (S : FarRel V R) (L : UltraList V J k) (hJ : J ∈ V)
    (hF : NoFree V R) (hD : D ∈ V)
    (hDm : ∀ ξ, ∀ q ∈ infs V, ∀ q' ∈ infs V, ZFSet.pair ξ q ∈ D → AlmostSubset q' q →
      ZFSet.pair ξ q' ∈ D) (hb : b ∈ infs V) :
    ∃ q ∈ infs V, AlmostSubset q b ∧ Settles V R J k D q := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hi := infs_mem (V := V)
  have hZ := states_mem (V := V) hJ
  have hs {a} (h : a ∈ infs V) := infs_omega h
  -- the first clause fails
  have hno₁ {a} (ha : a ∈ infs V) (hab : AlmostSubset a b) : ∃ q ∈ infs V, AlmostSubset q a ∧
      ∃ ξ ∈ J, ZFSet.pair ξ q ∈ D ∧ ZFSet.pair ξ a ∈ k := by
    have := hno a ha hab
    unfold Settles at this
    push Not at this
    exact this.1
  -- the second clause fails
  have hno₂ {a c} (ha : a ∈ infs V) (hab : AlmostSubset a b) (hc : c ∈ V) (hcJ : c ⊆ J)
      (hcc : IsCountableIn V c) (hcD : ∀ ξ ∈ c, ZFSet.pair ξ a ∈ D) :
      ∃ a' ∈ infs V, a' ⊆ a ∧ ∃ A ∈ reals V, (∀ ξ ∈ c, ZFSet.pair ξ A ∈ k) ∧
        ZFSet.pair A a' ∈ R := by
    have := hno a ha hab
    unfold Settles at this
    push Not at this
    exact this.2 c hc hcJ hcc hcD
  obtain ⟨q₀, hq₀, -, ξ₀, hξ₀, -⟩ := hno₁ hb (.of_subset fun _ h ↦ h)
  have hy₀ : ZFSet.pair (ZFSet.pair ZFSet.omega q₀) (ZFSet.pair ξ₀ q₀) ∈ states V J :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨omega_reals, hq₀⟩,
      ZFSet.pair_mem_prod.mpr ⟨hξ₀, hq₀⟩⟩
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 hO hZ hy₀
    (definable_step S L hJ hD (trans hi hb)) fun α hα r hr hrf hprev ↦ by
      have hαV := trans h1 hα
      have hrF := isFunction_of_isFunc hrf
      have hrm {v} (hv : v ∈ α) : apply r v ∈ states V J := apply_mem_codomain hrf hv
      have hrp {v} (hv : v ∈ α) : ZFSet.pair v (apply r v) ∈ r :=
        pair_apply_mem hrF ((dom_eq_of_isFunc hrf).symm ▸ hv)
      have hαo := hO.mem hα
      have hdec {v w} (hv : v ∈ α) (hw : w ∈ v) :
          AlmostSubset (below (apply r v)) (below (apply r w)) := by
        have hwα := hαo.isTransitive.mem_trans hw hv
        have := ((hprev v hv).2 w hw _ (hrm hwα) (pair_mem_restrict.mpr ⟨hrp hwα, hw⟩)).2
        exact (hprev v hv).1.2.2.2.1.trans this (hs (mem_states (hrm hv)).2.2.2)
      -- a condition below all earlier ones
      obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable
        (P := fun v q ↦ q = below (apply r v)) hαV hi
        (.eq' (.var 1) (defTerm_snd (defTerm_snd (defTerm_apply hr (.var 0)))))
        fun v hv ↦ ⟨_, (mem_states (hrm hv)).2.2.2, rfl⟩
      obtain ⟨d, hd, hdb, hdr⟩ : ∃ d ∈ infs V, AlmostSubset d b ∧
          ∀ v ∈ α, AlmostSubset d (below (apply r v)) := by
        by_cases hne : ∃ v, v ∈ α
        swap
        · exact ⟨b, hb, .of_subset fun _ h ↦ h, fun v hv ↦ (hne ⟨v, hv⟩).elim⟩
        obtain ⟨v₀, hv₀⟩ := hne
        obtain ⟨d, hd, h⟩ := exists_lower hα hg hgf fun M hM hMα ↦ by
          by_cases hMe : M.Nonempty
          swap
          · exact ⟨b, hb, fun ξ hξ ↦ (hMe ⟨ξ, hξ⟩).elim⟩
          obtain ⟨v, hv, hm⟩ := Set.exists_max_image M ZFSet.rank hM hMe
          refine ⟨_, (mem_states (hrm (hMα hv))).2.2.2, fun w hw ↦ ?_⟩
          rw [hgs w (hMα hw)]
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem (hMα hw)) (hαo.mem (hMα hv)) with
            h | rfl | h
          · exact hdec (hMα hv) h
          · exact .of_subset fun _ h ↦ h
          · exact ((hm w hw).not_gt (ZFSet.rank_lt_of_mem h)).elim
        have h' : ∀ v ∈ α, AlmostSubset d (below (apply r v)) := fun v hv ↦ hgs v hv ▸ h v hv
        have h₀ := mem_states (hrm hv₀)
        exact ⟨d, hd, ((h' v₀ hv₀).trans (hprev v₀ hv₀).1.2.2.2.1 (hs hd)).trans
          (hprev v₀ hv₀).1.2.2.2.2 (hs hd), h'⟩
      -- the countable set of earlier ultrafilters
      obtain ⟨g', hg', hgf', hgs'⟩ := exists_selector_of_definable
        (P := fun v q ↦ q = point (apply r v)) hαV hJ
        (.eq' (.var 1) (defTerm_fst (defTerm_snd (defTerm_apply hr (.var 0)))))
        fun v hv ↦ ⟨_, (mem_states (hrm hv)).2.2.1, rfl⟩
      have hgF' := isFunction_of_isFunc hgf'
      have hgd' := dom_eq_of_isFunc hgf'
      have hran {ξ} : ξ ∈ ran g' ↔ ∃ v ∈ α, ξ = point (apply r v) := by
        rw [mem_ran]
        constructor
        · rintro ⟨v, hv⟩
          have hvα := (ZFSet.pair_mem_prod.mp (hgf'.1 hv)).1
          exact ⟨v, hvα, (apply_eq_of_mem hgF' hv).symm.trans (hgs' v hvα)⟩
        · rintro ⟨v, hv, rfl⟩
          exact ⟨v, hgs' v hv ▸ pair_apply_mem hgF' (hgd'.symm ▸ hv)⟩
      obtain ⟨a, ha, had, A, hA, hAk, hAa⟩ := hno₂ hd hdb (ran_mem hg')
        (fun ξ hξ ↦ by
          obtain ⟨v, hv, rfl⟩ := hran.mp hξ
          exact (mem_states (hrm hv)).2.2.1)
        (isCountableIn_of_hasSurjectionIn (ran_mem hg') hαV ⟨g', hg',
          hgd' ▸ hgF'.isFunc_dom_ran, fun ξ hξ ↦ by
            obtain ⟨v, hv⟩ := mem_ran.mp hξ
            exact ⟨v, (ZFSet.pair_mem_prod.mp (hgf'.1 hv)).1, hv⟩⟩
          (isCountableIn_of_mem_aleph1In hα))
        fun ξ hξ ↦ by
          obtain ⟨v, hv, rfl⟩ := hran.mp hξ
          exact hDm _ _ (mem_states (hrm hv)).2.2.2 _ hd (hprev v hv).1.2.2.1 (hdr v hv)
      have hab : AlmostSubset a b := (AlmostSubset.of_subset had).trans hdb (hs ha)
      obtain ⟨q, hq, hqa, ξ, hξ, hqD, hξa⟩ := hno₁ ha hab
      refine ⟨ZFSet.pair (ZFSet.pair A a) (ZFSet.pair ξ q),
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, ha⟩,
          ZFSet.pair_mem_prod.mpr ⟨hξ, hq⟩⟩, ?_, fun v hv z _ hvz ↦ ?_⟩
      · simp only [left, right, point, below, fst_pair, snd_pair]
        exact ⟨hAa, hξa, hqD, hqa, hab⟩
      · obtain rfl := apply_eq_of_mem hrF hvz
        simp only [left, right, point, below, fst_pair, snd_pair]
        exact ⟨hAk _ (hran.mpr ⟨v, hv, rfl⟩),
          (AlmostSubset.of_subset had).trans (hdr v hv) (hs ha)⟩
  -- the free sequence
  obtain ⟨hfV, hff⟩ := (mem_funsIn h1 hZ).mp hf
  have hfF := isFunction_of_isFunc hff
  have hfm {v} (hv : v ∈ aleph1In V) := mem_states (apply_mem_codomain hff hv)
  have hfn {v w} (hv : v ∈ aleph1In V) (hw : w ∈ v) :=
    have hw' := hO.isTransitive.mem_trans hw hv
    (hstep v hv).2 w hw _ (apply_mem_codomain hff hw') (pair_mem_restrict.mpr
      ⟨pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hw'), hw⟩)
  obtain ⟨F₁, hF₁, hFf₁, hFs₁⟩ := exists_selector_of_definable
    (P := fun v q ↦ q = left (apply f v)) h1 (reals_mem (V := V))
    (.eq' (.var 1) (defTerm_fst (defTerm_fst (defTerm_apply hfV (.var 0)))))
    fun v hv ↦ ⟨_, (hfm hv).1, rfl⟩
  obtain ⟨F₂, hF₂, hFf₂, hFs₂⟩ := exists_selector_of_definable
    (P := fun v q ↦ q = right (apply f v)) h1 (reals_mem (V := V))
    (.eq' (.var 1) (defTerm_snd (defTerm_fst (defTerm_apply hfV (.var 0)))))
    fun v hv ↦ ⟨_, infs_sub (hfm hv).2.1, rfl⟩
  refine hF F₁ hF₁ F₂ hF₂ (L.isFreeSequenceOn hFf₁ hFf₂ (fun ξ hξ ↦ ?_) fun η hη ↦
    ⟨_, (hfm hη).2.2.1, fun ξ hξ ↦ ⟨fun hs' ↦ ?_, fun hηξ ↦ ?_⟩⟩)
  · rw [hFs₁ ξ hξ, hFs₂ ξ hξ]
    exact (hstep ξ hξ).1.1
  · rw [hFs₂ ξ hξ]
    have h5 := (hstep η hη).1.2.1
    rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem hξ) (hO.mem hη) with h | rfl | h
    · refine L.up h5 (infs_sub (hfm hξ).2.1) ?_
      exact (hfn hη h).2.trans (hstep ξ hξ).1.2.2.2.1 (hs (hfm hη).2.1)
    · exact h5
    · exact (ZFSet.mem_irrefl _ (hs' h)).elim
  · rw [hFs₁ ξ hξ]
    exact (hfn hξ hηξ).1

/-! ### Sets of the extension -/

/-- A subset of a set of the ground model is given by a relation of the ground model between
elements and conditions, and the relation is inherited by stronger conditions. -/
theorem exists_monotone_relation (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hJ : J ∈ M.carrier) (hH : H ∈ (M.extend P hG).carrier) :
    ∃ D ∈ M.carrier, (∀ ξ q q', ZFSet.pair ξ q ∈ D → P.Le q' q → ZFSet.pair ξ q' ∈ D) ∧
      ∀ ξ ∈ J, ξ ∈ H ↔ ∃ q ∈ G, ZFSet.pair ξ q ∈ D := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := hH
  have hd : DefinablePred M.carrier fun ρ ↦ ForcesMem P (ρ 0) (check P.one (ρ 1)) σ :=
    Definable3.app (P := fun p x y ↦ ForcesMem P p x y) (definable3_forcesMem P) (.var 0)
      (.app1 ((definable2_check P.one_mem).reindex (fun | 0 => 1 | 1 => 0 | n => n))
        (fun _ ↦ check_mem P.one_mem) (.var 1)) (.const hσ)
  have hle := definable_le P
  have hPm := P.P_mem
  let D := ZFSet.pairSep (fun ξ q ↦ ∃ p ∈ P.P, P.Le q p ∧ ForcesMem P p (check P.one ξ) σ) J P.P
  have hD : D ∈ M.carrier := by
    refine pairSep_mem ?_ hJ hPm
    refine DefinablePred.bex' (.const hPm) (.and (hle.app (.var 2) (.var 0)) ?_)
    exact Definable2.app (P := fun p x ↦ ForcesMem P p (check P.one x) σ) hd (.var 0) (.var 1)
  refine ⟨D, hD, fun ξ q q' h hq ↦ ?_, fun ξ hξ ↦ ?_⟩
  · obtain ⟨hξ, -, p, hp, hqp, h⟩ := pair_mem_sep.mp h
    exact pair_mem_sep.mpr ⟨hξ, hq.mem_left, p, hp, hq.trans hqp, h⟩
  have hξM := trans hJ hξ
  have ht := truth_mem hG (check_mem P.one_mem hξM) hσ (isName_check P.one_mem_P _) hσn
  rw [val_check hG.one_mem] at ht
  rw [ht]
  constructor
  · rintro ⟨p, hp, h⟩
    have hpP := hG.subset hp
    exact ⟨p, hp, pair_mem_sep.mpr ⟨hξ, hpP, p, hpP, P.le_refl _ hpP, h⟩⟩
  · rintro ⟨q, hq, h⟩
    obtain ⟨-, -, p, hp, hqp, h⟩ := pair_mem_sep.mp h
    exact ⟨p, hG.upward hq hp hqp, h⟩

variable (M : CTM.{u}) {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)

include hU

/-- The extension has the same sets of natural numbers. -/
theorem reals_infStage : reals (M.extend _ hU).carrier = reals M.carrier :=
  countablyClosed_powersetIn_omega_eq M _ infPoset_isCountablyClosed hU

/-- The extension has the same countable ordinals. -/
theorem aleph1In_infStage : aleph1In (M.extend _ hU).carrier = aleph1In M.carrier :=
  countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU

/-- **The countable part of a family of ultrafilters.** Suppose that the relation has no free
sequence in the ground model. If in the extension a family `H` of ultrafilters of the ground model
meets each member of the generic filter, then it has a countable subfamily `c` in the ground model
whose closure contains some member of the filter. -/
theorem exists_close_wide (S : FarRel M.carrier R) (L : UltraList M.carrier J k)
    (hJ : J ∈ M.carrier) (hF : NoFree M.carrier R) (hH : H ∈ (M.extend _ hU).carrier) (hHJ : H ⊆ J)
    (h : ∀ b ∈ U, ∃ ξ ∈ H, In k ξ b) :
    ∃ c ∈ M.carrier, c ⊆ H ∧ IsCountableIn M.carrier c ∧ ∃ b ∈ U, ∀ a ∈ infs M.carrier, a ⊆ b →
      ∀ A ∈ reals M.carrier, (∀ ξ ∈ c, In k ξ A) → ¬ Far R A a := by
  obtain ⟨D, hD, hDm, hDH⟩ := exists_monotone_relation M _ hU hJ hH
  have hsub {b} (hb : b ∈ U) : b ∈ infs M.carrier := hU.subset hb
  obtain ⟨b, hb, hbD, -⟩ := hU.meets_definable_denseBelow hU.one_mem
    (definable_settles S L hJ hD) fun q hq _ ↦ by
      obtain ⟨q', hq', hqq, h⟩ := exists_settles S L hJ hF hD (fun ξ q hq q' hq' h hs ↦
        hDm ξ q q' h (infPoset_le.mpr ⟨hq', hq, hs⟩)) hq
      exact ⟨q', hq', infPoset_le.mpr ⟨hq', hq, hqq⟩, h⟩
  rcases hbD with h' | ⟨c, hc, hcJ, hcc, hcD, h'⟩
  · obtain ⟨ξ, hξ, hξb⟩ := h b hb
    obtain ⟨q, hq, hqD⟩ := (hDH ξ (hHJ hξ)).mp hξ
    obtain ⟨r, hr, hrb, hrq⟩ := hU.directed hb hq
    exact (h' r (hsub hr) (infPoset_le.mp hrb).2.2 ξ (hHJ hξ) (hDm ξ q r hqD hrq) hξb).elim
  · exact ⟨c, hc, fun ξ hξ ↦ (hDH ξ (hcJ hξ)).mpr ⟨b, hb, hcD ξ hξ⟩, hcc, b, hb,
      fun a ha hab A hA hAc ↦ h' a ha hab A hA hAc⟩

/-- The countable part of a family of ultrafilters with countable ordinals as numbers. -/
theorem exists_close (Q : Points M.carrier) (hF : NoFree M.carrier Q.R)
    (hH : H ∈ (M.extend _ hU).carrier) (hHJ : H ⊆ aleph1In M.carrier)
    (h : ∀ b ∈ U, ∃ ξ ∈ H, In Q.tab ξ b) :
    ∃ c ∈ M.carrier, c ⊆ H ∧ IsCountableIn M.carrier c ∧ ∃ b ∈ U, Q.InCl c b := by
  obtain ⟨c, hc, hcH, hcc, b, hb, h'⟩ :=
    exists_close_wide M hU (farRel Q) (ultraList Q) aleph1In_mem hF hH hHJ h
  exact ⟨c, hc, hcH, hcc, b, hb, (Q.inCl_iff (hcH.trans hHJ)).mpr
    fun ⟨a, ha, hab, A, hA, hAa, hAc⟩ ↦ h' a ha hab A hA hAc hAa⟩

omit hU in
private theorem inter_sub_left : a ∩ b ⊆ a := fun _ h ↦ (ZFSet.mem_inter.mp h).1

omit hU in
private theorem inter_sub_right : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.mp h).2

/-! ### The tower -/

/-- A countable set of the extension which is contained in the generic filter has a lower bound in
the filter. -/
theorem exists_lower_of_countable (hC : C ∈ (M.extend _ hU).carrier) (hCU : ∀ x ∈ C, x ∈ U)
    (hc : IsCountableIn (M.extend _ hU).carrier C) : ∃ q ∈ U, ∀ x ∈ C, AlmostSubset q x := by
  by_cases hne : ∃ x, x ∈ C
  swap
  · exact ⟨_, hU.one_mem, fun x hx ↦ (hne ⟨x, hx⟩).elim⟩
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hC omega_mem hx₀ hc
  have heF := isFunction_of_isFunc hef
  have hef' : ZFSet.IsFunc ZFSet.omega (infs M.carrier) e := ⟨fun z hz ↦ by
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hU.subset (hCU x hx)⟩, hef.2⟩
  obtain ⟨q, hq, h⟩ := exists_lower_generic M hU omega_mem_aleph1In he hef' fun n hn ↦
    hCU _ (apply_mem_codomain hef hn)
  refine ⟨q, hq, fun x hx ↦ ?_⟩
  obtain ⟨n, hn, h'⟩ := hes x hx
  exact apply_eq_of_mem heF h' ▸ h n hn

/-- **A tower.** Under the continuum hypothesis the generic filter has a decreasing base of length
`ω₁` which starts with the set of all natural numbers. -/
theorem exists_tower (hCH : CHIn M.carrier) : ∃ B ∈ (M.extend _ hU).carrier,
    ZFSet.IsFunc (aleph1In M.carrier) (reals M.carrier) B ∧ apply B ∅ = ZFSet.omega ∧
      (∀ α ∈ aleph1In M.carrier, apply B α ∈ U) ∧
      (∀ α ∈ aleph1In M.carrier, ∀ β ∈ α, AlmostSubset (apply B α) (apply B β)) ∧
        ∀ b ∈ U, ∃ α ∈ aleph1In M.carrier, AlmostSubset (apply B α) b := by
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have h1M := aleph1In_mem (M := M.carrier)
  have hiM := infs_mem (V := M.carrier)
  have hO := isOrdinal_aleph1In (M := M.carrier)
  have h11 := aleph1In_infStage M hU
  obtain ⟨e, heM, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hiM h1M omega_mem_infs
    (hasInjectionIn_trans hiM reals_mem h1M (hasInjectionIn_of_subset hiM infs_sub) hCH)
  have he := hsub heM
  have h1 := hsub h1M
  have hi := hsub hiM
  have hG : genericSet (infPoset M.carrier) U ∈ (M.extend _ hU).carrier :=
    genericSet_mem_genericExtension _ hU.toIsFilter
  have hGm {x} : x ∈ genericSet (infPoset M.carrier) U ↔ x ∈ U := mem_genericSet hU.subset
  set g := genericSet (infPoset M.carrier) U
  have hal := definable2_almostSubset (M := (M.extend _ hU).carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ (M.extend _ hU).carrier := empty_mem _
  have hω : ZFSet.omega.{u} ∈ (M.extend _ hU).carrier := omega_mem
  let St (α r y : ZFSet.{u}) : Prop := y ∈ g ∧ (α = ∅ → y = ZFSet.omega) ∧
    ∀ v ∈ α, ∀ z ∈ infs M.carrier, (ZFSet.pair v z ∈ r → AlmostSubset y z) ∧
      (ZFSet.pair v z ∈ e → z ∈ g → AlmostSubset y z)
  have hSt : Definable3 (M.extend _ hU).carrier St := by
    unfold St
    zfdef [hal]
  -- the values of a function on a countable ordinal
  have him {α f} (hα : α ∈ aleph1In M.carrier) (hf : f ∈ (M.extend _ hU).carrier)
      (hff : ∀ v ∈ α, ∃! z, ZFSet.pair v z ∈ f) : ∃ C ∈ (M.extend _ hU).carrier,
        IsCountableIn (M.extend _ hU).carrier C ∧ ∀ z, z ∈ C ↔ ∃ v ∈ α, ZFSet.pair v z ∈ f := by
    have hm {v z} (h : ZFSet.pair v z ∈ f) : z ∈ (M.extend _ hU).carrier :=
      (comps_mem (trans hf h)).2
    obtain ⟨C, hC, hCc, h⟩ := NoNewReals.exists_countable_image
      (V := (M.extend _ hU).carrier) (P := fun v z ↦ ZFSet.pair v z ∈ f) (by zfdef) (trans h1 hα)
      (isCountableIn_of_mem_aleph1In (h11 ▸ hα)) fun v hv ↦
        let ⟨z, hz, hu⟩ := hff v hv
        ⟨z, ⟨hm hz, hz⟩, fun w hw ↦ hu w hw.2⟩
    exact ⟨C, hC, hCc, fun z ↦ (h z).trans ⟨fun h ↦ h.2, fun h ↦
      ⟨let ⟨_, _, h⟩ := h; hm h, h⟩⟩⟩
  obtain ⟨B, hB, hstep⟩ := exists_ord_seq_of_step h1 hO hi omega_mem_infs hSt
    fun α hα r hr hrf hprev ↦ by
      by_cases hα0 : α = ∅
      · subst hα0
        exact ⟨_, omega_mem_infs, hGm.mpr hU.one_mem, fun _ ↦ rfl,
          fun v hv ↦ (ZFSet.notMem_empty _ hv).elim⟩
      obtain ⟨C₁, hC₁, hc₁, hm₁⟩ := him hα hr hrf.2
      obtain ⟨C₂, hC₂, hc₂, hm₂⟩ := him hα he fun v hv ↦ hef.2 v (hO.isTransitive.mem_trans hv hα)
      obtain ⟨q₁, hq₁, h₁⟩ := exists_lower_of_countable M hU hC₁ (fun z hz ↦ by
        obtain ⟨v, hv, hz⟩ := (hm₁ z).mp hz
        exact apply_eq_of_mem (isFunction_of_isFunc hrf) hz ▸ hGm.mp (hprev v hv).1) hc₁
      have hC₂' : C₂ ∩ g ∈ (M.extend _ hU).carrier := inter_mem hC₂ hG
      obtain ⟨q₂, hq₂, h₂⟩ := exists_lower_of_countable M hU hC₂'
        (fun z hz ↦ hGm.mp (ZFSet.mem_inter.mp hz).2)
        (isCountableIn_of_subset hC₂' hC₂ inter_sub_left hc₂)
      obtain ⟨q, hq, hqq₁, hqq₂⟩ := hU.directed hq₁ hq₂
      have hqi : q ∈ infs M.carrier := hU.subset hq
      refine ⟨q, hqi, hGm.mpr hq, fun h ↦ (hα0 h).elim, fun v hv z _ ↦
        ⟨fun h ↦ ?_, fun h hz ↦ ?_⟩⟩
      · exact (infPoset_le.mp hqq₁).2.2.trans (h₁ z ((hm₁ z).mpr ⟨v, hv, h⟩)) (infs_omega hqi)
      · exact (infPoset_le.mp hqq₂).2.2.trans (h₂ z (ZFSet.mem_inter.mpr
          ⟨(hm₂ z).mpr ⟨v, hv, h⟩, hz⟩)) (infs_omega hqi)
  obtain ⟨hB, hBf⟩ := (mem_funsIn h1 hi).mp hB
  have hBF := isFunction_of_isFunc hBf
  have hBp {α} (hα : α ∈ aleph1In M.carrier) : ZFSet.pair α (apply B α) ∈ B :=
    pair_apply_mem hBF ((dom_eq_of_isFunc hBf).symm ▸ hα)
  refine ⟨B, hB, ⟨fun z hz ↦ ?_, hBf.2⟩,
    (hstep ∅ (omega_subset_aleph1In ZFSet.omega_zero)).2.1 rfl, fun α hα ↦ hGm.mp (hstep α hα).1,
    fun α hα β hβ ↦ ?_, fun b hb ↦ ?_⟩
  · obtain ⟨α, hα, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hBf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, infs_sub hb⟩
  · have hβ' := hO.isTransitive.mem_trans hβ hα
    exact ((hstep α hα).2.2 β hβ _ (apply_mem_codomain hBf hβ')).1
      (pair_mem_restrict.mpr ⟨hBp hβ', hβ⟩)
  · obtain ⟨α, hα, h⟩ := hes b (hU.subset hb)
    have hs := isLimitOrdinal_aleph1In.2.2 α hα
    exact ⟨_, hs, ((hstep _ hs).2.2 α (ZFSet.mem_insert _ _) b (hU.subset hb)).2 h (hGm.mpr hb)⟩

/-! ### The hypotheses of the second poset -/

/-- **The model after adding a generic tower.** Let `Q` be a splitting relation of being far with
its list of ultrafilters in a model of the continuum hypothesis. In the extension by the infinite
sets modulo finite sets there is a decreasing sequence of closed sets of ultrafilters as in the
definition of `PointSetting`, and the hypotheses on it are satisfied if the relation has no free
sequence. -/
theorem exists_setting (hCH : CHIn M.carrier) (Q : Points M.carrier) :
    ∃ I, PointSetting (M.extend _ hU).carrier Q.R Q.tab I ∧ CHIn (M.extend _ hU).carrier ∧
      Pointed (M.extend _ hU).carrier Q.R Q.tab I ∧
      (NoFree (M.extend _ hU).carrier Q.R → Close (M.extend _ hU).carrier Q.R Q.tab I) := by
  have S := farRel Q
  have L := ultraList Q
  obtain ⟨B, hB, hBf, hB0, hBU, hBd, hBb⟩ := exists_tower M hU hCH
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have h1 := aleph1In_infStage M hU
  have hr := reals_infStage M hU
  have hBi {α} (hα : α ∈ aleph1In M.carrier) : apply B α ∈ infs M.carrier := hU.subset (hBU α hα)
  have hUr {b} (hb : b ∈ U) : b ∈ reals M.carrier := infs_sub (hU.subset hb)
  have L' := L.mono hsub hr
  rw [← h1] at L'
  have T : Setting (M.extend _ hU).carrier Q.R Q.tab B := { S.mono_model hsub hr, L' with
    far_empty := S.far_empty Q.split
    seq_mem := hB
    seq_func := by rwa [h1, hr]
    seq_zero := hB0
    seq_infinite := fun hα ↦ (mem_infs.mp (hBi (h1 ▸ hα))).2
    seq_anti := fun hβ hα ↦ hBd _ (h1 ▸ hβ) _ hα }
  refine ⟨_, T.toPointSetting, countablyClosed_preserves_chIn M _ infPoset_isCountablyClosed hU hCH,
    fun ξ hξ ↦ ?_, fun hF H hH hHs hHB ↦ ?_⟩
  · rw [h1] at hξ
    obtain ⟨X, -, b, -, hXf, -, h⟩ := Q.exists_nbhds hU
    obtain ⟨⟨F, hF, h2⟩, hb, h4⟩ := h ξ hξ
    have hX : apply X ξ ∈ reals M.carrier := apply_mem_codomain hXf hξ
    obtain ⟨γ, hγ, h5⟩ := hBb _ hb
    have hbr := hr.symm ▸ hUr hb
    refine ⟨co (apply X ξ), hr.symm ▸ co_mem hX,
      ⟨F, hr.symm ▸ Q.pow_of_mem hξ hF, Q.mem_tab.mpr ⟨hξ, hF⟩, ?_⟩, _, hbr, h4, γ,
      h1.symm ▸ hγ, T.within hbr h5⟩
    rwa [co_co (sub_omega hX)]
  · rw [h1] at hHs
    have hF' : NoFree M.carrier Q.R := fun A hA B hB h ↦ by
      refine hF A (hsub hA) B (hsub hB) ?_
      rw [h1, hr]
      exact h.of_model_subset aleph1In_mem
    obtain ⟨c, hc, hcH, hcc, b, hb, h⟩ := exists_close M hU Q hF' hH hHs fun b hb ↦ by
      obtain ⟨β, hβ, hs⟩ := hBb b hb
      obtain ⟨ξ, hξ, h⟩ := hHB β (h1.symm ▸ hβ)
      exact ⟨ξ, hξ, L.up (at_closedSets.mp h).2.2 (hUr hb) hs⟩
    obtain ⟨β, hβ, hβb⟩ := hBb b hb
    refine ⟨c, hsub hc, hcH, hcc.in_larger_model hsub, β, h1.symm ▸ hβ,
      fun ξ _ hξβ A hA hAc a ha hξa hAa ↦ ?_⟩
    rw [hr] at hA ha
    have hab := inter_reals ha (hUr hb)
    exact h ⟨_, mem_infs.mpr ⟨(mem_reals.mp hab).1, L.infinite (L.inter hξa
      (L.up (at_closedSets.mp hξβ).2.2 (hUr hb) hβb))⟩, inter_sub_right, A, hA,
      S.mono_right hA hab ha inter_sub_left hAa, fun y hy ↦ (Q.mem_tab.mp (hAc y hy)).2⟩

end TopologyByExample.Forcing.FarRelationRows
