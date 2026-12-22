/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Advance
public import TopologyByExample.Forcing.PartitionQSet.Tables
public import TopologyByExample.Forcing.PartitionTight.Relations
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Lists of coding conditions

A sequence of coding conditions is given by one set of pairs. We show that every sequence in a
countable elementary submodel is part of a sequence in the submodel which is closed under certain
extensions. The relations between the members of such sequences are arithmetical in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing
  ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}

/-- A relation between four numbers which is given by a bounded formula is arithmetical. -/
theorem ar_four (h : ArithModel V θ N) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : ∀ i j k l, BDef N fun ρ ↦ R (ρ i) (ρ j) (ρ k) (ρ l)) {α : Type*} [Primcodable α]
    {f₁ f₂ f₃ f₄ : α → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂) (h₃ : Primrec f₃)
    (h₄ : Primrec f₄) :
    Ar (reals N) fun a ↦ R (zfNat (f₁ a)) (zfNat (f₂ a)) (zfNat (f₃ a)) (zfNat (f₄ a)) := by
  have hne := h.nonempty
  have hω := h.omega
  have h𝒩 := h.arithClosed
  obtain ⟨K, hK, hKd⟩ := h.exists_rel (E := fun x a b c d ↦ encode x = encode
    (((encode a, encode b), encode c), encode d)) (by arith h𝒩)
  have h1 := h.ar (R := fun x ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
    ∃ c ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u}, K x a b c d ∧ R a b c d)
    (by bdef hne [hKd _ _ _ _ _ (.var hne 4) (.var hne 3) (.var hne 2) (.var hne 1) (.var hne 0),
      hR _ _ _ _]) fun x ↦ Iff.rfl
  refine Ar.of_iff (Ar.comp h𝒩 h1 (f := fun a ↦ Denumerable.ofNat (List ℕ)
    (encode (((f₁ a, f₂ a), f₃ a), f₄ a))) ((Primrec.ofNat _).comp (Primrec.encode.comp
      (Primrec.pair (Primrec.pair (Primrec.pair h₁ h₂) h₃) h₄)))) fun a ↦ ?_
  simp only [exists_node, hK]
  rw [show (encode (Denumerable.ofNat (List ℕ) (encode (((f₁ a, f₂ a), f₃ a), f₄ a))) : ℕ) = _
    from Denumerable.encode_ofNat _]
  simp only [encode_inj, Prod.mk.injEq]
  constructor
  · rintro ⟨a, b, c, d, ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h⟩
    rw [h1, h2, h3, h4]
    exact h
  · intro h
    obtain ⟨a₁, e₁⟩ := exists_encode (f₁ a)
    obtain ⟨a₂, e₂⟩ := exists_encode (f₂ a)
    obtain ⟨a₃, e₃⟩ := exists_encode (f₃ a)
    obtain ⟨a₄, e₄⟩ := exists_encode (f₄ a)
    refine ⟨a₁, a₂, a₃, a₄, ⟨⟨⟨e₁.symm, e₂.symm⟩, e₃.symm⟩, e₄.symm⟩, ?_⟩
    rw [nd, nd, nd, nd, e₁, e₂, e₃, e₄]
    exact h

/-- The condition with number `a` in the sequence `g`. -/
def cond (g : ZFSet.{u}) (a : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ZFSet.pair (zfNat a) s ∈ g) rndBinSeqs

/-- The function given by `r` is defined at almost all numbers in the row `l` of `A`. -/
def Alm (A e l r : ZFSet.{u}) : Prop :=
  ∃ K ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, k ∉ K → ZFSet.pair l k ∈ A → ¬ Free e r k

/-- The table of the pairs in `U` which moreover have a node in the table `T`, whose initial segment
of length `n` has a code up to `c`. -/
def both (P U T : ZFSet.{u}) (n c : ℕ) : ZFSet.{u} := U ∩ shade P T [] n c

