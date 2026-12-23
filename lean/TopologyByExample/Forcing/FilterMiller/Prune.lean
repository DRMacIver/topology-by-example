/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.PPoint

/-!
# Pruning a skeleton to decide a member of a P-point

Suppose that every extension of a condition has a further extension which is ready for a property.
A skeleton is then ready at all its nodes. Divide `ω` into intervals such that each interval deals
with all nodes and numbers below it. The P-point contains the union of the intervals with a
fixed index modulo four. Nodes which use only the intervals opposite to these skip the intervals
next to each number in this union, and the property holds for the resulting condition at all
the numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ℕ → Pre → Prop} {p q r : Pre}
  {o s t x z : Finset ℕ} {i : ℕ} {U : ZFSet.{u}}

/-- The elements of a finite set below a number. -/
def initial (s : Finset ℕ) (m : ℕ) : Finset ℕ := s.filter (· < m)

/-- Membership in an initial part. -/
theorem mem_initial {a m : ℕ} : a ∈ initial s m ↔ a ∈ s ∧ a < m := Finset.mem_filter

/-- Initial parts of finite sets are definable. -/
theorem Term.initial {f : (ℕ → ZFSet.{u}) → Finset ℕ} {m : (ℕ → ZFSet.{u}) → ℕ} (hf : Term V f)
    (hm : Term V m) : Term V (fun ρ ↦ initial (f ρ) (m ρ)) :=
  .finset (((Term.finMem (.ofDef (.var 0)) hf.shift).and
    (Term.lt (.ofDef (.var 0)) hm.shift)).of_iff fun _ _ ↦ mem_initial.symm)

/-- An interval of the partition deals with the nodes and numbers below it. -/
structure Deals (A : ℕ → Pre → Prop) (q : Pre) (X : Set ℕ) (j u v : ℕ) : Prop where
  lt : u < v
  window : Window q.Z j u v
  late : ∀ s ∈ q.S, (∀ a ∈ s, a < u) → ∀ i ∈ X, v ≤ i → i ∈ Late A q s
  holds : ∀ s ∈ q.S, (∀ a ∈ s, a < u) → ∀ i < u, i ∈ Late A q s → ∀ t ∈ q.S, Ext s t → t ≠ s →
    (∀ a ∈ t, a ∉ s → v ≤ a) → A i (above t q)

private theorem deals_def {L H : ℕ → Finset ℕ → Prop} {S : Set (Finset ℕ)} {X : Set ℕ}
    (hS : Real V S) (hX : Real V X)
    (hL : DefinablePred V (fun ρ ↦ L (de ℕ (ρ 0)) (de (Finset ℕ) (ρ 1))))
    (hH : DefinablePred V (fun ρ ↦ H (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 0)))) :
    DefinablePred V (fun ρ ↦
      (∀ s ∈ S, (∀ a ∈ s, a < de ℕ (ρ 1)) → ∀ i ∈ X, de ℕ (ρ 2) ≤ i → L i s) ∧
      ∀ s ∈ S, (∀ a ∈ s, a < de ℕ (ρ 1)) → ∀ i < de ℕ (ρ 1), L i s → ∀ t ∈ S, Ext s t → t ≠ s →
        (∀ a ∈ t, a ∉ s → de ℕ (ρ 2) ≤ a) → H i t) := by
  rdef [hL, hH]

