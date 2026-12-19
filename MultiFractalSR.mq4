//+------------------------------------------------------------------+
//| MultiFractalSR.mq4                                               |
//| Seven fractal SR sets with multi-chart-TF visibility             |
//| (Fixed: added UpperCase() instead of StringUpper)                |
//| Added: configurable Wingdings codes & arrow size per slot        |
//+------------------------------------------------------------------+
#property copyright "www.forex-station.com"
#property link      "www.forex-station.com"

#property indicator_chart_window
#property indicator_buffers 14
#property strict

// Colors (Res, Sup per slot)
#property indicator_color1  clrRed
#property indicator_color2  clrBlue
#property indicator_color3  clrRed
#property indicator_color4  clrBlue
#property indicator_color5  clrRed
#property indicator_color6  clrBlue
#property indicator_color7  clrRed
#property indicator_color8  clrBlue
#property indicator_color9  clrRed
#property indicator_color10 clrBlue
#property indicator_color11 clrLavender
#property indicator_color12 clrLavender
#property indicator_color13 clrRed
#property indicator_color14 clrBlue

// ---------------- Slot 1 ----------------
extern string VisibleOn1         = "W1";
extern ENUM_TIMEFRAMES TimeFrame1   = PERIOD_CURRENT;
extern int             FractalPeriod1 = 5;
extern ENUM_APPLIED_PRICE PriceHigh1  = PRICE_HIGH;
extern ENUM_APPLIED_PRICE PriceLow1   = PRICE_LOW;
extern color           ResColor1     = clrRed;
extern color           SupColor1     = clrBlue;
extern int             ArrowCodeRes1  = 158;
extern int             ArrowCodeSup1  = 158;
extern int             ArrowWidth1    = 1;

// ---------------- Slot 2 ----------------
extern string VisibleOn2         = "D1";
extern ENUM_TIMEFRAMES TimeFrame2   = PERIOD_CURRENT;
extern int             FractalPeriod2 = 5;
extern ENUM_APPLIED_PRICE PriceHigh2  = PRICE_HIGH;
extern ENUM_APPLIED_PRICE PriceLow2   = PRICE_LOW;
extern color           ResColor2     = clrRed;
extern color           SupColor2     = clrBlue;
extern int             ArrowCodeRes2  = 158;
extern int             ArrowCodeSup2  = 158;
extern int             ArrowWidth2    = 1;

// ---------------- Slot 3 ----------------
extern string VisibleOn3         = "H4";
extern ENUM_TIMEFRAMES TimeFrame3   = PERIOD_CURRENT;
extern int             FractalPeriod3 = 5;
extern ENUM_APPLIED_PRICE PriceHigh3  = PRICE_HIGH;
extern ENUM_APPLIED_PRICE PriceLow3   = PRICE_LOW;
extern color           ResColor3     = clrRed;
extern color           SupColor3     = clrBlue;
extern int             ArrowCodeRes3  = 158;
extern int             ArrowCodeSup3  = 158;
extern int             ArrowWidth3    = 1;

// ---------------- Slot 4 ----------------
extern string VisibleOn4         = "H1";
extern ENUM_TIMEFRAMES TimeFrame4   = PERIOD_CURRENT;
extern int             FractalPeriod4 = 5;
extern ENUM_APPLIED_PRICE PriceHigh4  = PRICE_HIGH;
extern ENUM_APPLIED_PRICE PriceLow4   = PRICE_LOW;
extern color           ResColor4     = clrRed;
extern color           SupColor4     = clrBlue;
extern int             ArrowCodeRes4  = 158;
extern int             ArrowCodeSup4  = 158;
extern int             ArrowWidth4    = 1;

// ---------------- Slot 5 ----------------
extern string VisibleOn5         = "M5";
extern ENUM_TIMEFRAMES TimeFrame5   = PERIOD_CURRENT;
extern int             FractalPeriod5 = 5;
extern ENUM_APPLIED_PRICE PriceHigh5  = PRICE_HIGH;
extern ENUM_APPLIED_PRICE PriceLow5   = PRICE_LOW;
extern color           ResColor5     = clrRed;
extern color           SupColor5     = clrBlue;
extern int             ArrowCodeRes5  = 158;
extern int             ArrowCodeSup5  = 158;
extern int             ArrowWidth5    = 1;

// ---------------- Slot 6 ----------------
extern string VisibleOn6         = "M5,H1,H4,D1,W1,MN";
extern ENUM_TIMEFRAMES TimeFrame6   = PERIOD_CURRENT;
extern int             FractalPeriod6 = 3;
extern ENUM_APPLIED_PRICE PriceHigh6  = PRICE_HIGH;
extern ENUM_APPLIED_PRICE PriceLow6   = PRICE_LOW;
extern color           ResColor6     = clrRed;
extern color           SupColor6     = clrBlue;
extern int             ArrowCodeRes6  = 158;
extern int             ArrowCodeSup6  = 158;
extern int             ArrowWidth6    = 1;

