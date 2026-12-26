/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Adherence
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A generic sequence of closed sets of points which converges to a given ultrafilter

Let `R` be a relation of being far with a countably compact list of points in a transitive model,
and let `z` be an ultrafilter of the model. The conditions of the poset are the countable sets `c`
of points with `z` in the closure of `c`; a condition `d` is stronger than `c` if `d` is contained
in the closure of `c`.

* `descend`: the poset.
* `descend_isCountablyClosed`: if `R` has no free sequence of length `ω₁`, then the poset is
  countably closed.
* `exists_settles`: suppose in addition that no point of the list has the same place as `z`. Then
  for each inherited relation `D` between points and conditions the conditions `b` with one of the
  following properties are dense: no point in the closure of `b` is related to a condition below
  `b`, or `b` is contained in the closure of a countable set of points related to `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k z : ZFSet.{u}}
variable {D N T a b c d f g q w v x α β δ η ξ : ZFSet.{u}}

/-- The set `d` is contained in the closure of the set `c`. -/
@[expose] def CloserLe (V : Set ZFSet.{u}) [TransitiveModel V] (R k d c : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ d, Adh V R k c (In k ξ)

/-- The countable sets of points with `z` in their closures. -/
@[expose] noncomputable def closers (V : Set ZFSet.{u}) [TransitiveModel V]
    (R k z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ Adh V R k c (· ∈ z)) (ctbl V (aleph1In V))

theorem mem_closers : c ∈ closers V R k z ↔
    c ∈ V ∧ c ⊆ aleph1In V ∧ IsCountableIn V c ∧ Adh V R k c (· ∈ z) := by
  rw [closers, ZFSet.mem_sep, mem_ctbl aleph1In_mem, and_assoc, and_assoc]

private theorem empty_countable : IsCountableIn V ∅ := isCountableIn_empty

namespace PointList

variable (S : PointList V R k)

include S

theorem closers_mem (hz : z ∈ V) : closers V R k z ∈ V :=
  sep_mem_of_definable (S.definable_adh_set hz) (ctbl_mem aleph1In_mem)

theorem definable_condLe : Definable2 V (CloserLe V R k) := by
  have h := S.definable_adh
  unfold CloserLe
  exact .ball' (.var 0) (h.app (.var 2) (.var 0))

theorem condLe_refl (hc : c ⊆ aleph1In V) : CloserLe V R k c c :=
  fun _ hξ ↦ S.adh_self (hc hξ) hξ

theorem condLe_of_subset (hc : c ⊆ aleph1In V) (h : d ⊆ c) : CloserLe V R k d c :=
  fun _ hξ ↦ S.adh_self (hc (h hξ)) (h hξ)

theorem condLe_trans (hc : c ⊆ aleph1In V) (h : CloserLe V R k d c) (h' : CloserLe V R k c b) :
    CloserLe V R k d b := fun ξ hξ ↦ S.adh_trans hc h' (h ξ hξ)

/-- A countable dense set of points. -/
@[expose] noncomputable def top : ZFSet.{u} := S.dense.choose

theorem adh_top {P : ZFSet.{u} → Prop} (hP : IsUltra V P) : Adh V R k S.top P :=
  fun A hA h a ha hPa hf ↦ by
    obtain rfl := S.dense.choose_spec.2.2.2 A hA h a ha hf
    obtain ⟨n, hn⟩ := hP.nonempty hPa
    exact ZFSet.notMem_empty _ hn

theorem top_mem (hzu : IsUltra V (· ∈ z)) : S.top ∈ closers V R k z :=
  have h := S.dense.choose_spec
  mem_closers.mpr ⟨h.1, h.2.1, h.2.2.1, S.adh_top hzu⟩

/-- Below each condition there is one such that all points in its closure are deep in countably many
given sets around `z`. -/
theorem exists_below (hF : NoFree V R) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z))
    (hb : b ∈ closers V R k z) (hN : N ∈ V) (hNs : N ⊆ reals V) (hNc : IsCountableIn V N)
    (hNz : ∀ W ∈ N, Around V R z W) : ∃ d ∈ closers V R k z, CloserLe V R k d b ∧
      ∀ ξ ∈ aleph1In V, Adh V R k d (In k ξ) → ∀ W ∈ N, Deep V R k ξ W := by
  have h1 := aleph1In_mem (M := V)
  have hbV := trans (S.closers_mem hz) hb
  obtain ⟨T, hT, hTf, hTs⟩ := exists_selector_of_definable (omega_mem (M := V)) (ctbl_mem h1)
    (P := fun _ c ↦ c = b) (.eq' (.var 1) (.const hbV)) fun _ _ ↦ ⟨b, ZFSet.sep_subset hb, rfl⟩
  obtain ⟨d, hd, hdz, hdT, hdN⟩ := S.exists_lower hF hz hzu omega_mem_aleph1In
    ⟨∅, ZFSet.omega_zero⟩ hT hTf (fun w hw v hv ↦ by
      rw [hTs w hw, hTs v (isOrdinal_omega.isTransitive.mem_trans hv hw)]
      exact S.condLe_refl (mem_closers.mp hb).2.1)
    (fun v hv ↦ by
      rw [hTs v hv]
      exact (mem_closers.mp hb).2.2.2) hN hNs hNc hNz
  have hdb := hdT ∅ ZFSet.omega_zero
  rw [hTs ∅ ZFSet.omega_zero] at hdb
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdz⟩, hdb, hdN⟩

end PointList

/-- **The poset of countable sets of points which have `z` in their closures.** A stronger condition
is contained in the closure of a weaker one. -/
@[expose] noncomputable def descend (S : PointList V R k) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) :
    ForcingPoset V where
  P := closers V R k z
  le := ZFSet.pairSep (CloserLe V R k) (closers V R k z) (closers V R k z)
  one := S.top
  P_mem := S.closers_mem hz
  le_mem := pairSep_mem S.definable_condLe (S.closers_mem hz) (S.closers_mem hz)
  one_mem := (mem_closers.mp (S.top_mem hzu)).1
  one_mem_P := S.top_mem hzu
  le_subset := fun x hx ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun c hc ↦ pair_mem_sep.mpr ⟨hc, hc, S.condLe_refl (mem_closers.mp hc).2.1⟩
  le_trans := fun a b c h h' ↦ by
    obtain ⟨ha, hb, h⟩ := pair_mem_sep.mp h
    obtain ⟨-, hc, h'⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨ha, hc, S.condLe_trans (mem_closers.mp hb).2.1 h h'⟩
  le_one := fun c hc ↦ pair_mem_sep.mpr ⟨hc, S.top_mem hzu, fun _ hξ ↦
    S.adh_top (S.isUltra ((mem_closers.mp hc).2.1 hξ))⟩

variable (S : PointList V R k) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z))

theorem descend_P : (descend S hz hzu).P = closers V R k z := rfl

theorem descend_one : (descend S hz hzu).one = S.top := rfl

theorem descend_le : (descend S hz hzu).Le d c ↔
    d ∈ closers V R k z ∧ c ∈ closers V R k z ∧ CloserLe V R k d c := pair_mem_sep

/-- **The poset is countably closed** if there is no free sequence. -/
theorem descend_isCountablyClosed (hF : NoFree V R) :
    IsCountablyClosedIn V (descend S hz hzu) := by
  refine (isCountablyClosedIn_iff_isSigmaClosed _).mpr fun s hs hsf hd ↦ ?_
  have hm (n : ℕ) : apply s (zfNat n) ∈ closers V R k z :=
    apply_mem_codomain hsf (zfNat_mem_omega n)
  have hle {m n : ℕ} (h : m ≤ n) :
      (descend S hz hzu).Le (apply s (zfNat n)) (apply s (zfNat m)) := by
    induction n, h using Nat.le_induction with
    | base => exact (descend S hz hzu).le_refl _ (hm m)
    | succ n _ ih => exact (descend S hz hzu).le_trans (hd n) ih
  obtain ⟨d, hd, hdz, hdT, -⟩ := S.exists_lower hF hz hzu omega_mem_aleph1In
    ⟨∅, ZFSet.omega_zero⟩ hs ⟨fun x hx ↦ by
      obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hx)
      have hc : c ∈ closers V R k z := hc
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.sep_subset hc⟩, hsf.2⟩ (fun w hw v hv ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hw hv)
        exact ((descend_le S hz hzu).mp (hle (zfNat_mem_iff.mp hv).le)).2.2)
    (fun v hv ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hv
      exact (mem_closers.mp (hm n)).2.2.2) (empty_mem V) (ZFSet.empty_subset _) empty_countable
    fun W hW ↦ (ZFSet.notMem_empty _ hW).elim
  have hd' : d ∈ closers V R k z := ZFSet.mem_sep.mpr ⟨hd, hdz⟩
  exact ⟨d, hd', fun n ↦ (descend_le S hz hzu).mpr ⟨hd', hm n, hdT _ (zfNat_mem_omega n)⟩⟩

/-! ### The dense set -/

/-- The condition `b` decides the set of points given by the relation `D` between points and
conditions: no smaller condition puts a point in the closure of `b` into the set, or `b` puts into
it countably many points whose closure contains `b`. -/
@[expose] def Settles (V : Set ZFSet.{u}) [TransitiveModel V] (R k z D b : ZFSet.{u}) : Prop :=
  (∀ q ∈ closers V R k z, CloserLe V R k q b → ∀ ξ ∈ aleph1In V, ZFSet.pair ξ q ∈ D →
    ¬ Adh V R k b (In k ξ)) ∨
    ∃ c ∈ ctbl V (aleph1In V), (∀ ξ ∈ c, ZFSet.pair ξ b ∈ D) ∧ CloserLe V R k b c

include S in
theorem definable_settles (hz : z ∈ V) (hD : D ∈ V) : Definable1 V (Settles V R k z D) := by
  have h1 := S.definable_adh
  have h2 := S.definable_condLe
  have h3 := S.closers_mem hz
  have h4 := ctbl_mem (V := V) aleph1In_mem
  have h5 := aleph1In_mem (M := V)
  unfold Settles
  refine .or (.ball' (.const h3) (.imp (h2.app (.var 0) (.var 1)) (.ball' (.const h5) (.imp
    (.mem' (.pair (.var 0) (.var 1)) (.const hD)) (.not (h1.app (.var 2) (.var 0)))))))
    (.bex' (.const h4) (.and (.ball' (.var 0) (.mem' (.pair (.var 0) (.var 2)) (.const hD)))
      (h2.app (.var 1) (.var 0))))

include S hz hzu in
/-- **Density.** Each condition has a stronger one which settles the set. -/
theorem exists_settles (hF : NoFree V R)
    (haway : ∀ ξ ∈ aleph1In V, ¬ Adh V R k {ξ} (· ∈ z)) (hD : D ∈ V)
    (hDm : ∀ ξ, ∀ q ∈ closers V R k z, ∀ q' ∈ closers V R k z, ZFSet.pair ξ q ∈ D →
      CloserLe V R k q' q → ZFSet.pair ξ q' ∈ D) (hb : b ∈ closers V R k z) :
    ∃ q ∈ closers V R k z, CloserLe V R k q b ∧ Settles V R k z D q := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hC := S.closers_mem hz
  have hct := ctbl_mem (V := V) h1
  have hle := S.definable_condLe
  have hbV := trans hC hb
  have hs {c} (h : c ∈ closers V R k z) : c ⊆ aleph1In V := (mem_closers.mp h).2.1
  -- the first clause fails
  have hno₁ {a} (ha : a ∈ closers V R k z) (hab : CloserLe V R k a b) :
      ∃ q ∈ closers V R k z, CloserLe V R k q a ∧ ∃ ξ ∈ aleph1In V, ZFSet.pair ξ q ∈ D ∧
        Adh V R k a (In k ξ) := by
    have := hno a ha hab
    unfold Settles at this
    push Not at this
    exact this.1
  -- the second clause fails
  have hno₂ {a c} (ha : a ∈ closers V R k z) (hab : CloserLe V R k a b)
      (hc : c ∈ ctbl V (aleph1In V)) (hcD : ∀ ξ ∈ c, ZFSet.pair ξ a ∈ D) :
      ¬ CloserLe V R k a c := by
    have := hno a ha hab
    unfold Settles at this
    push Not at this
    exact this.2 c hc hcD
  let X := ZFSet.sep (fun x ↦ x ∈ D ∧ CloserLe V R k (snd x) b)
    (ZFSet.prod (aleph1In V) (closers V R k z))
  have hX : X ∈ V := sep_mem_of_definable (P := fun x ↦ x ∈ D ∧ CloserLe V R k (snd x) b)
    (.and (.mem' (.var 0) (.const hD)) (hle.app (defTerm_snd (.var 0)) (.const hbV)))
    (prod_mem h1 hC)
  have hXm {x} (h : x ∈ X) : fst x ∈ aleph1In V ∧ snd x ∈ closers V R k z ∧
      ZFSet.pair (fst x) (snd x) ∈ D ∧ CloserLe V R k (snd x) b := by
    obtain ⟨hx, hxD, hxb⟩ := ZFSet.mem_sep.mp h
    obtain ⟨ξ, hξ, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    rw [fst_pair, snd_pair] at *
    exact ⟨hξ, hq, hxD, hxb⟩
  let Q (x' x : ZFSet.{u}) : Prop := CloserLe V R k (snd x) (snd x') ∧
    Adh V R k (snd x') (In k (fst x))
  have hQ : Definable2 V Q := .and (hle.app (defTerm_snd (.var 1)) (defTerm_snd (.var 0)))
    (S.definable_adh.app (defTerm_snd (.var 0)) (defTerm_fst (.var 1)))
  have hctb {c} (h : c ∈ closers V R k z) : c ∈ ctbl V (aleph1In V) := ZFSet.sep_subset h
  refine S.not_noFree hz hX ?_ (fun x hx ↦ (hXm hx).1) hQ (fun α hα g hg hgf hgq hsep hadh ↦ ?_)
    (fun α hα g hg hgf hgq N hN hNs hNc _ hNz ↦ ?_) hF
  · obtain ⟨q, hq, hqb, ξ, hξ, hξq, -⟩ := hno₁ hb (S.condLe_refl (hs hb))
    exact ⟨ZFSet.pair ξ q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hq⟩, hξq,
      snd_pair ▸ hqb⟩⟩
  · -- the last points of the sequence have a common lower bound
    have hαV := trans h1 hα
    have hαo := isOrdinal_aleph1In.mem hα
    have hgm {v} (hv : v ∈ α) := hXm (apply_mem_codomain hgf hv)
    obtain ⟨hp, hpc⟩ := PointList.pts_countable hg hα
    have hpm {v} (hv : v ∈ α) : fst (apply g v) ∈ pts V g α :=
      ZFSet.mem_sep.mpr ⟨(hgm hv).1, v, hv, trivial, rfl⟩
    have hps : pts V g α ⊆ aleph1In V := ZFSet.sep_subset
    obtain ⟨β₀, hβ₀⟩ : ∃ β, β ∈ α := by
      by_contra! he
      refine S.not_adh_empty hzu (hadh.mono fun η hη ↦ ?_)
      obtain ⟨-, v, hv, -⟩ := ZFSet.mem_sep.mp hη
      exact (he v hv).elim
    obtain ⟨T, hT, hTf, hTs⟩ := exists_selector_of_definable hαV hct
      (P := fun β C ↦ (∀ ξ ∈ C, ∃ v ∈ α, β ∈ v ∧ ξ = fst (apply g v)) ∧
        ∀ v ∈ α, β ∈ v → fst (apply g v) ∈ C)
      (.and (.ball' (.var 1) (.bex' (.const hαV) (.and (.mem' (.var 2) (.var 0))
        (.eq' (.var 1) (defTerm_fst (defTerm_apply hg (.var 0)))))))
        (.ball' (.const hαV) (.imp (.mem' (.var 1) (.var 0))
          (.mem' (defTerm_fst (defTerm_apply hg (.var 0))) (.var 2))))) fun β hβ ↦ by
        obtain ⟨h2, h3⟩ := image_countable (F := fun v ↦ fst (apply g v)) (Q := fun v ↦ β ∈ v)
          (.mem' (.const (trans hαV hβ)) (.var 0))
          (DefinablePred.eq' (.var 0) (defTerm_fst (defTerm_apply hg (.var 1))))
          (fun _ h ↦ fst_mem (apply_mem hg h)) hαV (isCountableIn_of_mem_aleph1In hα) h1
        exact ⟨_, (mem_ctbl h1).mpr ⟨h2, ZFSet.sep_subset, h3⟩,
          fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2,
          fun v hv hβv ↦ ZFSet.mem_sep.mpr ⟨(hgm hv).1, v, hv, hβv, rfl⟩⟩
    have hTsub {β} (hβ : β ∈ α) : apply T β ⊆ aleph1In V :=
      ((mem_ctbl h1).mp (apply_mem_codomain hTf hβ)).2.1
    obtain ⟨d, hd, hdz, hdT, -⟩ := S.exists_lower hF hz hzu hα ⟨β₀, hβ₀⟩ hT hTf
      (fun w hw v hv ↦ S.condLe_of_subset (hTsub (hαo.isTransitive.mem_trans hv hw)) fun ξ hξ ↦ by
        obtain ⟨u, hu, hwu, rfl⟩ := (hTs w hw).1 ξ hξ
        exact (hTs v (hαo.isTransitive.mem_trans hv hw)).2 u hu
          ((hαo.mem hu).isTransitive.mem_trans hv hwu)) (fun β hβ ↦ by
        have h2 : pts V g β ⊆ aleph1In V := ZFSet.sep_subset
        have h3 : ({fst (apply g β)} : ZFSet.{u}) ⊆ aleph1In V := fun η hη ↦
          ZFSet.mem_singleton.mp hη ▸ (hgm hβ).1
        refine ((S.adh_union (c := pts V g β ∪ {fst (apply g β)}) (fun η hη ↦
          (ZFSet.mem_union.mp hη).elim (h2 ·) (h3 ·)) (hTsub hβ) hzu
            (hadh.mono fun η hη ↦ ?_)).resolve_left fun h ↦ ?_)
        · obtain ⟨hη1, v, hv, -, rfl⟩ := ZFSet.mem_sep.mp hη
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hv) (hαo.mem hβ) with h | rfl | h
          · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl
              (ZFSet.mem_sep.mpr ⟨hη1, v, h, trivial, rfl⟩))))
          · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
              (ZFSet.mem_singleton.mpr rfl))))
          · exact ZFSet.mem_union.mpr (.inr ((hTs β hβ).2 v hv h))
        · exact (S.adh_union h2 h3 hzu h).elim (hsep β hβ) (haway _ (hgm hβ).1))
      (empty_mem V) (ZFSet.empty_subset _) empty_countable
      fun W hW ↦ (ZFSet.notMem_empty _ hW).elim
    have hd' : d ∈ closers V R k z := ZFSet.mem_sep.mpr ⟨hd, hdz⟩
    -- the lower bound is below all conditions of the sequence
    have hdg {β} (hβ : β ∈ α) : CloserLe V R k d (snd (apply g β)) :=
      S.condLe_trans (hTsub hβ) (hdT β hβ) fun ξ hξ ↦ by
        obtain ⟨v, hv, hβv, rfl⟩ := (hTs β hβ).1 ξ hξ
        exact (hgq v hv β hβv).2
    refine hno₂ hd' (S.condLe_trans (hs (hgm hβ₀).2.1) (hdg hβ₀) (hgm hβ₀).2.2.2)
      ((mem_ctbl h1).mpr ⟨hp, hps, hpc⟩) (fun ξ hξ ↦ ?_) fun ξ hξ ↦
        (hdT β₀ hβ₀ ξ hξ).mono fun η hη ↦ ?_
    · obtain ⟨-, v, hv, -, rfl⟩ := ZFSet.mem_sep.mp hξ
      exact hDm _ _ (hgm hv).2.1 _ hd' (hgm hv).2.2.1 (hdg hv)
    · obtain ⟨v, hv, -, rfl⟩ := (hTs β₀ hβ₀).1 η hη
      exact hpm hv
  · -- the sequence can be continued
    have hαV := trans h1 hα
    have hαo := isOrdinal_aleph1In.mem hα
    have hgm {v} (hv : v ∈ α) := hXm (apply_mem_codomain hgf hv)
    obtain ⟨d, hd, hdb, hdg, hdN⟩ : ∃ d ∈ closers V R k z, CloserLe V R k d b ∧
        (∀ v ∈ α, CloserLe V R k d (snd (apply g v))) ∧
          ∀ ξ ∈ aleph1In V, Adh V R k d (In k ξ) → ∀ W ∈ N, Deep V R k ξ W := by
      by_cases hne : ∃ v, v ∈ α
      · obtain ⟨T, hT, hTf, hTs⟩ := exists_selector_of_definable hαV hct
          (P := fun v c ↦ c = snd (apply g v)) (.eq' (.var 1) (defTerm_snd
            (defTerm_apply hg (.var 0)))) fun v hv ↦ ⟨_, hctb (hgm hv).2.1, rfl⟩
        obtain ⟨d, hd, hdz, hdT, hdN⟩ := S.exists_lower hF hz hzu hα hne hT hTf
          (fun w hw v hv ↦ by
            rw [hTs w hw, hTs v (hαo.isTransitive.mem_trans hv hw)]
            exact (hgq w hw v hv).1)
          (fun v hv ↦ by
            rw [hTs v hv]
            exact (mem_closers.mp (hgm hv).2.1).2.2.2) hN hNs hNc hNz
        obtain ⟨v₀, hv₀⟩ := hne
        have hdg {v} (hv : v ∈ α) : CloserLe V R k d (snd (apply g v)) := hTs v hv ▸ hdT v hv
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdz⟩, S.condLe_trans (hs (hgm hv₀).2.1) (hdg hv₀)
          (hgm hv₀).2.2.2, fun v hv ↦ hdg hv, hdN⟩
      · obtain ⟨d, hd, hdb, hdN⟩ := S.exists_below hF hz hzu hb hN hNs hNc hNz
        exact ⟨d, hd, hdb, fun v hv ↦ (hne ⟨v, hv⟩).elim, hdN⟩
    obtain ⟨q, hq, hqd, ξ, hξ, hξq, hξd⟩ := hno₁ hd hdb
    refine ⟨ZFSet.pair ξ q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hq⟩, hξq,
      snd_pair ▸ S.condLe_trans (hs hd) hqd hdb⟩, fun v hv ↦ ?_, ?_⟩
    · change CloserLe _ _ _ (snd _) _ ∧ Adh _ _ _ _ (In k (fst _))
      rw [fst_pair, snd_pair]
      exact ⟨S.condLe_trans (hs hd) hqd (hdg v hv), S.adh_trans (hs hd) (hdg v hv) hξd⟩
    · rw [fst_pair]
      exact hdN ξ hξ hξd

end TopologyByExample.Forcing.CompactPoints