/-- A partition of `ω` into intervals which deal with the nodes and numbers below them. -/
theorem exists_partition (hA : Forced V A) (hq : RealP V q) (hbig : Big q.Z) {X : Set ℕ}
    (hX : Real V X) (hXq : ∀ s ∈ q.S, ∃ k, ∀ i ∈ X, k ≤ i → i ∈ Late A q s) :
    ∃ n : ℕ → ℕ, (∀ j, Deals A q X j (n j) (n (j + 1))) ∧ Term V (fun ρ ↦ n (de ℕ (ρ 0))) := by
  have h1 : STerm V (fun ρ ↦ Late A q (de (Finset ℕ) (ρ 0))) := hA.late hq
  have h2 : DefinablePred V (fun ρ ↦ A (de ℕ (ρ 2)) (above (de (Finset ℕ) (ρ 0)) q)) :=
    hA.defn.app_pre (.ofDef (.var 2)) (.above (.ofDef (.var 0)) (.const hq))
  have hS := hq.S
  have hZ : STerm V (fun _ ↦ q.Z) := .const hq.Z
  have hR : DefinablePred V (fun ρ ↦ Deals A q X (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2))) := by
    have h3 : DefinablePred V (fun ρ ↦ A (de ℕ (ρ 1)) (above (de (Finset ℕ) (ρ 0)) q)) :=
      (h2.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
    exact ((Term.lt (.ofDef (.var 1)) (.ofDef (.var 2))).and ((hZ.window (.ofDef (.var 0))
      (.ofDef (.var 1)) (.ofDef (.var 2))).and
      (deals_def (L := fun i s ↦ i ∈ Late A q s) (H := fun i t ↦ A i (above t q)) hS hX h1
        h3))).of_iff fun _ _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩⟩
  obtain ⟨n, -, hn, hnt⟩ := exists_natSeq hR 0 fun j u ↦ by
    have hb {s : Finset ℕ} : (∀ a ∈ s, a < u) ↔ s ∈ (Finset.range u).powerset := by
      simp [Finset.subset_iff]
    have e1 : ∀ᶠ v in atTop, Window q.Z j u v := eventually_atTop.mpr (hbig.exists_window j u)
    have e2 : ∀ᶠ v in atTop, ∀ s ∈ (Finset.range u).powerset, s ∈ q.S → ∀ i ∈ X, v ≤ i →
        i ∈ Late A q s := by
      refine (eventually_all_finset _).mpr fun s _ ↦ ?_
      by_cases hs : s ∈ q.S
      · obtain ⟨k, hk⟩ := hXq s hs
        exact eventually_atTop.mpr ⟨k, fun v hv _ i hi hvi ↦ hk i hi (hv.trans hvi)⟩
      · exact .of_forall fun _ h ↦ (hs h).elim
    have e3 : ∀ᶠ v in atTop, ∀ s ∈ (Finset.range u).powerset, ∀ i ∈ Finset.range u,
        i ∈ Late A q s → ∀ t ∈ q.S, Ext s t → t ≠ s → (∀ a ∈ t, a ∉ s → v ≤ a) →
          A i (above t q) := by
      refine (eventually_all_finset _).mpr fun s _ ↦ (eventually_all_finset _).mpr fun i _ ↦ ?_
      by_cases hi : i ∈ Late A q s
      · obtain ⟨k, hk⟩ := hi
        exact eventually_atTop.mpr ⟨k, fun v hv _ t ht h1 h2 h3 ↦ hk t ht h1 h2
          fun a ha has ↦ hv.trans (h3 a ha has)⟩
      · exact .of_forall fun _ h ↦ (hi h).elim
    obtain ⟨v, h0, h1, h2, h3⟩ := ((eventually_gt_atTop u).and (e1.and (e2.and e3))).exists
    exact ⟨v, h0, h1, fun s hs hsu ↦ h2 s (hb.mp hsu) hs,
      fun s _ hsu i hi ↦ h3 s (hb.mp hsu) i (Finset.mem_range.mpr hi)⟩
  exact ⟨n, hn, hnt⟩

/-- One of four classes of intervals is in the ultrafilter. -/
theorem exists_residue (hu : IsPPointIn V U) {n : ℕ → ℕ} (hn : StrictMono n)
    (hnt : Term V (fun ρ ↦ n (de ℕ (ρ 0)))) :
    ∃ c, st {x | ∃ w, n (4 * w + c) ≤ x ∧ x < n (4 * w + c + 1)} ∈ U := by
  have hr (c : ℕ) : Real V {x | ∃ w, n (4 * w + c) ≤ x ∧ x < n (4 * w + c + 1)} :=
    STerm.real (by rdef [Term.at hnt])
  by_contra! hc
  have h (c : ℕ) := (st_dichotomy hu (hr c)).resolve_left (hc c)
  have h' := st_inter hu (st_inter hu (st_inter hu (h 0) (h 1)) (st_inter hu (h 2) (h 3)))
    (st_tail hu (n 0))
  refine st_ne_empty hu ?_
  convert h'
  refine (Set.eq_empty_of_forall_notMem ?_).symm
  rintro x ⟨⟨⟨h0, h1⟩, h2, h3⟩, hx⟩
  have hj : ∃ j, n j ≤ x ∧ x < n (j + 1) := by
    have hP : ∃ j, x < n j := ⟨x + 1, (Nat.lt_succ_self x).trans_le hn.le_apply⟩
    classical
    have h1 := Nat.find_spec hP
    have h2 : Nat.find hP ≠ 0 := fun h ↦ by
      rw [h] at h1
      exact absurd hx (not_le.mpr h1)
    obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero h2
    exact ⟨j, not_lt.mp (Nat.find_min hP (by omega)), by rwa [hj] at h1⟩
  obtain ⟨j, hj⟩ := hj
  have hjm := Nat.div_add_mod j 4
  have hm := Nat.mod_lt j (show 0 < 4 by omega)
  have key (c : ℕ) (hc : j % 4 = c) : ∃ w, n (4 * w + c) ≤ x ∧ x < n (4 * w + c + 1) :=
    ⟨j / 4, by rw [show 4 * (j / 4) + c = j by omega]; exact hj⟩
  rcases (by omega : j % 4 = 0 ∨ j % 4 = 1 ∨ j % 4 = 2 ∨ j % 4 = 3) with hv | hv | hv | hv
  exacts [h0 (key 0 hv), h1 (key 1 hv), h2 (key 2 hv), h3 (key 3 hv)]

/-- The members and nodes which use only the intervals with index two more than `c` modulo four,
beginning with the index `4 * w₀ + c + 2`. -/
def pruned (q : Pre) (o : Finset ℕ) (n : ℕ → ℕ) (c w₀ : ℕ) : Pre where
  Z := {z ∈ q.Z | ∃ w ≥ w₀, ∀ a ∈ z, n (4 * w + c + 2) ≤ a ∧ a < n (4 * w + c + 3)}
  S := {s ∈ q.S | (∀ a ∈ s, a ∉ o → ∃ w ≥ w₀, n (4 * w + c + 2) ≤ a ∧ a < n (4 * w + c + 3)) ∧
    ∀ l ≥ 4 * w₀ + c + 2, initial s (n l) ∈ q.S}

/-- The pruned pair belongs to the model. -/
theorem pruned_real (hq : RealP V q) {n : ℕ → ℕ} (hnt : Term V (fun ρ ↦ n (de ℕ (ρ 0))))
    (c w₀ : ℕ) : RealP V (pruned q o n c w₀) := by
  refine PTerm.real (P := fun _ ↦ pruned q o n c w₀) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
  have := hq.S
  have := hq.Z
  unfold pruned
  simp only [ge_iff_le]
  pdef [Term.at hnt, Term.initial]

/-- The pruned pair is below the original one. -/
theorem pruned_le (q : Pre) (o : Finset ℕ) (n : ℕ → ℕ) (c w₀ : ℕ) :
    Below' (pruned q o n c w₀) q := ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩

/-- The pruned pair is a condition with the same stem. -/
theorem pruned_cond (hqo : Cond q o) {n : ℕ → ℕ} (hn : StrictMono n)
    (hw : ∀ j, Window q.Z j (n j) (n (j + 1))) {c w₀ : ℕ} (ho : ∀ a ∈ o, a < n (4 * w₀ + c + 2)) :
    Cond (pruned q o n c w₀) o := by
  have hoi {l : ℕ} (hl : l ≥ 4 * w₀ + c + 2) : initial o (n l) = o :=
    Finset.filter_eq_self.mpr fun a ha ↦ (ho a ha).trans_le (hn.monotone hl)
  refine ⟨big_of_windows fun k m ↦ ?_, ⟨hqo.stem, fun a h h' ↦ (h' h).elim, fun l hl ↦ ?_⟩,
    fun s hs ↦ hqo.ext s hs.1, fun s hs z hz hsz ↦ ?_⟩
  · refine ⟨_, 4 * (max w₀ (max k m)) + c + 2, _, _, by omega, ?_, hw _, fun z hz h ↦
      ⟨hz, _, le_max_left _ _, h⟩⟩
    exact (show m ≤ 4 * (max w₀ (max k m)) + c + 2 by omega).trans hn.le_apply
  · rw [hoi hl]
    exact hqo.stem
  · obtain ⟨hz, w, hw, hzw⟩ := hz
    obtain ⟨x, hx, h0, hS⟩ := hqo.step s hs.1 z hz hsz
    refine ⟨x, hx, h0, hS, fun a ha hao ↦ ?_, fun l hl ↦ ?_⟩
    · rcases Finset.mem_union.mp ha with ha | ha
      exacts [hs.2.1 a ha hao, ⟨w, hw, hzw a (hx ha)⟩]
    · obtain ⟨b, hb⟩ := h0
      rcases le_or_gt l (4 * w + c + 2) with h | h
      · have he : initial (s ∪ x) (n l) = initial s (n l) := by
          ext a
          rw [mem_initial, mem_initial, Finset.mem_union]
          refine ⟨fun ⟨h1, h2⟩ ↦ ⟨h1.resolve_right fun h1 ↦ ?_, h2⟩, fun h ↦ ⟨.inl h.1, h.2⟩⟩
          exact absurd (h2.trans_le (hn.monotone h)) (not_lt.mpr (hzw a (hx h1)).1)
        rw [he]
        exact hs.2.2 l hl
      · have he : initial (s ∪ x) (n l) = s ∪ x := by
          refine Finset.filter_eq_self.mpr fun a ha ↦ ?_
          have hl : n (4 * w + c + 3) ≤ n l := hn.monotone h
          rcases Finset.mem_union.mp ha with ha | ha
          · exact ((hsz a ha b (hx hb)).trans (hzw b (hx hb)).2).trans_le hl
          · exact (hzw a (hx ha)).2.trans_le hl
        rw [he]
        exact hS