// ---------------- Slot 7 ----------------
extern string VisibleOn7         = "M5,H1,H4,D1,W1,MN";
extern ENUM_TIMEFRAMES TimeFrame7   = PERIOD_CURRENT;
extern int             FractalPeriod7 = 5;
extern ENUM_APPLIED_PRICE PriceHigh7  = PRICE_HIGH;
extern ENUM_APPLIED_PRICE PriceLow7   = PRICE_LOW;
extern color           ResColor7     = clrRed;
extern color           SupColor7     = clrBlue;
extern int             ArrowCodeRes7  = 158;
extern int             ArrowCodeSup7  = 158;
extern int             ArrowWidth7    = 1;

// Buffers
double v1_1[], v2_1[];
double v1_2[], v2_2[];
double v1_3[], v2_3[];
double v1_4[], v2_4[];
double v1_5[], v2_5[];
double v1_6[], v2_6[];
double v1_7[], v2_7[];

//+------------------------------------------------------------------+
//| Initialization                                                   |
//+------------------------------------------------------------------+
int init()
{
   IndicatorBuffers(14);

   SetIndexBuffer(0,v1_1); SetIndexStyle(0,DRAW_ARROW,STYLE_SOLID,ArrowWidth1,ResColor1); SetIndexArrow(0,ArrowCodeRes1); SetIndexLabel(0,"Res1");
   SetIndexBuffer(1,v2_1); SetIndexStyle(1,DRAW_ARROW,STYLE_SOLID,ArrowWidth1,SupColor1); SetIndexArrow(1,ArrowCodeSup1); SetIndexLabel(1,"Sup1");

   SetIndexBuffer(2,v1_2); SetIndexStyle(2,DRAW_ARROW,STYLE_SOLID,ArrowWidth2,ResColor2); SetIndexArrow(2,ArrowCodeRes2); SetIndexLabel(2,"Res2");
   SetIndexBuffer(3,v2_2); SetIndexStyle(3,DRAW_ARROW,STYLE_SOLID,ArrowWidth2,SupColor2); SetIndexArrow(3,ArrowCodeSup2); SetIndexLabel(3,"Sup2");

   SetIndexBuffer(4,v1_3); SetIndexStyle(4,DRAW_ARROW,STYLE_SOLID,ArrowWidth3,ResColor3); SetIndexArrow(4,ArrowCodeRes3); SetIndexLabel(4,"Res3");
   SetIndexBuffer(5,v2_3); SetIndexStyle(5,DRAW_ARROW,STYLE_SOLID,ArrowWidth3,SupColor3); SetIndexArrow(5,ArrowCodeSup3); SetIndexLabel(5,"Sup3");

   SetIndexBuffer(6,v1_4); SetIndexStyle(6,DRAW_ARROW,STYLE_SOLID,ArrowWidth4,ResColor4); SetIndexArrow(6,ArrowCodeRes4); SetIndexLabel(6,"Res4");
   SetIndexBuffer(7,v2_4); SetIndexStyle(7,DRAW_ARROW,STYLE_SOLID,ArrowWidth4,SupColor4); SetIndexArrow(7,ArrowCodeSup4); SetIndexLabel(7,"Sup4");

   SetIndexBuffer(8,v1_5); SetIndexStyle(8,DRAW_ARROW,STYLE_SOLID,ArrowWidth5,ResColor5); SetIndexArrow(8,ArrowCodeRes5); SetIndexLabel(8,"Res5");
   SetIndexBuffer(9,v2_5); SetIndexStyle(9,DRAW_ARROW,STYLE_SOLID,ArrowWidth5,SupColor5); SetIndexArrow(9,ArrowCodeSup5); SetIndexLabel(9,"Sup5");

   SetIndexBuffer(10,v1_6); SetIndexStyle(10,DRAW_ARROW,STYLE_SOLID,ArrowWidth6,ResColor6); SetIndexArrow(10,ArrowCodeRes6); SetIndexLabel(10,"Res6");
   SetIndexBuffer(11,v2_6); SetIndexStyle(11,DRAW_ARROW,STYLE_SOLID,ArrowWidth6,SupColor6); SetIndexArrow(11,ArrowCodeSup6); SetIndexLabel(11,"Sup6");

   SetIndexBuffer(12,v1_7); SetIndexStyle(12,DRAW_ARROW,STYLE_SOLID,ArrowWidth7,ResColor7); SetIndexArrow(12,ArrowCodeRes7); SetIndexLabel(12,"Res7");
   SetIndexBuffer(13,v2_7); SetIndexStyle(13,DRAW_ARROW,STYLE_SOLID,ArrowWidth7,SupColor7); SetIndexArrow(13,ArrowCodeSup7); SetIndexLabel(13,"Sup7");

   IndicatorShortName("MultiFractalSR (7 slots, multi-TF, custom arrows)");
   return(0);
}

