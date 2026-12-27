/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.JointFar.Setting
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# A poset adding free sequences for a family of relations of being far

Let `E` be a directed set of relations of being far. A condition consists of a countable set `s` of
ultrafilters, a countable ordinal `β`, a countable set of marks and a countable set of promises for
relations in `E`. A mark is a relation `R` in `E` together with a countable set `t`. For each mark
some set belonging to all members of `s` outside `t` is far, for `R`, from a set which almost
contains the set with number `β` of the decreasing sequence. A stronger condition may add
ultrafilters which contain the set with number `β`, may raise `β`, and may add marks and promises.
For every promise `(R, f)` of the weaker condition, the pairs `(α, W)` in `f` such that `W` belongs
to all new ultrafilters have to form a promise of the stronger condition.

All relations use the same ultrafilters. So conditions with the same ultrafilters and the same
ordinal are compatible, whatever their marks and promises are.

Each mark also contains a member of the set `Z` of ultrafilters, which plays no role in the order,
and each condition contains the other parameters. So a map which fixes the set of conditions fixes
the parameters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {R f g m p q r s t z W α β ξ M Φ : ZFSet.{u}}

/-! ### Components -/

/-- The set of possible marks. -/
def marks (V : Set ZFSet.{u}) [TransitiveModel V] (E Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod E (ZFSet.prod (supps V) Z)

/-- The set of pairs of a relation and a promise for it. -/
def jproms (V : Set ZFSet.{u}) [TransitiveModel V] (E k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun R f ↦ IsPromise V R k B f) E
    (powersetIn V (ZFSet.prod (aleph1In V) (realsIn V)))

/-- The parameters which do not depend on the relations. -/
def jpars (V : Set ZFSet.{u}) [TransitiveModel V] (k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair k (ZFSet.pair B (realsIn V))

/-- The condition with the given components. -/
def jcond (V : Set ZFSet.{u}) [TransitiveModel V] (k B s β M Φ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair s (ZFSet.pair β (ZFSet.pair M Φ))) (jpars V k B)

/-- The set of marks of a condition. -/
def mar (p : ZFSet.{u}) : ZFSet.{u} := fst (pro p)

/-- The set of promises of a condition. -/
def prm (p : ZFSet.{u}) : ZFSet.{u} := snd (pro p)

@[simp] theorem sup_jcond : sup (jcond V k B s β M Φ) = s := by simp [sup, jcond]
@[simp] theorem ht_jcond : ht (jcond V k B s β M Φ) = β := by simp [ht, jcond]
@[simp] theorem mar_jcond : mar (jcond V k B s β M Φ) = M := by simp [mar, pro, jcond]
@[simp] theorem prm_jcond : prm (jcond V k B s β M Φ) = Φ := by simp [prm, pro, jcond]

/-- For each mark `(R, t)` in `M`, some set belonging to all members of `s` outside `t` is far from
a set almost containing the set with number `β` of the sequence. -/
def MarksApart (V : Set ZFSet.{u}) [TransitiveModel V] (k B s β M : ZFSet.{u}) : Prop :=
  ∀ m ∈ M, ∃ W ∈ realsIn V, ∃ b ∈ realsIn V, Far (fst m) W b ∧
    (∀ ξ ∈ s, ξ ∉ fst (snd m) → In k ξ W) ∧ AlmostSubset (apply B β) b

/-- The set of conditions. -/
def jconds (V : Set ZFSet.{u}) [TransitiveModel V] (E Z k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ MarksApart V k B (sup p) (ht p) (mar p))
    (ZFSet.prod (ZFSet.prod (supps V) (ZFSet.prod (aleph1In V)
      (ZFSet.prod (ctbl V (marks V E Z)) (ctbl V (jproms V E k B))))) {jpars V k B})

/-- The order of the conditions. -/
def JLe (k B q p : ZFSet.{u}) : Prop :=
  sup p ⊆ sup q ∧ ht p ⊆ ht q ∧ (∀ ξ ∈ sup q, ξ ∉ sup p → In k ξ (apply B (ht p))) ∧
    mar p ⊆ mar q ∧ ∀ g ∈ prm p, ZFSet.pair (fst g) (restr k (snd g) (sup q) (sup p)) ∈ prm q

theorem jcond_mem : jcond V k B s β M Φ ∈ jconds V E Z k B ↔ s ∈ supps V ∧ β ∈ aleph1In V ∧
    M ∈ ctbl V (marks V E Z) ∧ Φ ∈ ctbl V (jproms V E k B) ∧ MarksApart V k B s β M := by
  rw [jconds, ZFSet.mem_sep, sup_jcond, ht_jcond, mar_jcond, jcond, ZFSet.pair_mem_prod,
    ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  tauto

theorem eq_jcond (hp : p ∈ jconds V E Z k B) :
    p = jcond V k B (sup p) (ht p) (mar p) (prm p) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨s, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨β, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨M, -, Φ, -, rfl⟩ := ZFSet.mem_prod.mp hw
  obtain rfl := ZFSet.mem_singleton.mp hy
  change jcond V k B s β M Φ = jcond V k B (sup (jcond V k B s β M Φ))
    (ht (jcond V k B s β M Φ)) (mar (jcond V k B s β M Φ)) (prm (jcond V k B s β M Φ))
  rw [sup_jcond, ht_jcond, mar_jcond, prm_jcond]

theorem mem_jconds (hp : p ∈ jconds V E Z k B) : sup p ∈ supps V ∧ ht p ∈ aleph1In V ∧
    mar p ∈ ctbl V (marks V E Z) ∧ prm p ∈ ctbl V (jproms V E k B) ∧
      MarksApart V k B (sup p) (ht p) (mar p) := by
  rw [eq_jcond hp, jcond_mem] at hp
  exact hp

theorem mem_jproms : ZFSet.pair R f ∈ jproms V E k B ↔ R ∈ E ∧ f ∈ V ∧
    f ⊆ ZFSet.prod (aleph1In V) (realsIn V) ∧ IsPromise V R k B f := by
  rw [jproms, pair_mem_pairSep, mem_powersetIn prod_mem', and_assoc]

theorem exists_of_mem_jproms (h : g ∈ jproms V E k B) : ∃ R f, g = ZFSet.pair R f ∧ R ∈ E ∧
    f ∈ V ∧ f ⊆ ZFSet.prod (aleph1In V) (realsIn V) ∧ IsPromise V R k B f := by
  obtain ⟨R, -, f, -, rfl, -⟩ := ZFSet.mem_pairSep.mp h
  exact ⟨R, f, rfl, mem_jproms.mp h⟩

theorem exists_of_mem_marks (h : m ∈ marks V E Z) : ∃ R ∈ E, ∃ t ∈ supps V, ∃ z ∈ Z,
    m = ZFSet.pair R (ZFSet.pair t z) := by
  obtain ⟨R, hR, x, hx, rfl⟩ := ZFSet.mem_prod.mp h
  obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ⟨R, hR, t, ht, z, hz, rfl⟩

theorem mar_mem (hp : p ∈ V) : mar p ∈ V := fst_mem (pro_mem hp)

theorem prm_mem (hp : p ∈ V) : prm p ∈ V := snd_mem (pro_mem hp)

variable {t₁ : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_mar (h : DefTerm V t₁) : DefTerm V fun ρ ↦ mar (t₁ ρ) := defTerm_fst (defTerm_pro h)

theorem defTerm_prm (h : DefTerm V t₁) : DefTerm V fun ρ ↦ prm (t₁ ρ) := defTerm_snd (defTerm_pro h)

namespace JointSetting

variable (S : JointSetting V E Z k B)

include S

/-! ### The set of conditions -/

theorem marks_mem : marks V E Z ∈ V :=
  prod_mem S.rels_mem (prod_mem supps_mem S.ults_mem)

theorem jproms_mem : jproms V E k B ∈ V :=
  pairSep_mem (definable_isPromise S.list_mem S.seq_mem) S.rels_mem (powersetIn_mem prod_mem')

theorem jpars_mem : jpars V k B ∈ V := pair_mem S.list_mem (pair_mem S.seq_mem realsIn_mem)

theorem jconds_mem : jconds V E Z k B ∈ V := by
  have h2 := S.list_mem
  have h3 := S.seq_mem
  refine sep_mem_of_definable ?_ (prod_mem (prod_mem supps_mem (prod_mem aleph1In_mem
    (prod_mem (ctbl_mem S.marks_mem) (ctbl_mem S.jproms_mem)))) (singleton_mem S.jpars_mem))
  unfold MarksApart Far In
  exact .ball' (defTerm_mar (.var 0)) (.bex' (.const realsIn_mem) (.bex' (.const realsIn_mem)
    (.and (.mem' (.pair (.var 1) (.var 0)) (defTerm_fst (.var 2))) (.and
      (.ball' (defTerm_sup (.var 3)) (.imp
        (.not (.mem' (.var 0) (defTerm_fst (defTerm_snd (.var 3)))))
        (.mem' (.pair (.var 0) (.var 2)) (.const h2))))
      (definable2_almostSubset.app (.apply (.const h3) (defTerm_ht (.var 3))) (.var 0))))))

/-! ### The order -/

omit S in
theorem mem_supps (hp : p ∈ jconds V E Z k B) :
    sup p ∈ V ∧ sup p ⊆ aleph1In V ∧ IsCountableIn V (sup p) :=
  (mem_ctbl aleph1In_mem).mp (mem_jconds hp).1

theorem mem_mar (hp : p ∈ jconds V E Z k B) :
    mar p ∈ V ∧ mar p ⊆ marks V E Z ∧ IsCountableIn V (mar p) :=
  (mem_ctbl S.marks_mem).mp (mem_jconds hp).2.2.1

theorem mem_prm (hp : p ∈ jconds V E Z k B) :
    prm p ∈ V ∧ prm p ⊆ jproms V E k B ∧ IsCountableIn V (prm p) :=
  (mem_ctbl S.jproms_mem).mp (mem_jconds hp).2.2.2.1

theorem jle_refl (hp : p ∈ jconds V E Z k B) : JLe k B p p := by
  refine ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim, fun _ h ↦ h, fun g hg ↦ ?_⟩
  obtain ⟨R, f, rfl, -⟩ := exists_of_mem_jproms ((S.mem_prm hp).2.1 hg)
  rwa [restr_self, fst_pair, snd_pair]

theorem definable_jle : Definable2 V (JLe k B) := by
  have h2 := S.list_mem
  have h3 := S.seq_mem
  have h : Definable2 V fun q p : ZFSet.{u} ↦
      ((sup p ⊆ sup q ∧ ht p ⊆ ht q ∧ ∀ ξ ∈ sup q, ξ ∉ sup p →
        ZFSet.pair ξ (apply B (ht p)) ∈ k) ∧
      (∀ m ∈ mar p, m ∈ mar q) ∧
      ∀ g ∈ prm p, ∃ x ∈ V, x = restr k (snd g) (sup q) (sup p) ∧
        ZFSet.pair (fst g) x ∈ prm q) := by
    refine .and ?_ (.and (.ball' (defTerm_mar (.var 1)) (.mem' (.var 0) (defTerm_mar (.var 1))))
      (.ball' (defTerm_prm (.var 1)) (.ex' (.and
        (definable_restr h2 (.var 0) (defTerm_snd (.var 1)) (defTerm_sup (.var 2))
          (defTerm_sup (.var 3)))
        (.mem' (.pair (defTerm_fst (.var 1)) (.var 0)) (defTerm_prm (.var 2)))))))
    zfdef [definable_sup, definable_ht] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ ht_mem
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨⟨h1, h2, h3⟩, h4, h5⟩
    refine ⟨h1, h2, h3, h4, fun g hg ↦ ?_⟩
    obtain ⟨_, -, rfl, h⟩ := h5 g hg
    exact h
  · rintro ⟨h1, h2', h3, h4, h5⟩
    exact ⟨⟨h1, h2', h3⟩, h4, fun g hg ↦ ⟨_, restr_mem h2 (snd_mem (trans (prm_mem (hρ 1)) hg))
      (sup_mem (hρ 0)) (sup_mem (hρ 1)), rfl, h5 g hg⟩⟩

theorem jle_trans (hp : p ∈ jconds V E Z k B) (hq : q ∈ jconds V E Z k B) (h : JLe k B r q)
    (h' : JLe k B q p) : JLe k B r p := by
  refine ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx), fun ξ hξ hp' ↦ ?_,
    fun _ hx ↦ h.2.2.2.1 (h'.2.2.2.1 hx), fun g hg ↦ ?_⟩
  · by_cases hq' : ξ ∈ sup q
    · exact h'.2.2.1 ξ hq' hp'
    · exact S.up (h.2.2.1 ξ hξ hq') (S.seq_reals (mem_jconds hp).2.1)
        (S.seq_le (mem_jconds hq).2.1 h'.2.1 (mem_jconds hp).2.1)
  · have := h.2.2.2.2 _ (h'.2.2.2.2 g hg)
    rwa [fst_pair, snd_pair, restr_restr h'.1 h.1] at this

theorem jle_one (hp : p ∈ jconds V E Z k B) : JLe k B p (jcond V k B ∅ ∅ ∅ ∅) := by
  obtain ⟨R, hR⟩ := S.rels_nonempty
  have T := S.setting R hR
  refine ⟨?_, ?_, fun ξ hξ _ ↦ ?_, ?_, fun g hg ↦ ?_⟩
  · rw [sup_jcond]
    exact ZFSet.empty_subset _
  · rw [ht_jcond]
    exact ZFSet.empty_subset _
  · rw [ht_jcond, T.seq_zero]
    refine (T.ultra ((mem_supps hp).2.1 hξ) omega_reals).resolve_right fun h ↦ ?_
    obtain ⟨n, hn, -⟩ := (T.infinite h).2 _ ZFSet.omega_zero
    exact (mem_co.mp hn).2 (mem_co.mp hn).1
  · rw [mar_jcond]
    exact ZFSet.empty_subset _
  · rw [prm_jcond] at hg
    exact (ZFSet.notMem_empty _ hg).elim

theorem one_mem : jcond V k B ∅ ∅ ∅ ∅ ∈ jconds V E Z k B := by
  have h0 {X : ZFSet.{u}} (hX : X ∈ V) : ∅ ∈ ctbl V X :=
    (mem_ctbl hX).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩
  exact jcond_mem.mpr ⟨h0 aleph1In_mem, omega_subset_aleph1In ZFSet.omega_zero,
    h0 S.marks_mem, h0 S.jproms_mem, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The poset which adds free sequences for all relations in the family. -/
def poset : ForcingPoset V where
  P := jconds V E Z k B
  le := ZFSet.pairSep (JLe k B) (jconds V E Z k B) (jconds V E Z k B)
  one := jcond V k B ∅ ∅ ∅ ∅
  P_mem := S.jconds_mem
  le_mem := pairSep_mem S.definable_jle S.jconds_mem S.jconds_mem
  one_mem := trans S.jconds_mem S.one_mem
  one_mem_P := S.one_mem
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, S.jle_refl hp⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, hq, h₁⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, S.jle_trans hr hq h₁ h₂⟩
  le_one := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, S.one_mem, S.jle_one hp⟩

theorem le_iff : S.poset.Le q p ↔ q ∈ jconds V E Z k B ∧ p ∈ jconds V E Z k B ∧ JLe k B q p :=
  pair_mem_pairSep

/-! ### Changing the second part of a condition -/

/-- The ordinal of a condition can be raised, and promises and marks can be added. -/
theorem extend (hp : p ∈ jconds V E Z k B) (hβ : β ∈ aleph1In V) (h : ht p ⊆ β)
    (hM : M ∈ ctbl V (marks V E Z)) (hΦ : Φ ∈ ctbl V (jproms V E k B))
    (hMa : MarksApart V k B (sup p) β M) :
    jcond V k B (sup p) β (mar p ∪ M) (prm p ∪ Φ) ∈ jconds V E Z k B ∧
      JLe k B (jcond V k B (sup p) β (mar p ∪ M) (prm p ∪ Φ)) p := by
  have hc {X a b : ZFSet.{u}} (hX : X ∈ V) (ha : a ∈ ctbl V X) (hb : b ∈ ctbl V X) :
      a ∪ b ∈ ctbl V X := by
    obtain ⟨h1, h2, h3⟩ := (mem_ctbl hX).mp ha
    obtain ⟨h4, h5, h6⟩ := (mem_ctbl hX).mp hb
    exact (mem_ctbl hX).mpr ⟨union_mem h1 h4, fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h2 ·) (h5 ·),
      isCountableIn_union h1 h4 h3 h6⟩
  obtain ⟨h1, h2, h3, h4, h5⟩ := mem_jconds hp
  refine ⟨jcond_mem.mpr ⟨h1, hβ, hc S.marks_mem h3 hM, hc S.jproms_mem h4 hΦ, fun m hm ↦ ?_⟩,
    by rw [sup_jcond], by rwa [ht_jcond], fun ξ hξ hn ↦ ?_, fun m hm ↦ ?_, fun g hg ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hm with hm | hm
    · obtain ⟨W, hW, b, hb, h6, h7, h8⟩ := h5 m hm
      exact ⟨W, hW, b, hb, h6, h7, (S.seq_le hβ h h2).trans h8 (sub_omega (S.seq_reals hβ))⟩
    · exact hMa m hm
  · rw [sup_jcond] at hξ
    exact (hn hξ).elim
  · rw [mar_jcond]
    exact ZFSet.mem_union.mpr (.inl hm)
  · rw [sup_jcond, prm_jcond]
    exact ZFSet.mem_union.mpr (.inl ((S.jle_refl hp).2.2.2.2 g hg))

end JointSetting

end TopologyByExample.Forcing.FarRelationRows.Joint