/-- The property holds for the pruned condition at the numbers in the intervals with index `c`
modulo four. -/
theorem pruned_holds (hA : Forced V A) (hqo : Cond q o) {n : ℕ → ℕ} {X : Set ℕ}
    (hn : ∀ j, Deals A q X j (n j) (n (j + 1))) {c w₀ : ℕ}
    (ho : ∀ a ∈ o, a < n (4 * w₀ + c + 2)) (hi : i ∈ X) {w : ℕ} (hw : w₀ ≤ w)
    (h1 : n (4 * w + c + 4) ≤ i) (h2 : i < n (4 * w + c + 5)) : A i (pruned q o n c w₀) := by
  have hmono : StrictMono n := strictMono_nat_of_lt_succ fun j ↦ (hn j).lt
  refine hA.dense fun r u hr hru hrq ↦ ?_
  obtain ⟨t, ht, b, hbt, hb, hbu⟩ := hru.exists_longer (n (4 * w + c + 3))
  have hot := hqo.ext t (hrq.sub ht).1
  have hsq : initial t (n (4 * w + c + 3)) ∈ q.S := (hrq.sub ht).2.2 _ (by omega)
  have hsu : ∀ a ∈ initial t (n (4 * w + c + 3)), a < n (4 * w + c + 3) :=
    fun a ha ↦ (mem_initial.mp ha).2
  have hge : ∀ a ∈ t, a ∉ initial t (n (4 * w + c + 3)) → n (4 * w + c + 6) ≤ a := by
    intro a ha hna
    have hna : n (4 * w + c + 3) ≤ a := not_lt.mp fun h ↦ hna (mem_initial.mpr ⟨ha, h⟩)
    have hao : a ∉ o := fun h ↦ absurd ((ho a h).trans_le (hmono.monotone (by omega)))
      (not_lt.mpr hna)
    obtain ⟨v, -, hv1, hv2⟩ := (hrq.sub ht).2.1 a ha hao
    have := hmono.lt_iff_lt.mp (hna.trans_lt hv2)
    exact (hmono.monotone (by omega)).trans hv1
  have hst : Ext (initial t (n (4 * w + c + 3))) t := by
    refine ⟨Finset.filter_subset _ _, fun a ha hna c' hc' ↦ ?_⟩
    exact (hsu c' hc').trans_le (not_lt.mp fun h ↦ hna (mem_initial.mpr ⟨ha, h⟩))
  have hne : t ≠ initial t (n (4 * w + c + 3)) := fun h ↦
    absurd (hsu b (h ▸ hbt)) (not_lt.mpr hb)
  have hAt : A i (above t q) := by
    refine (hn (4 * w + c + 5)).holds _ hsq (fun a ha ↦ (hsu a ha).trans (hmono (by omega))) i h2
      ((hn (4 * w + c + 3)).late _ hsq hsu i hi h1) t (hrq.sub ht).1 hst hne hge
  exact ⟨_, t, hr.above t, hru.above ht, above_le t r,
    hA.mono hAt (above_mono (hrq.trans (pruned_le q o n c w₀)) t)⟩