//+------------------------------------------------------------------+
//| Trim helper (removes leading/trailing spaces, tabs, CR, LF)      |
//+------------------------------------------------------------------+
string TrimString(string s)
{
   int len = StringLen(s);
   int start = 0;
   while(start < len)
   {
      int ch = StringGetCharacter(s, start);
      if(ch==32 || ch==9 || ch==10 || ch==13) start++; else break;
   }
   int end = len - 1;
   while(end >= start)
   {
      int ch = StringGetCharacter(s, end);
      if(ch==32 || ch==9 || ch==10 || ch==13) end--; else break;
   }
   if(end < start) return("");
   return StringSubstr(s, start, end - start + 1);
}

//+------------------------------------------------------------------+
//| UpperCase helper (portable replacement for StringUpper)          |
//+------------------------------------------------------------------+
string UpperCase(string s)
{
   string out = "";
   int len = StringLen(s);
   for(int i=0; i<len; i++)
   {
      int ch = StringGetCharacter(s, i);
      if(ch >= 97 && ch <= 122) ch -= 32; // a..z -> A..Z
      out = StringConcatenate(out, CharToStr((ushort)ch));
   }
   return out;
}

//+------------------------------------------------------------------+
//| Convert readable token to PERIOD_* constant                      |
//+------------------------------------------------------------------+
int StringToTF(string s)
{
   s = UpperCase(s);
   if(s=="M1")  return(PERIOD_M1);
   if(s=="M5")  return(PERIOD_M5);
   if(s=="M15") return(PERIOD_M15);
   if(s=="M30") return(PERIOD_M30);
   if(s=="H1")  return(PERIOD_H1);
   if(s=="H4")  return(PERIOD_H4);
   if(s=="D1")  return(PERIOD_D1);
   if(s=="W1")  return(PERIOD_W1);
   if(s=="MN" || s=="MN1") return(PERIOD_MN1);
   return(-1);
}

//+------------------------------------------------------------------+
//| Check if current chart TF is allowed by a CSV list (e.g. "M15,H1") |
//+------------------------------------------------------------------+
bool IsChartTFAllowed(string list, int curTF)
{
   if(StringLen(list) == 0) return(false);
   string parts[];
   int n = StringSplit(list, ',', parts);
   for(int i=0; i<n; i++)
   {
      string token = TrimString(parts[i]);
      if(StringLen(token)==0) continue;
      token = UpperCase(token);
      int t = StringToTF(token);
      if(t == curTF) return(true);
   }
   return(false);
}

//+------------------------------------------------------------------+
//| Compute fractal support/resistance for one slot at chart bar i    |
//+------------------------------------------------------------------+
void ComputeSlotAtBar(int i,int tf,int fractalPeriod,int priceHighEnum,int priceLowEnum,double &outRes[],double &outSup[],bool onlyAtDailyHighLow)
{
   int y = iBarShift(NULL, tf, Time[i], false);
   if (y < 0) { outRes[i]=EMPTY_VALUE; outSup[i]=EMPTY_VALUE; return; }

   int bars_tf = iBars(NULL, tf);
   int half = fractalPeriod/2;
   double compareTo;
   bool resFound=true;
   bool supFound=true;

   // Resistance (fractal high)
   compareTo = iMA(NULL, tf, 1,0,MODE_SMA, priceHighEnum, y);
   for(int k=1;k<=half;k++)
   {
      if ((y+k) >= bars_tf) { resFound=false; break; }
      if (iMA(NULL,tf,1,0,MODE_SMA, priceHighEnum, y+k) > compareTo) { resFound=false; break; }
      if ((y-k) < 0) { resFound=false; break; }
      if (iMA(NULL,tf,1,0,MODE_SMA, priceHighEnum, y-k) >= compareTo) { resFound=false; break; }
   }
   // Support (fractal low)
   compareTo = iMA(NULL, tf, 1,0,MODE_SMA, priceLowEnum, y);
   for(int k=1;k<=half;k++)
   {
      if ((y+k) >= bars_tf) { supFound=false; break; }
      if (iMA(NULL,tf,1,0,MODE_SMA, priceLowEnum, y+k) < compareTo) { supFound=false; break; }
      if ((y-k) < 0) { supFound=false; break; }
      if (iMA(NULL,tf,1,0,MODE_SMA, priceLowEnum, y-k) <= compareTo) { supFound=false; break; }
   }

   if(onlyAtDailyHighLow && (resFound || supFound))
   {
      int d = iBarShift(NULL, PERIOD_D1, iTime(NULL, tf, y), false);
      if(d < 0) { resFound=false; supFound=false; }
      else
      {
         double tol = Point/2;
         if(resFound && MathAbs(iHigh(NULL, tf, y) - iHigh(NULL, PERIOD_D1, d)) > tol) resFound=false;
         if(supFound && MathAbs(iLow(NULL, tf, y) - iLow(NULL, PERIOD_D1, d)) > tol) supFound=false;
      }
   }

   // Place only one marker per higher-timeframe bar at its extreme
   if(resFound || supFound)
   {
      // find chart-bar range belonging to this higher TF bar
      int olderIdx = i; // larger index -> older bar
      while(olderIdx + 1 < Bars && iBarShift(NULL, tf, Time[olderIdx + 1], false) == y)
         olderIdx++;

      int newerIdx = i; // smaller index -> newer bar
      while(newerIdx - 1 >= 0 && iBarShift(NULL, tf, Time[newerIdx - 1], false) == y)
         newerIdx--;

      double maxHigh = -DBL_MAX;
      double minLow  =  DBL_MAX;
      int idxMax = -1;
      int idxMin = -1;

      for(int j = newerIdx; j <= olderIdx; j++)
      {
         if(High[j] > maxHigh) { maxHigh = High[j]; idxMax = j; }
         if(Low[j]  < minLow)  { minLow  = Low[j];  idxMin = j; }
      }

      outRes[i] = (resFound && i == idxMax) ? maxHigh : EMPTY_VALUE;
      outSup[i] = (supFound && i == idxMin) ? minLow  : EMPTY_VALUE;
   }
   else
   {
      outRes[i] = EMPTY_VALUE;
      outSup[i] = EMPTY_VALUE;
   }
}

