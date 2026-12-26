/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.InfStage

/-!
# Families of ultrafilters after adding a generic filter for the infinite sets

Let `R` be a relation of being far without a free sequence in the ground model, and let `k` list
nonprincipal ultrafilters of the ground model with numbers in an arbitrary set `J`, for example all
of them. Let `U` be a generic filter for the infinite sets of natural numbers modulo finite sets.
If a set `H` of these ultrafilters in the extension meets each member of `U`, then `H` has a
countable subset in the ground model whose closure contains a member of `U`. It follows that each
promise has a bound for all ultrafilters of the list `k`.

The proofs are those of `FarRelationRows.exists_close` and `Setting.exists_bound`, where the
ultrafilters have countable ordinals as numbers.

* `exists_close_wide`: the countable subset.
* `CloseOn.exists_bound`: bounds of promises.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset SymmetricSystems

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B C D H J R a b f k y ξ : ZFSet.{u}}

/-! ### Free sequences given by ultrafilters -/

/-- A finite family of members of an ultrafilter of the list has a member of the ultrafilter below
it. -/
theorem _root_.TopologyByExample.Forcing.FarRelationRows.UltraList.exists_finite
    (L : UltraList V J k) (hξ : ξ ∈ J) {s : Set ZFSet.{u}} (hs : s.Finite)
    {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ x ∈ s, In k ξ (F x)) :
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
theorem _root_.TopologyByExample.Forcing.FarRelationRows.UltraList.isFreeSequenceOn
    (L : UltraList V J k) {T : Set ZFSet.{u}} {A B : ZFSet.{u}}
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

/-! ### Closures -/

/-- Every family of ultrafilters of the list which meets each set of the sequence has a countable
subfamily which is not separated from the infinite subsets of some set of the sequence. -/
@[expose] def CloseOn (V : Set ZFSet.{u}) [TransitiveModel V] (R J k B : ZFSet.{u}) : Prop :=
  ∀ H ∈ V, H ⊆ J → (∀ β ∈ aleph1In V, ∃ ξ ∈ H, In k ξ (apply B β)) →
    ∃ c ∈ V, c ⊆ H ∧ IsCountableIn V c ∧ ∃ β ∈ aleph1In V, ∀ a ∈ reals V, IsInfiniteSubOmega a →
      a ⊆ apply B β → ∀ A ∈ reals V, (∀ ξ ∈ c, In k ξ A) → ¬ Far R A a

/-- **The countable part of a family of ultrafilters.** Suppose that the relation has no free
sequence in the ground model. If in the extension a family `H` of ultrafilters of the ground model
meets each member of the generic filter, then it has a countable subfamily `c` in the ground model
whose closure contains some member of the filter. -/
theorem exists_close_wide (M : CTM.{u}) {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)
    (S : FarRel M.carrier R) (L : UltraList M.carrier J k) (hJ : J ∈ M.carrier)
    (hF : NoFree M.carrier R) (hH : H ∈ (M.extend _ hU).carrier) (hHJ : H ⊆ J)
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

/-! ### Bounds of promises -/

/-- **A promise has a bound.** Each ultrafilter of the list `k` which contains the set with number
`β` is inside many of the sets of the promise. The promise is given by another list `l`. -/
theorem CloseOn.exists_bound {l : ZFSet.{u}} (S : Setting V R l B) (L : UltraList V J k)
    (hJ : J ∈ V) (hC : CloseOn V R J k B) (hfV : f ∈ V) (hf : IsPromise V R l B f) :
    ∃ β ∈ aleph1In V, ∀ ξ ∈ J, In k ξ (apply B β) → Often V (Inside V R k ξ) f := by
  by_contra! hno
  have hP := reals_mem (V := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hin : Definable2 V fun ξ W ↦ Inside V R k ξ W := by
    unfold Inside In Far
    exact .bex' (.const hP) (.and (.mem' (.pair (.var 1) (.var 0)) (.const L.filt_mem))
      (.mem' (.pair (defTerm_co (.var 2)) (.var 0)) (.const S.rel_mem)))
  have hd := definable_often hin
  let H := ZFSet.sep (fun ξ ↦ ¬ Often V (Inside V R k ξ) f) J
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hd]) hJ
  obtain ⟨c, hc, hcH, hcc, β, hβ, h⟩ := hC H hH ZFSet.sep_subset fun β hβ ↦ by
    obtain ⟨ξ, hξ, h, h'⟩ := hno β hβ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h'⟩, h⟩
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hc hcc
    (R := fun ξ γ ↦ ∀ α ∈ aleph1In V, ∀ W ∈ reals V, ZFSet.pair α W ∈ f → Inside V R k ξ W →
      γ ∉ α) (by
        have h1 := aleph1In_mem (M := V)
        zfdef [hin]) fun ξ hξ ↦ by
        have := (ZFSet.mem_sep.mp (hcH hξ)).2
        unfold Often at this
        push Not at this
        exact this
  obtain ⟨ζ, hζ, hγζ, hβζ⟩ := exists_max hγ hβ
  obtain ⟨α, hα, W, hW, hαW, -, hζα⟩ := hf.2 ζ hζ
  obtain ⟨η, hη, hηB, F, hF, hFk, hWF⟩ := hf.1 α hα W hW hαW
  obtain ⟨D, hD, hD1, hD2⟩ := S.between (co_mem hW) hF hWF
  have hαt := (ho.mem hα).isTransitive
  have hηβ : In l η (apply B β) := S.up hηB (S.seq_reals hβ)
    (S.seq_le hα (fun x hx ↦ hαt _ hζα (hβζ hx)) hβ)
  have hBr := S.seq_reals hβ
  refine h _ (inter_reals hF hBr) (S.infinite (S.inter hFk hηβ))
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) _ (co_mem hD) (fun ξ hξ ↦ ?_)
    (S.mono_right (co_mem hD) (inter_reals hF hBr) hF (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hD2)
  refine (L.ultra (ZFSet.sep_subset (hcH hξ)) hD).resolve_left fun hξD ↦ ?_
  obtain ⟨γ', hγ', hb'⟩ := hb ξ hξ
  exact hb' α hα W hW hαW ⟨D, hD, hξD, hD1⟩ (hαt _ hζα (hγζ hγ'))

end TopologyByExample.Forcing.FarRelationRows.Joint