/-- If the conditions which are ready for a property are dense below a condition, then some
extension has the property for all numbers in a member of the P-point. -/
theorem exists_holds (hA : Forced V A) (hu : IsPPointIn V U) (hp : RealP V p) (hpo : Cond p o)
    (h : ∀ r u, RealP V r → Cond r u → Below' r p →
      ∃ d t, RealP V d ∧ Cond d t ∧ Below' d r ∧ Ready U A d) :
    ∃ q t, RealP V q ∧ Cond q t ∧ Below' q p ∧ ∃ X, st X ∈ U ∧ ∀ i ∈ X, A i q := by
  obtain ⟨p', o, hp', hpo', hle, hY⟩ := h p _ hp hpo (.refl p)
  have hD : DefNP V (fun _ d ↦ Ready U A d) :=
    ((hA.ready hu.mem).reindex fun _ ↦ 1).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, hqo, hqp, hqs⟩ := exists_skeleton (𝒳 := fun _ ↦ True) (.prop' _) hD hD
    (fun _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ h ↦ h)
    (fun _ d t hd h hdt ↦ h.mono hA hu hdt (hd.above t) (hdt.above hdt.stem) (above_le t d))
    hp' trivial hpo' fun q s _ hq hqs hqp ↦ by
      obtain ⟨d, t, hd, hdt, hdq, h⟩ := h q s hq hqs (hqp.trans hle)
      exact ⟨d, t, hd, h, hdt, hdq⟩
  have hready : ∀ s ∈ q.S, Ready U A (above s q) := fun s hs ↦ by
    by_cases hso : s = o
    · subst hso
      exact hY.mono hA hu hpo' (hq.above s) (hqo.above hs) ((above_le s q).trans hqp)
    · obtain ⟨d, -, hd, hds, hle⟩ := hqs s hs hso
      exact hd.mono hA hu hds (hq.above s) (hqo.above hs) hle
  obtain ⟨X, hX, hXF⟩ := st_pseudo hu (F := fun s ↦ {i | s ∈ q.S → i ∈ Late A q s}) (by
      have h1 := hA.late hq
      exact (Term.mem (.ofDef (.var 1)) (.const hq.S)).imp h1) fun s ↦ by
    by_cases hs : s ∈ q.S
    · convert (hready s hs).late hA hu hq hqo hs using 2
      ext i
      simp [hs]
    · convert st_tail hu 0 using 2
      ext i
      simp [hs]
  have hXr : Real V X := hu.mem_model hX
  obtain ⟨n, hn, hnt⟩ := exists_partition hA hq hqo.big hXr fun s hs ↦
    let ⟨k, hk⟩ := hXF s; ⟨k, fun i hi hki ↦ hk i hi hki hs⟩
  have hmono : StrictMono n := strictMono_nat_of_lt_succ fun j ↦ (hn j).lt
  obtain ⟨c, hc⟩ := exists_residue hu hmono hnt
  obtain ⟨w₀, hw₀⟩ := exists_bound o
  have ho : ∀ a ∈ o, a < n (4 * w₀ + c + 2) := fun a ha ↦ (hw₀ a ha).trans_le
    ((show w₀ ≤ 4 * w₀ + c + 2 by omega).trans hmono.le_apply)
  refine ⟨pruned q o n c w₀, o, pruned_real hq hnt c w₀, pruned_cond hqo hmono
    (fun j ↦ (hn j).window) ho, ((pruned_le q o n c w₀).trans hqp).trans hle, _,
    st_inter hu (st_inter hu hX hc) (st_tail hu (n (4 * w₀ + c + 4))), ?_⟩
  rintro i ⟨⟨hiX, w, h1, h2⟩, h3⟩
  have := hmono.lt_iff_lt.mp (lt_of_le_of_lt h3 h2)
  obtain ⟨v, rfl⟩ : ∃ v, w = v + 1 := ⟨w - 1, by omega⟩
  exact pruned_holds hA hqo hn ho hiX (w := v) (by omega)
    (by rwa [show 4 * v + c + 4 = 4 * (v + 1) + c by omega])
    (by rwa [show 4 * v + c + 5 = 4 * (v + 1) + c + 1 by omega])

/-- **Decisions along a P-point.** One of two properties which are together dense holds for some
extension at all numbers in a member of the P-point. -/
theorem exists_decided (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B)
    (hu : IsPPointIn V U) (hp : RealP V p) (hpo : Cond p o) :
    ∃ q t, RealP V q ∧ Cond q t ∧ Below' q p ∧ ∃ X, st X ∈ U ∧
      ((∀ i ∈ X, A i q) ∨ ∀ i ∈ X, B i q) := by
  by_cases h : ∀ r u, RealP V r → Cond r u → Below' r p →
      ∃ d t, RealP V d ∧ Cond d t ∧ Below' d r ∧ Ready U A d
  · obtain ⟨q, t, h1, h2, h3, X, hX, h4⟩ := exists_holds hA hu hp hpo h
    exact ⟨q, t, h1, h2, h3, X, hX, .inl h4⟩
  push Not at h
  obtain ⟨r, u, hr, hru, hrp, hn⟩ := h
  obtain ⟨q, t, h1, h2, h3, X, hX, h4⟩ := exists_holds hB hu hr hru fun r' u' hr' hru' hle ↦ by
    obtain ⟨d, hd, hdo, hdr, h⟩ := exists_ready hA hB hAB hu hr' hru'
    exact ⟨d, u', hd, hdo, hdr, h.resolve_left (hn d u' hd hdo (hdr.trans hle))⟩
  exact ⟨q, t, h1, h2, h3.trans hrp, X, hX, .inr h4⟩

end TopologyByExample.Forcing.FilterMiller