//+------------------------------------------------------------------+
//| Main calculation                                                 |
//+------------------------------------------------------------------+
int start()
{
   int counted_bars = IndicatorCounted();
   if(counted_bars < 0) return(-1);
   if(counted_bars > 0) counted_bars--; // recalc last bar
   int limit = Bars - counted_bars;
   if(limit < 1) limit = Bars - 1;

   for(int i = limit - 1; i >= 0 && !_StopFlag; i--)
   {
      // Slot 1
      if(IsChartTFAllowed(VisibleOn1, Period()))
         ComputeSlotAtBar(i, TimeFrame1, FractalPeriod1, PriceHigh1, PriceLow1, v1_1, v2_1, false);
      else { v1_1[i] = EMPTY_VALUE; v2_1[i] = EMPTY_VALUE; }

      // Slot 2
      if(IsChartTFAllowed(VisibleOn2, Period()))
         ComputeSlotAtBar(i, TimeFrame2, FractalPeriod2, PriceHigh2, PriceLow2, v1_2, v2_2, false);
      else { v1_2[i] = EMPTY_VALUE; v2_2[i] = EMPTY_VALUE; }

      // Slot 3
      if(IsChartTFAllowed(VisibleOn3, Period()))
         ComputeSlotAtBar(i, TimeFrame3, FractalPeriod3, PriceHigh3, PriceLow3, v1_3, v2_3, true);
      else { v1_3[i] = EMPTY_VALUE; v2_3[i] = EMPTY_VALUE; }

      // Slot 4
      if(IsChartTFAllowed(VisibleOn4, Period()))
         ComputeSlotAtBar(i, TimeFrame4, FractalPeriod4, PriceHigh4, PriceLow4, v1_4, v2_4, false);
      else { v1_4[i] = EMPTY_VALUE; v2_4[i] = EMPTY_VALUE; }

      // Slot 5
      if(IsChartTFAllowed(VisibleOn5, Period()))
         ComputeSlotAtBar(i, TimeFrame5, FractalPeriod5, PriceHigh5, PriceLow5, v1_5, v2_5, false);
      else { v1_5[i] = EMPTY_VALUE; v2_5[i] = EMPTY_VALUE; }

      // Slot 6
      if(IsChartTFAllowed(VisibleOn6, Period()))
         ComputeSlotAtBar(i, TimeFrame6, FractalPeriod6, PriceHigh6, PriceLow6, v1_6, v2_6, false);
      else { v1_6[i] = EMPTY_VALUE; v2_6[i] = EMPTY_VALUE; }

      // Slot 7
      if(IsChartTFAllowed(VisibleOn7, Period()))
         ComputeSlotAtBar(i, TimeFrame7, FractalPeriod7, PriceHigh7, PriceLow7, v1_7, v2_7, false);
      else { v1_7[i] = EMPTY_VALUE; v2_7[i] = EMPTY_VALUE; }
   }

   return(0);
}