/-- The condition `r'` extends `r` without values on `F` and decides that `u` belongs to the table;
it is defined almost everywhere on a row. -/
structure Reach (P A e U T l r : ZFSet.{u}) (F : List ℕ) (u : Node) (n c : ℕ) (r' : ZFSet.{u}) :
    Prop where
  /-- The condition `r'` extends `r`. -/
  sub : r' ⊆ r
  /-- The condition `r'` has no values on `F`. -/
  off : Off e r' F
  /-- The condition `r'` decides that `u` belongs to the table. -/
  dcd : Dcd e P (both P U T n c) r' F u
  /-- The condition `r'` is defined almost everywhere on the row `l`. -/
  alm : Alm A e l r'

/-- The sequence `g` of conditions contains the sequence `g₀` and is closed under extensions. -/
structure Closed (P A e U T l g₀ g : ZFSet.{u}) : Prop where
  /-- All members of the sequence are conditions. -/
  mem : ∀ a, cond g a ∈ P
  /-- The sequence contains `g₀`. -/
  old : ∀ a, ∃ a', cond g a' = cond g₀ a
  /-- If a member of the sequence has a suitable extension, then there is one in the sequence. -/
  ext : ∀ a F u n c, (∃ r ∈ P, Reach P A e U T l (cond g a) F u n c r) →
    ∃ a', Reach P A e U T l (cond g a) F u n c (cond g a')

/-- The relation `Under` is arithmetical. -/
theorem ar_under {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {α : Type*} [Primcodable α] {n : α → ℕ}
    {v u : α → Node} (hn : Primrec n) (hv : Primrec v) (hu : Primrec u) :
    Ar 𝒩 fun a ↦ Under (n a) (v a) (u a) := by
  have h0 : Primrec fun q : ((α × ℕ) × ℕ) × ℕ ↦ q.1.1.1 := Primrec.fst.comp (Primrec.fst.comp .fst)
  refine Ar.of_iff (R := fun a ↦ (v a).length = (u a).length ∧ ∀ j x y, n a ≤ j →
    (v a)[j]? = some x → (u a)[j]? = some y → Part x y) ?_ fun _ ↦ Iff.rfl
  have h2 : Ar 𝒩 fun q : ((α × ℕ) × ℕ) × ℕ ↦ Part q.1.2 q.2 :=
    ar_comp₂ h𝒩 (ar_part h𝒩) (Primrec.snd.comp .fst) .snd
  exact .and h𝒩 (.eq h𝒩 (Primrec.list_length.comp hv) (Primrec.list_length.comp hu))
    (.all h𝒩 (.all h𝒩 (.all h𝒩 (.imp h𝒩 (.le h𝒩 (hn.comp h0) (Primrec.snd.comp
      (Primrec.fst.comp .fst))) (.imp h𝒩 (.eq h𝒩 (Primrec.list_getElem?.comp (hv.comp h0)
        (Primrec.snd.comp (Primrec.fst.comp .fst))) (Primrec.option_some.comp
          (Primrec.snd.comp .fst))) (.imp h𝒩 (.eq h𝒩 (Primrec.list_getElem?.comp (hu.comp h0)
            (Primrec.snd.comp (Primrec.fst.comp .fst))) (Primrec.option_some.comp .snd))
              h2))))))

/-- Properties of the initial segment of a given length are arithmetical. -/
theorem ar_take {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {α : Type*} [Primcodable α] {n : α → ℕ}
    {v : α → Node} {R : α → Node → Prop} (hn : Primrec n) (hv : Primrec v)
    (hR : Ar 𝒩 fun q : α × Node ↦ R q.1 q.2) : Ar 𝒩 fun a ↦ R a ((v a).take (n a)) := by
  refine Ar.of_iff (R := fun a ↦ ∃ t : Node, (t <+: v a ∧ t.length = min (n a) (v a).length) ∧
    R a t) (.ex h𝒩 (.and h𝒩 (.and h𝒩 (.listPrefix h𝒩 .snd (hv.comp .fst))
      (.eq h𝒩 (Primrec.list_length.comp .snd) (Primrec.nat_min.comp (hn.comp .fst)
        (Primrec.list_length.comp (hv.comp .fst))))) hR)) fun a ↦ ⟨?_, fun h ↦
          ⟨_, ⟨List.take_prefix _ _, List.length_take⟩, h⟩⟩
  rintro ⟨t, ⟨h2, h3⟩, h4⟩
  rw [← List.length_take] at h3
  rwa [← (List.prefix_of_prefix_length_le h2 (List.take_prefix _ _) h3.le).eq_of_length h3]

/-- The relation between the nodes `v` and `u` in the definition of the tables, with parameters
given by a list. -/
theorem ar_root {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 fun p : Node5 ↦
    Under (p.2.2.1.getD 0 0) p.1 p.2.1 ∧
      encode (p.1.take (p.2.2.1.getD 0 0)) ≤ p.2.2.1.getD 1 0 := by
  have hq : Primrec fun p : Node5 ↦ p.2.2.1 := Primrec.fst.comp (Primrec.snd.comp .snd)
  have hn : Primrec fun p : Node5 ↦ p.2.2.1.getD 0 0 := (Primrec.list_getD 0).comp hq (.const 0)
  have hc : Primrec fun p : Node5 ↦ p.2.2.1.getD 1 0 := (Primrec.list_getD 0).comp hq (.const 1)
  exact (ar_under h𝒩 hn .fst (Primrec.fst.comp .snd)).and h𝒩
    (ar_take h𝒩 (R := fun p t ↦ encode t ≤ p.2.2.1.getD 1 0) hn .fst
      (.le h𝒩 (Primrec.encode.comp .snd) (hc.comp .fst)))

section Formulas

variable {P A e U T l g g₀ r r' s : ZFSet.{u}}

/-- The submodel contains the parameters. -/
structure Params (N P A e : ZFSet.{u}) : Prop where
  /-- The set of conditions belongs to the submodel. -/
  carrier : P ∈ N
  /-- The almost disjoint family belongs to the submodel. -/
  rows : A ∈ N
  /-- The code for pairs belongs to the submodel. -/
  code : e ∈ N
  /-- The set of finite sequences belongs to the submodel. -/
  seqs : rndBinSeqs ∈ N
  /-- The conditions are sets of finite sequences. -/
  sub : ∀ r ∈ P, r ⊆ rndBinSeqs

/-- The set `r` is the member of `g` with number `a`. -/
def IsCond (g a r : ZFSet.{u}) : Prop := ∀ s ∈ rndBinSeqs.{u}, s ∈ r ↔ ZFSet.pair a s ∈ g

/-- The predicate describes the members of the sequence. -/
theorem isCond_iff (hr : r ⊆ rndBinSeqs) {a : ℕ} : IsCond g (zfNat a) r ↔ r = cond g a := by
  constructor
  · intro h
    ext s
    rw [cond, ZFSet.mem_sep]
    exact ⟨fun hs ↦ ⟨hr hs, (h s (hr hs)).mp hs⟩, fun hs ↦ (h s hs.1).mpr hs.2⟩
  · rintro rfl s hs
    rw [cond, ZFSet.mem_sep, and_iff_right hs]

variable (h : ArithModel V θ N) (hP : Params N P A e)

include h hP

/-- Being free is given by a bounded formula. -/
theorem bdef_free (i j : ℕ) : BDef N fun ρ ↦ Free e (ρ i) (ρ j) := by
  have hne := h.nonempty
  have h1 := hP.seqs
  have h2 := hP.code
  have h3 := h.nat 2
  unfold Free Has
  bdef hne

/-- Being a member of a sequence is given by a bounded formula. -/
theorem bdef_isCond {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : BTerm N t) (i j : ℕ) :
    BDef N fun ρ ↦ IsCond (t ρ) (ρ i) (ρ j) := by
  have hne := h.nonempty
  have h1 := hP.seqs
  refine BDef.of_iff (P := fun ρ ↦ (∀ s ∈ rndBinSeqs.{u}, s ∈ ρ j → ZFSet.pair (ρ i) s ∈ t ρ) ∧
    ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair (ρ i) s ∈ t ρ → s ∈ ρ j) (by bdef hne [ht.shift]) fun ρ ↦ ?_
  exact ⟨fun h s hs ↦ ⟨h.1 s hs, h.2 s hs⟩,
    fun h ↦ ⟨fun s hs ↦ (h s hs).mp, fun s hs ↦ (h s hs).mpr⟩⟩

/-- Being defined almost everywhere on a row is given by a bounded formula. -/
theorem bdef_alm (hl : l ∈ N) (i : ℕ) : BDef N fun ρ ↦ Alm A e l (ρ i) := by
  have hne := h.nonempty
  have hω := h.omega
  have h1 := hP.rows
  unfold Alm
  bdef hne [bdef_free h hP _ _]

/-- The decision of a node in a table is given by a bounded formula. -/
theorem exists_dcd (hU : U ∈ N) (hT : T ∈ N) :
    ∃ D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ r (F : List ℕ) (u q : Node), D r (nd F) (nd u) (nd q) ↔
        Dcd e P (both P U T (q.getD 0 0) (q.getD 1 0)) r F u) ∧
      ∀ i j k l, BDef N fun ρ ↦ D (ρ i) (ρ j) (ρ k) (ρ l) := by
  have hne := h.nonempty
  have hω := h.omega
  have h𝒩 := h.arithClosed
  have h1 := hP.carrier
  obtain ⟨I, hI, hId⟩ := h.exists_rel (E := fun k F _ _ _ ↦ encode k ∈ F) (by arith h𝒩)
  obtain ⟨J, hJ, hJd⟩ := h.exists_rel (E := fun v u q _ _ ↦ Under (q.getD 0 0) v u ∧
    encode (v.take (q.getD 0 0)) ≤ q.getD 1 0) (ar_root h𝒩)
  refine ⟨fun r F u q ↦ ∀ s ∈ P, (∀ z ∈ s, z ∈ r) → (∀ k ∈ ZFSet.omega.{u}, I k F F F F →
    ¬ Free e s k) → ZFSet.pair s u ∈ U ∧ ∃ v ∈ ZFSet.omega.{u}, J v u q q q ∧
      ZFSet.pair s v ∈ T, fun r F u q ↦ ?_, fun i j k l ↦ ?_⟩
  · refine forall₂_congr fun s hs ↦ imp_congr Iff.rfl (imp_congr ?_ ?_)
    · simp only [forall_node, hI]
      constructor
      · intro h k hk
        obtain ⟨w, rfl⟩ := exists_encode k
        exact h w hk
      · exact fun h w hw ↦ h _ hw
    · simp only [exists_node, hJ, both, ZFSet.mem_inter, mem_shade]
      simp only [hs, true_and, List.nil_prefix, and_assoc]
  · bdef hne [hId _ _ _ _ _ (.var hne 0) (.var hne _) (.var hne _) (.var hne _) (.var hne _),
      hJd _ _ _ _ _ (.var hne 0) (.var hne _) (.var hne _) (.var hne _) (.var hne _),
      bdef_free h hP _ _]

/-- Reaching a condition is given by a bounded formula. -/
theorem exists_reach (hU : U ∈ N) (hT : T ∈ N) (hl : l ∈ N) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ r (F : List ℕ) (u q : Node) r', R r (nd F) (nd u) (nd q) r' ↔
        Reach P A e U T l r F u (q.getD 0 0) (q.getD 1 0) r') ∧
      ∀ i j k l m, BDef N fun ρ ↦ R (ρ i) (ρ j) (ρ k) (ρ l) (ρ m) := by
  have hne := h.nonempty
  have hω := h.omega
  have h𝒩 := h.arithClosed
  obtain ⟨I, hI, hId⟩ := h.exists_rel (E := fun k F _ _ _ ↦ encode k ∈ F) (by arith h𝒩)
  obtain ⟨D, hD, hDd⟩ := exists_dcd h hP hU hT
  refine ⟨fun r F u q r' ↦ (∀ z ∈ r', z ∈ r) ∧ (∀ k ∈ ZFSet.omega.{u}, I k F F F F → Free e r' k) ∧
    D r' F u q ∧ Alm A e l r', fun r F u q r' ↦ ?_, fun i j k l m ↦ ?_⟩
  · simp only [forall_node, hI, hD]
    refine ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨fun z ↦ h1 z, fun k hk ↦ ?_, h3, h4⟩,
      fun h ↦ ⟨fun z hz ↦ h.sub hz, fun w hw ↦ h.off _ hw, h.dcd, h.alm⟩⟩
    obtain ⟨w, rfl⟩ := exists_encode k
    exact h2 w hk
  · bdef hne [hId _ _ _ _ _ (.var hne 0) (.var hne _) (.var hne _) (.var hne _) (.var hne _),
      hDd _ _ _ _, bdef_free h hP _ _, bdef_alm h hP hl _]

/-- The closure of a sequence of conditions is given by a bounded formula. -/
theorem exists_closedF (hU : U ∈ N) (hT : T ∈ N) (hl : l ∈ N) (hg₀ : g₀ ∈ N)
    (h0 : ∀ a, cond g₀ a ∈ P) :
    ∃ R : ZFSet.{u} → Prop, (∀ g, R g ↔ Closed P A e U T l g₀ g) ∧ BDef N fun ρ ↦ R (ρ 0) := by
  have hne := h.nonempty
  have hω := h.omega
  have h1 := hP.carrier
  have hs {g r : ZFSet.{u}} {a : ℕ} (hr : r ∈ P) := isCond_iff (g := g) (a := a) (hP.sub r hr)
  obtain ⟨R, hR, hRd⟩ := exists_reach h hP hU hT hl
  refine ⟨fun g ↦ (∀ a ∈ ZFSet.omega.{u}, ∃ r ∈ P, IsCond g a r) ∧
    (∀ a ∈ ZFSet.omega.{u}, ∃ r ∈ P, IsCond g₀ a r ∧ ∃ a' ∈ ZFSet.omega.{u}, IsCond g a' r) ∧
    ∀ a ∈ ZFSet.omega.{u}, ∀ r ∈ P, IsCond g a r → ∀ F ∈ ZFSet.omega.{u}, ∀ u ∈ ZFSet.omega.{u},
      ∀ q ∈ ZFSet.omega.{u}, (∃ r' ∈ P, R r F u q r') → ∃ a' ∈ ZFSet.omega.{u}, ∃ r' ∈ P,
        IsCond g a' r' ∧ R r F u q r', fun g ↦ ?_, ?_⟩
  · have e1 : (∀ a ∈ ZFSet.omega.{u}, ∃ r ∈ P, IsCond g a r) ↔ ∀ a, cond g a ∈ P := by
      constructor
      · intro h a
        obtain ⟨r, hr, h⟩ := h _ (zfNat_mem_omega a)
        exact (hs hr).mp h ▸ hr
      · intro h a ha
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        exact ⟨_, h a, (hs (h a)).mpr rfl⟩
    constructor
    · rintro ⟨h2, h3, h4⟩
      replace h2 := e1.mp h2
      refine ⟨h2, fun a ↦ ?_, fun a F u n c ⟨r, hr, h⟩ ↦ ?_⟩
      · obtain ⟨r, hr, h5, a', ha', h6⟩ := h3 _ (zfNat_mem_omega a)
        obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha'
        exact ⟨a', ((hs hr).mp h6).symm.trans ((hs hr).mp h5)⟩
      · obtain ⟨a', ha', r', hr', h5, h6⟩ := h4 _ (zfNat_mem_omega a) _ (h2 a) ((hs (h2 a)).mpr rfl)
          _ (nd_mem_omega F) _ (nd_mem_omega u) _ (nd_mem_omega [n, c])
          ⟨r, hr, (hR _ _ _ _ _).mpr h⟩
        obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha'
        obtain rfl := (hs hr').mp h5
        exact ⟨a', (hR _ _ _ _ _).mp h6⟩
    · intro h
      refine ⟨e1.mpr h.mem, fun a ha ↦ ?_, fun a ha r hr har ↦ ?_⟩
      · obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        obtain ⟨a', ha'⟩ := h.old a
        exact ⟨_, h0 a, (hs (h0 a)).mpr rfl, _, zfNat_mem_omega a', (hs (h0 a)).mpr ha'.symm⟩
      · obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        obtain rfl := (hs hr).mp har
        simp only [forall_node, hR]
        intro F u q hq
        obtain ⟨a', ha'⟩ := h.ext a F u _ _ hq
        exact ⟨_, zfNat_mem_omega a', _, h.mem a', (hs (h.mem a')).mpr rfl, ha'⟩
  · bdef hne [hRd _ _ _ _ _, bdef_isCond h hP (.var hne _) _ _, bdef_isCond h hP (.const hg₀) _ _]

/-- Every sequence of conditions in the submodel is part of a closed sequence in the submodel. -/
theorem exists_closed (hU : U ∈ N) (hT : T ∈ N) (hl : l ∈ N) (hg₀ : g₀ ∈ N)
    (h0 : ∀ a, cond g₀ a ∈ P) : ∃ g ∈ N, Closed P A e U T l g₀ g := by
  have hm := h.model
  have hω := omega_mem (M := V)
  have hrV := hm.trans hP.seqs
  have hPV := hm.trans hP.carrier
  -- The conditions in a countable elementary submodel form such a sequence.
  obtain ⟨θ', N', hm', hN'⟩ := TreePoset.exists_model_list (V := V)
    [primSet, P, A, e, rndBinSeqs, U, T, l, g₀] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [primSet_mem, hPV, hm.trans hP.rows, hm.trans hP.code, hrV, hm.trans hU, hm.trans hT,
        hm.trans hl, hm.trans hg₀])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN'
  obtain ⟨p1, p2, p3, p4, p5, p6, p7, p8, p9⟩ := hN'
  have h' : ArithModel V θ' N' := ⟨hm', p1⟩
  have hP' : Params N' P A e := ⟨p2, p3, p4, p5, hP.sub⟩
  have hne := h'.nonempty
  have hold (a : ℕ) : cond g₀ a ∈ N' := by
    have := h'.nat a
    exact sep_mem_model hm' p5 (by bdef hne)
  have hE : N' ∩ P ∈ V := inter_mem hm'.elem.1 hPV
  obtain ⟨ν, hν, hνf, hνs⟩ := hasSurjectionIn_of_hasInjectionIn hE hω
    (ZFSet.mem_inter.mpr ⟨hold 0, h0 0⟩) (hasInjectionIn_trans hE hm'.elem.1 hω
      (hasInjectionIn_of_subset hE fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) hm'.elem.2.1)
  let g := ZFSet.pairSep (fun n s ↦ ∃ r ∈ P, ZFSet.pair n r ∈ ν ∧ s ∈ r) ZFSet.omega rndBinSeqs
  have hg : g ∈ V := pairSep_mem (by zfdef) hω hrV
  have hval {a : ℕ} {r : ZFSet.{u}} (hr : ZFSet.pair (zfNat a) r ∈ ν) : cond g a = r := by
    have hrE := ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (hνf.1 hr)).2
    ext s
    rw [cond, ZFSet.mem_sep, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨-, n, -, s', -, he, r', -, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [(isFunction_of_isFunc hνf).2 _ _ _ hr h1]
    · intro hs
      have hs' := hP.sub r hrE.2 hs
      exact ⟨hs', _, zfNat_mem_omega a, s, hs', rfl, r, hrE.2, hr, hs⟩
  have hin (a : ℕ) : cond g a ∈ N' ∩ P := by
    have h1 := pair_apply_mem (isFunction_of_isFunc hνf)
      ((dom_eq_of_isFunc hνf).symm ▸ zfNat_mem_omega a)
    rw [hval h1]
    exact apply_mem_codomain hνf (zfNat_mem_omega a)
  have hex {r : ZFSet.{u}} (hr : r ∈ N') (hrP : r ∈ P) : ∃ a, cond g a = r := by
    obtain ⟨n, hn, h1⟩ := hνs r (ZFSet.mem_inter.mpr ⟨hr, hrP⟩)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨a, hval h1⟩
  have hclosed : Closed P A e U T l g₀ g := by
    refine ⟨fun a ↦ (ZFSet.mem_inter.mp (hin a)).2, fun a ↦ hex (hold a) (h0 a),
      fun a F u n c ⟨r, hr, h1⟩ ↦ ?_⟩
    obtain ⟨R, hR, hRd⟩ := exists_reach h' hP' p6 p7 p8
    have q1 := (ZFSet.mem_inter.mp (hin a)).1
    have q2 : nd F ∈ N' := h'.nat _
    have q3 : nd u ∈ N' := h'.nat _
    have q4 : nd [n, c] ∈ N' := h'.nat _
    have hRc : BDef N' fun ρ ↦ R (cond g a) (nd F) (nd u) (nd [n, c]) (ρ 0) := by
      refine BDef.of_iff (P := fun ρ ↦ ∃ x₁ ∈ ({cond g a} : ZFSet.{u}), ∃ x₂ ∈ ZFSet.omega.{u},
        x₂ = nd F ∧ ∃ x₃ ∈ ZFSet.omega.{u}, x₃ = nd u ∧ ∃ x₄ ∈ ZFSet.omega.{u}, x₄ = nd [n, c] ∧
          R x₁ x₂ x₃ x₄ (ρ 0)) ?_ fun ρ ↦ ?_
      · have q5 : ({cond g a} : ZFSet.{u}) ∈ N' := by
          simpa using elemSubmodel_upair_mem hm'.mem hm'.regular hm'.omega hm'.elem.2.2 q1 q1
        have q6 := h'.omega
        bdef hne [hRd _ _ _ _ _]
      · simp [nd_mem_omega]
    obtain ⟨r', hr', h2⟩ := hm'.pick (sep_mem_model hm' p2 hRc)
      ⟨r, ZFSet.mem_sep.mpr ⟨hr, (hR _ _ _ _ _).mpr h1⟩⟩
    obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨a', rfl⟩ := hex hr' h2
    exact ⟨a', (hR _ _ _ _ _).mp h3⟩
  obtain ⟨R, hR, hRd⟩ := exists_closedF h hP hU hT hl hg₀ h0
  obtain ⟨g', hg', h1⟩ := exists_mem_model hm (prod_mem_submodel hm h.omega hP.seqs) hRd hg
    (fun z hz ↦ by
      obtain ⟨a, ha, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩) ((hR g).mpr hclosed)
  exact ⟨g', hg', (hR g').mp h1⟩

end Formulas

end TopologyByExample.Forcing.PartitionQSet
